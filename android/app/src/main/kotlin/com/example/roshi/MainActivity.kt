package com.example.roshi

import android.os.Bundle
import androidx.activity.result.ActivityResultLauncher
import androidx.health.connect.client.PermissionController
import com.example.roshi.health.HealthConnectBridge
import io.flutter.embedding.android.FlutterFragmentActivity
import io.flutter.embedding.engine.FlutterEngine

class MainActivity : FlutterFragmentActivity() {
    private lateinit var healthPermissionLauncher: ActivityResultLauncher<Set<String>>
    private var healthConnectBridge: HealthConnectBridge? = null

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        healthPermissionLauncher = registerForActivityResult(
            PermissionController.createRequestPermissionResultContract(),
        ) { grantedPermissions ->
            healthConnectBridge?.onPermissionsResult(grantedPermissions)
        }
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        healthConnectBridge = HealthConnectBridge(
            activity = this,
            messenger = flutterEngine.dartExecutor.binaryMessenger,
            permissionLauncher = healthPermissionLauncher,
        )
    }

    override fun onDestroy() {
        healthConnectBridge?.dispose()
        healthConnectBridge = null
        super.onDestroy()
    }
}
