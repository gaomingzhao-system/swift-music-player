package com.example.tempoweather.car

import androidx.lifecycle.Lifecycle
import com.oguzhnatly.flutter_android_auto.AndroidAutoService
import com.oguzhnatly.flutter_android_auto.FlutterAndroidAutoPlugin
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.MethodChannel

/** What the app needs in the car beyond flutter_carplay. `CarChannel` in Dart is the other end. */
internal class CarChannel(messenger: BinaryMessenger) {
    private val channel = MethodChannel(messenger, "tempo/car")

    /** The label of the refresh button, or null until Dart has set the first page. */
    var refreshLabel: String? = null
        private set

    init {
        channel.setMethodCallHandler { call, result ->
            when (call.method) {
                "isConnected" -> result.success(isConnected())
                "showRefreshButton" -> {
                    refreshLabel = call.arguments()
                    FlutterAndroidAutoPlugin.currentScreen?.invalidate()
                    result.success(null)
                }
                else -> result.notImplemented()
            }
        }
    }

    fun refresh() = channel.invokeMethod("refresh", null)

    /** The plugin reports changes only. Dart has to ask, in case the car was there first. */
    private fun isConnected(): Boolean {
        val session = AndroidAutoService.session ?: return false
        return session.lifecycle.currentState.isAtLeast(Lifecycle.State.STARTED)
    }
}
