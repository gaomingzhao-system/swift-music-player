package com.example.tempoweather

import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.content.IntentFilter
import android.text.format.DateFormat
import com.example.tempoweather.car.CarChannel
import com.oguzhnatly.flutter_android_auto.FAAConstants
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.embedding.engine.FlutterEngineCache
import io.flutter.embedding.engine.systemchannels.SettingsChannel.PlatformBrightness

/**
 * The one Flutter engine of this process.
 *
 * The phone and the car show the same state, so the activity and the car service share it. Whoever
 * comes first creates it and starts Dart. It is cached under the id that flutter_carplay looks for.
 */
internal object SharedEngine {
    private val cache = FlutterEngineCache.getInstance()

    lateinit var carChannel: CarChannel
        private set

    /** Whether Dart has been started. */
    val isRunning: Boolean
        get() = cache[FAAConstants.flutterEngineId]?.dartExecutor?.isExecutingDart == true

    /** Returns the engine, but leaves starting Dart to the caller. */
    fun get(context: Context, flags: List<String> = emptyList()): FlutterEngine =
        cache[FAAConstants.flutterEngineId] ?: create(context.applicationContext, flags)

    private fun create(context: Context, flags: List<String>) =
        FlutterEngine(context, flags.toTypedArray()).also {
            cache.put(FAAConstants.flutterEngineId, it)
            carChannel = CarChannel(it.dartExecutor.binaryMessenger)
            it.sendSettings(context)
            val clockReceiver = object : BroadcastReceiver() {
                override fun onReceive(context: Context, intent: Intent) = it.sendSettings(context)
            }
            context.registerReceiver(clockReceiver, IntentFilter(Intent.ACTION_TIME_CHANGED))
        }

    /**
     * Tells Dart whether the clock has 24 hours.
     *
     * Flutter does that only when a view appears. The car starts the app without one, and a change
     * of the setting reaches nobody but this. The other values are part of the same message.
     */
    private fun FlutterEngine.sendSettings(context: Context) {
        val resources = context.resources
        val isDark = resources.configuration.isNightModeActive
        settingsChannel.startMessage()
            .setUse24HourFormat(DateFormat.is24HourFormat(context))
            .setTextScaleFactor(resources.configuration.fontScale)
            .setDisplayMetrics(resources.displayMetrics)
            .setPlatformBrightness(if (isDark) PlatformBrightness.dark else PlatformBrightness.light)
            .send()
    }
}
