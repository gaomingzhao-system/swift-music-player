package com.example.tempoweather.car

import androidx.annotation.OptIn
import androidx.car.app.CarContext
import androidx.car.app.Screen
import androidx.car.app.annotations.ExperimentalCarApi
import androidx.car.app.model.Action
import androidx.car.app.model.CarColor
import androidx.car.app.model.CarIcon
import androidx.car.app.model.Header
import androidx.car.app.model.ListTemplate
import androidx.car.app.model.Template
import androidx.core.graphics.drawable.IconCompat
import com.example.tempoweather.R
import com.oguzhnatly.flutter_android_auto.FlutterAndroidAutoPlugin

/**
 * The first page in the car: the list Dart has set, with a refresh button in the header.
 *
 * Android Auto closes an app that goes through more than five pages, and it counts a page as a new
 * one unless its title and its rows are still the same. That is why the loading page, which the
 * plugin shows after every tap on a row, never gets out of here, and why the title does not depend
 * on Dart.
 */
internal class RootScreen(carContext: CarContext, private val channel: CarChannel) :
    Screen(carContext) {

    private var list: ListTemplate? = null

    @OptIn(ExperimentalCarApi::class) // toBuilder()
    override fun onGetTemplate(): Template {
        val latest = FlutterAndroidAutoPlugin.currentTemplate as? ListTemplate
        if (latest != null && !latest.isLoading) list = latest
        val page = list?.toBuilder() ?: ListTemplate.Builder().setLoading(true)
        return page.setHeader(header()).build()
    }

    private fun header(): Header {
        val header = Header.Builder()
            .setTitle(carContext.getString(R.string.app_name))
            .setStartHeaderAction(Action.APP_ICON)
        channel.refreshLabel?.let { header.addEndHeaderAction(refreshButton(it)) }
        return header.build()
    }

    private fun refreshButton(label: String): Action {
        val icon = IconCompat.createWithResource(carContext, R.drawable.ic_refresh)
        return Action.Builder()
            .setTitle(label)
            .setIcon(CarIcon.Builder(icon).setTint(CarColor.DEFAULT).build())
            .setOnClickListener(channel::refresh)
            .build()
    }
}
