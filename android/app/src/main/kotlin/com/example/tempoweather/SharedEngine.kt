package com.example.tempoweather

import android.content.Context
import com.example.tempoweather.car.CarChannel
import com.oguzhnatly.flutter_android_auto.FAAConstants
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.embedding.engine.FlutterEngineCache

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
        }
}
