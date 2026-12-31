package com.example.tempoweather.widget

import android.app.AlarmManager
import android.app.PendingIntent
import android.appwidget.AppWidgetManager
import android.content.ComponentName
import android.content.Context
import android.content.Intent
import es.antonborri.home_widget.HomeWidgetGlanceWidgetReceiver
import es.antonborri.home_widget.HomeWidgetPreviews

/** The entry point of the widget. The app addresses it by its class name. */
internal class WeatherWidgetReceiver : HomeWidgetGlanceWidgetReceiver<WeatherWidget>() {
    override val glanceAppWidget = WeatherWidget()

    override fun onReceive(context: Context, intent: Intent) {
        if (intent.action == ACTION_NEXT_HOUR) {
            redraw(context)
            return
        }
        super.onReceive(context, intent)
        // Also sent for every saved forecast, whether there is a widget or not.
        if (intent.action == AppWidgetManager.ACTION_APPWIDGET_UPDATE) {
            HomeWidgetPreviews.registerAll(context)
        }
    }

    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray,
    ) {
        // First, so that the chain goes on even if this time the drawing fails.
        scheduleNextHour(context)
        super.onUpdate(context, appWidgetManager, appWidgetIds)
    }

    /**
     * Names what the preview in the widget picker shows, which is drawn again when this changes.
     * Android allows that about twice an hour, so the weather itself is not a part of it.
     */
    override fun previewFingerprint(context: Context): String? {
        val snapshot = WeatherWidget.loadSnapshot(context) ?: return null
        val language = context.resources.configuration.locales[0].toLanguageTag()
        return "1 $language ${snapshot.placeId}"
    }

    /** Takes the same way as an update from Android, on which Glance catches what goes wrong. */
    private fun redraw(context: Context) {
        val widgets = AppWidgetManager.getInstance(context)
            .getAppWidgetIds(ComponentName(context, javaClass))
        if (widgets.isEmpty()) return
        val update = Intent(AppWidgetManager.ACTION_APPWIDGET_UPDATE)
            .putExtra(AppWidgetManager.EXTRA_APPWIDGET_IDS, widgets)
        super.onReceive(context, update)
    }

    /**
     * Has the widget drawn again when the present hour is over.
     *
     * The alarm is neither exact nor does it wake the phone: while the screen is off, nobody looks,
     * and it is made up for as soon as somebody does. The chain ends with the last widget or with
     * the forecast, and the next update starts it again. Android sends one after a restart, too.
     */
    private fun scheduleNextHour(context: Context) {
        val now = System.currentTimeMillis()
        val nextHour = WeatherWidget.loadSnapshot(context)?.nextChange(now) ?: return
        val intent = Intent(ACTION_NEXT_HOUR, null, context, javaClass)
        context.getSystemService(AlarmManager::class.java).setWindow(
            AlarmManager.RTC,
            nextHour,
            WINDOW_MILLIS,
            PendingIntent.getBroadcast(context, 0, intent, PendingIntent.FLAG_IMMUTABLE),
        )
    }

    private companion object {
        const val ACTION_NEXT_HOUR = "com.example.tempoweather.widget.NEXT_HOUR"

        /** The shortest window Android accepts for an alarm that is not exact. */
        const val WINDOW_MILLIS = 10 * 60 * 1000L
    }
}
