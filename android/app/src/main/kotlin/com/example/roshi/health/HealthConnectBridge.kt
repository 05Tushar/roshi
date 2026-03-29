package com.example.roshi.health

import android.content.Intent
import android.net.Uri
import android.os.Build
import android.util.Log
import androidx.activity.ComponentActivity
import androidx.activity.result.ActivityResultLauncher
import androidx.health.connect.client.HealthConnectClient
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
 * - openManageAccess
 * - syncRecentData
 */
class HealthConnectBridge(
    private val activity: ComponentActivity,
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
                Log.i(
                    TAG,
                    "checkAvailability sdk=${Build.VERSION.SDK_INT} availability=$availability",
                )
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
                Log.i(
                    TAG,
                    "requestPermissions availability=$availability required=${gateway.requiredAndroidPermissions().size}",
                )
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

            "openManageAccess" -> {
                val opened = openManageAccess()
                result.success(
                    mapOf(
                        "opened" to opened,
                    ),
                )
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
        Log.i(
            TAG,
            "onPermissionsResult grantedAndroidPermissions=${grantedAndroidPermissions.size}",
        )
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

    private fun openManageAccess(): Boolean {
        val intents = buildList {
            add(
                HealthConnectClient.getHealthConnectManageDataIntent(activity)
                    .putExtra(Intent.EXTRA_PACKAGE_NAME, activity.packageName),
            )
            add(Intent(HealthConnectClient.ACTION_HEALTH_CONNECT_SETTINGS))
            add(Intent(ACTION_HEALTH_HOME_SETTINGS))
            add(
                Intent(ACTION_MANAGE_HEALTH_PERMISSIONS).apply {
                    putExtra(Intent.EXTRA_PACKAGE_NAME, activity.packageName)
                },
            )
            listOf(
                HealthConnectGateway.PROVIDER_PACKAGE_NAME,
                HEALTH_CONNECT_CONTROLLER_PACKAGE_NAME,
                AOSP_HEALTH_CONNECT_CONTROLLER_PACKAGE_NAME,
            ).forEach { packageName ->
                add(
                    Intent(ACTION_MANAGE_HEALTH_PERMISSIONS).apply {
                        setPackage(packageName)
                        putExtra(Intent.EXTRA_PACKAGE_NAME, activity.packageName)
                    },
                )
                add(
                    Intent(HealthConnectClient.ACTION_HEALTH_CONNECT_SETTINGS).apply {
                        setPackage(packageName)
                    },
                )
            }
            add(
                Intent(Intent.ACTION_VIEW).apply {
                    data = Uri.parse("market://details?id=${HealthConnectGateway.PROVIDER_PACKAGE_NAME}")
                },
            )
            add(
                Intent(Intent.ACTION_VIEW).apply {
                    data = Uri.parse("market://details?id=$HEALTH_CONNECT_CONTROLLER_PACKAGE_NAME")
                },
            )
        }
        Log.i(TAG, "openManageAccess attempts=${intents.size}")
        intents.forEachIndexed { index, intent ->
            Log.d(
                TAG,
                "manageAccess intent[$index] action=${intent.action} package=${intent.`package`} data=${intent.data}",
            )
            runCatching {
                intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
                activity.startActivity(intent)
                Log.i(TAG, "openManageAccess succeeded with intent[$index]")
                return true
            }.onFailure { throwable ->
                Log.w(
                    TAG,
                    "openManageAccess failed for intent[$index]: ${throwable.message}",
                )
            }
        }
        Log.e(TAG, "openManageAccess failed for all intents")
        return false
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
        private const val TAG = "RoshiHealthConnect"
        private const val ACTION_MANAGE_HEALTH_PERMISSIONS =
            "android.health.connect.action.MANAGE_HEALTH_PERMISSIONS"
        private const val ACTION_HEALTH_HOME_SETTINGS =
            "android.health.connect.action.HEALTH_HOME_SETTINGS"
        private const val HEALTH_CONNECT_CONTROLLER_PACKAGE_NAME =
            "com.google.android.healthconnect.controller"
        private const val AOSP_HEALTH_CONNECT_CONTROLLER_PACKAGE_NAME =
            "com.android.healthconnect.controller"
    }
}
