package com.example.tempoweather

import android.content.Context
import android.content.Intent
import android.os.Bundle
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine

/** The app on the phone. Links from the widget and from other apps arrive here, too. */
class MainActivity : FlutterActivity() {
    override fun provideFlutterEngine(context: Context): FlutterEngine =
        SharedEngine.get(context, flutterEngineFlags)

    override fun onCreate(savedInstanceState: Bundle?) {
        // A link counts once. An activity that comes back still carries the one it was opened with.
        if (savedInstanceState != null || intent.isFromHistory) intent.data = null

        val isAttachingLate = SharedEngine.isRunning
        super.onCreate(savedInstanceState)
        if (isAttachingLate) {
            // Dart reports changes only, and it reported them to an activity that is gone.
            setFrameworkHandlesBack(isBackHandledByFlutter)
            // Flutter opens the link itself only when it starts Dart.
            if (intent.data != null) onNewIntent(intent)
        }
    }

    override fun setFrameworkHandlesBack(frameworkHandlesBack: Boolean) {
        super.setFrameworkHandlesBack(frameworkHandlesBack)
        isBackHandledByFlutter = frameworkHandlesBack
    }

    private companion object {
        var isBackHandledByFlutter = false

        val Intent.isFromHistory: Boolean
            get() = flags and Intent.FLAG_ACTIVITY_LAUNCHED_FROM_HISTORY != 0
    }
}
