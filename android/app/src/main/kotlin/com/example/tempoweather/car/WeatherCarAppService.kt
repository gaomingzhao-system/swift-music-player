package com.example.tempoweather.car

import android.annotation.SuppressLint
import android.content.pm.ApplicationInfo
import android.os.Handler
import android.os.Looper
import androidx.car.app.CarAppService
import androidx.car.app.CarContext
import androidx.car.app.ScreenManager
import androidx.car.app.Session
import androidx.car.app.SessionInfo
import androidx.car.app.validation.HostValidator
import com.example.tempoweather.SharedEngine
import com.oguzhnatly.flutter_android_auto.AndroidAutoService
import com.oguzhnatly.flutter_android_auto.AndroidAutoSession
import com.oguzhnatly.flutter_android_auto.FlutterAndroidAutoPlugin
import io.flutter.embedding.engine.dart.DartExecutor.DartEntrypoint

/**
 * The app in the car.
 *
 * flutter_carplay draws the pages. This takes the place of its service, which would let any app act
 * as the car, and of its first screen.
 */
class WeatherCarAppService : CarAppService() {
    override fun onCreate() {
        super.onCreate()
        val dart = SharedEngine.get(this).dartExecutor
        if (!dart.isExecutingDart) dart.executeDartEntrypoint(DartEntrypoint.createDefault())
    }

    /** The list of the library is private, but its documentation says to use it. */
    @SuppressLint("PrivateResource")
    override fun createHostValidator(): HostValidator =
        if (applicationInfo.flags and ApplicationInfo.FLAG_DEBUGGABLE != 0) {
            HostValidator.ALLOW_ALL_HOSTS_VALIDATOR
        } else {
            HostValidator.Builder(applicationContext)
                .addAllowedHosts(androidx.car.app.R.array.hosts_allowlist_sample)
                .build()
        }

    override fun onCreateSession(sessionInfo: SessionInfo): Session {
        val session = AndroidAutoSession()
        AndroidAutoService.session = session
        // The library pushes the first screen before the main thread is done with the current
        // message. The car can only ask for a page in a later one, so it never sees that screen.
        Handler(Looper.getMainLooper()).postAtFrontOfQueue { replaceFirstScreen(session.carContext) }
        return session
    }

    private fun replaceFirstScreen(carContext: CarContext) {
        val screens = carContext.getCarService(ScreenManager::class.java)
        val first = screens.top
        val root = RootScreen(carContext, SharedEngine.carChannel)
        screens.push(root)
        screens.remove(first)
        FlutterAndroidAutoPlugin.currentScreen = root
    }
}
