package com.example.roshi.health

import android.content.Context
import androidx.health.connect.client.HealthConnectClient
import androidx.health.connect.client.permission.HealthPermission
import androidx.health.connect.client.records.DistanceRecord
import androidx.health.connect.client.records.ExerciseSessionRecord
import androidx.health.connect.client.records.HeartRateRecord
import androidx.health.connect.client.records.Record
import androidx.health.connect.client.records.SleepSessionRecord
import androidx.health.connect.client.records.StepsRecord
import androidx.health.connect.client.records.TotalCaloriesBurnedRecord
import androidx.health.connect.client.request.ReadRecordsRequest
import androidx.health.connect.client.time.TimeRangeFilter
import java.time.Duration
import java.time.Instant
import java.time.temporal.ChronoUnit
import kotlin.reflect.KClass

/**
 * Android-only Health Connect ingestion gateway.
 *
 * This class is deliberately isolated from Flutter UI code. The MethodChannel bridge
 * calls into this gateway to query availability, permission state, and recent summaries.
 */
class HealthConnectGateway(private val context: Context) {

    companion object {
        const val PROVIDER_PACKAGE_NAME = "com.google.android.apps.healthdata"

        private val PERMISSION_ALIAS_TO_ANDROID = linkedMapOf(
            "steps" to HealthPermission.getReadPermission(StepsRecord::class),
            "sleep" to HealthPermission.getReadPermission(SleepSessionRecord::class),
            "exercise" to HealthPermission.getReadPermission(ExerciseSessionRecord::class),
            "calories" to HealthPermission.getReadPermission(TotalCaloriesBurnedRecord::class),
            "distance" to HealthPermission.getReadPermission(DistanceRecord::class),
            "heart_rate" to HealthPermission.getReadPermission(HeartRateRecord::class),
        )
    }

    enum class Availability {
        AVAILABLE,
        UPDATE_REQUIRED,
        UNAVAILABLE,
    }

    private val client: HealthConnectClient by lazy {
        HealthConnectClient.getOrCreate(context)
    }

    fun availability(): Availability {
        return when (
            HealthConnectClient.getSdkStatus(
                context,
                PROVIDER_PACKAGE_NAME,
            )
        ) {
            HealthConnectClient.SDK_AVAILABLE -> Availability.AVAILABLE
            HealthConnectClient.SDK_UNAVAILABLE_PROVIDER_UPDATE_REQUIRED ->
                Availability.UPDATE_REQUIRED
            else -> Availability.UNAVAILABLE
        }
    }

    fun requiredAndroidPermissions(): Set<String> {
        return PERMISSION_ALIAS_TO_ANDROID.values.toSet()
    }

    suspend fun grantedPermissionAliases(): Set<String> {
        if (availability() != Availability.AVAILABLE) {
            return emptySet()
        }
        val grantedAndroid = client.permissionController.getGrantedPermissions()
        return aliasesForGranted(grantedAndroid)
    }

    fun aliasesForGranted(grantedAndroidPermissions: Set<String>): Set<String> {
        return PERMISSION_ALIAS_TO_ANDROID
            .filterValues { grantedAndroidPermissions.contains(it) }
            .keys
            .toSet()
    }

    suspend fun readRecentSnapshot(): Map<String, Any?> {
        val now = Instant.now()
        val sevenDaysAgo = now.minus(7, ChronoUnit.DAYS)
        val threeDaysAgo = now.minus(3, ChronoUnit.DAYS)

        val grantedAndroidPermissions = client.permissionController.getGrantedPermissions()

        fun hasAlias(alias: String): Boolean {
            val permission = PERMISSION_ALIAS_TO_ANDROID[alias] ?: return false
            return grantedAndroidPermissions.contains(permission)
        }

        val sleepRecords = if (hasAlias("sleep")) {
            safeReadRecords(SleepSessionRecord::class, threeDaysAgo, now)
        } else {
            emptyList()
        }
        val totalSleepMinutes = sleepRecords.sumOf { record ->
            Duration.between(record.startTime, record.endTime).toMinutes().coerceAtLeast(0)
        }

        val stepRecords = if (hasAlias("steps")) {
            safeReadRecords(StepsRecord::class, sevenDaysAgo, now)
        } else {
            emptyList()
        }
        val totalSteps = stepRecords.sumOf { it.count }.toInt()

        val exerciseRecords = if (hasAlias("exercise")) {
            safeReadRecords(ExerciseSessionRecord::class, sevenDaysAgo, now)
                .sortedByDescending { it.startTime }
                .take(20)
        } else {
            emptyList()
        }
        val exerciseItems = exerciseRecords.map { record ->
            mapOf(
                "startEpochMs" to record.startTime.toEpochMilli(),
                "endEpochMs" to record.endTime.toEpochMilli(),
                "title" to record.title,
                "exerciseTypeId" to record.exerciseType,
                "exerciseType" to "type_${record.exerciseType}",
            )
        }

        val activeEnergyKcal = if (hasAlias("calories")) {
            val records = safeReadRecords(TotalCaloriesBurnedRecord::class, sevenDaysAgo, now)
            if (records.isEmpty()) {
                null
            } else {
                records.sumOf { it.energy.inKilocalories }
            }
        } else {
            null
        }

        val distanceMeters = if (hasAlias("distance")) {
            val records = safeReadRecords(DistanceRecord::class, sevenDaysAgo, now)
            if (records.isEmpty()) {
                null
            } else {
                records.sumOf { it.distance.inMeters }
            }
        } else {
            null
        }

        val averageHeartRateBpm = if (hasAlias("heart_rate")) {
            val records = safeReadRecords(HeartRateRecord::class, sevenDaysAgo, now)
            val sampleValues = records.flatMap { it.samples }.map { it.beatsPerMinute.toDouble() }
            if (sampleValues.isEmpty()) {
                null
            } else {
                sampleValues.average()
            }
        } else {
            null
        }

        return mapOf(
            "source" to "health_connect",
            "syncedAtEpochMs" to now.toEpochMilli(),
            "sleepSummary" to mapOf(
                "totalSleepMinutes" to totalSleepMinutes.toInt(),
                "sessionsCount" to sleepRecords.size,
            ),
            "activitySummary" to mapOf(
                "steps" to if (hasAlias("steps")) totalSteps else null,
                "activeEnergyKcal" to activeEnergyKcal,
                "distanceMeters" to distanceMeters,
                "averageHeartRateBpm" to averageHeartRateBpm,
            ),
            "recentExercises" to exerciseItems,
        )
    }

    private suspend fun <T : Record> safeReadRecords(
        recordType: KClass<T>,
        start: Instant,
        end: Instant,
    ): List<T> {
        return runCatching {
            val response = client.readRecords(
                ReadRecordsRequest(
                    recordType = recordType,
                    timeRangeFilter = TimeRangeFilter.between(start, end),
                ),
            )
            response.records
        }.getOrElse {
            emptyList()
        }
    }
}
