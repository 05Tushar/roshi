package com.example.roshi

import android.os.Bundle
import androidx.activity.ComponentActivity

/**
 * Required by Health Connect. This activity is launched when the user taps
 * "Privacy policy" or wants to understand why the app requests health permissions.
 *
 * For now it simply finishes, returning the user to the permission dialog.
 * Replace with a real rationale screen if desired.
 */
class PermissionsRationaleActivity : ComponentActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        finish()
    }
}
