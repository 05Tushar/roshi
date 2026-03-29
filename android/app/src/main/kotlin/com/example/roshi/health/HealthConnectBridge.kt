package com.example.roshi.health

import androidx.activity.ComponentActivity
import androidx.activity.result.ActivityResultLauncher
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import kotlinx.coroutines.CoroutineScope
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.SupervisorJob
import kotlinx.coroutines.cancel
import kotlinx.coroutines.launch

/**
 * Flutter MethodChannel bridge for Android Health Connect.
 *
 * Channel: roshi/health_connect
 * Methods:
 * - checkAvailability
 * - getGrantedPermissions
 * - requestPermissions
 * - syncRecentData
 */
class HealthConnectBridge(
    activity: ComponentActivity,
    messenger: BinaryMessenger,
    private val permissionLauncher: ActivityResultLauncher<Set<String>>,
) : MethodChannel.MethodCallHandler {

    private val channel = MethodChannel(messenger, CHANNEL_NAME)
    private val scope = CoroutineScope(SupervisorJob() + Dispatchers.Main.immediate)
    private val gateway = HealthConnectGateway(activity.applicationContext)

    private var pendingPermissionResult: MethodChannel.Result? = null

    init {
        channel.setMethodCallHandler(this)
    }

    override fun onMethodCall(call: MethodCall, result: MethodChannel.Result) {
        when (call.method) {
            "checkAvailability" -> {
                val availability = gateway.availability()
                result.success(
                    mapOf(
                        "availability" to availability.toWireValue(),
                    ),
                )
            }

            "getGrantedPermissions" -> {
                scope.launch {
                    runCatching {
                        gateway.grantedPermissionAliases().toList()
                    }.onSuccess { aliases ->
                        result.success(
                            mapOf(
                                "grantedPermissions" to aliases,
                            ),
                        )
                    }.onFailure { throwable ->
                        result.error(
                            "health_permissions_error",
                            throwable.message ?: "Failed to get granted permissions.",
                            null,
                        )
                    }
                }
            }

            "requestPermissions" -> {
                val availability = gateway.availability()
                if (availability != HealthConnectGateway.Availability.AVAILABLE) {
                    result.success(mapOf("grantedPermissions" to emptyList<String>()))
                    return
                }
                if (pendingPermissionResult != null) {
                    result.error(
                        "health_permission_request_in_progress",
                        "A Health Connect permission request is already in progress.",
                        null,
                    )
                    return
                }

                pendingPermissionResult = result
                permissionLauncher.launch(gateway.requiredAndroidPermissions())
            }

            "syncRecentData" -> {
                scope.launch {
                    runCatching {
                        gateway.readRecentSnapshot()
                    }.onSuccess { payload ->
                        result.success(payload)
                    }.onFailure { throwable ->
                        result.error(
                            "health_sync_error",
                            throwable.message ?: "Failed to sync Health Connect data.",
                            null,
                        )
                    }
                }
            }

            else -> result.notImplemented()
        }
    }

    fun onPermissionsResult(grantedAndroidPermissions: Set<String>) {
        val pending = pendingPermissionResult ?: return
        pendingPermissionResult = null
        val aliases = gateway.aliasesForGranted(grantedAndroidPermissions).toList()
        pending.success(
            mapOf(
                "grantedPermissions" to aliases,
            ),
        )
    }

    fun dispose() {
        pendingPermissionResult = null
        channel.setMethodCallHandler(null)
        scope.cancel()
    }

    private fun HealthConnectGateway.Availability.toWireValue(): String {
        return when (this) {
            HealthConnectGateway.Availability.AVAILABLE -> "available"
            HealthConnectGateway.Availability.UPDATE_REQUIRED -> "update_required"
            HealthConnectGateway.Availability.UNAVAILABLE -> "unavailable"
        }
    }

    companion object {
        private const val CHANNEL_NAME = "roshi/health_connect"
    }
}
