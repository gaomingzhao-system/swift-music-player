package com.example.tempoweather.widget

import android.content.Context
import android.content.SharedPreferences
import androidx.compose.ui.unit.DpSize
import androidx.compose.ui.unit.dp
import androidx.glance.GlanceId
import androidx.glance.appwidget.GlanceAppWidget
import androidx.glance.appwidget.SizeMode
import androidx.glance.appwidget.provideContent
import androidx.glance.currentState
import es.antonborri.home_widget.HomeWidgetGlanceState
import es.antonborri.home_widget.HomeWidgetGlanceStateDefinition
import es.antonborri.home_widget.HomeWidgetPlugin

/** The weather of the present hour and, where there is room, of the next ones. */
internal class WeatherWidget : GlanceAppWidget() {
    override val stateDefinition = HomeWidgetGlanceStateDefinition()

    /** Two by two and four by two cells, each upright and sideways, on narrow and wide screens. */
    override val sizeMode = SizeMode.Responsive(
        setOf(
            DpSize(110.dp, 110.dp),
            DpSize(110.dp, 180.dp),
            DpSize(245.dp, 110.dp),
            DpSize(245.dp, 180.dp),
            DpSize(330.dp, 180.dp),
            DpSize(480.dp, 110.dp),
        ),
    )

    override val previewSizeMode = sizeMode

    override suspend fun provideGlance(context: Context, id: GlanceId) = provideContent {
        // Read here and not above: Glance keeps this content alive for a while and only draws it
        // again when the app saves another forecast.
        val snapshot = currentState<HomeWidgetGlanceState>().preferences.readSnapshot()
        WeatherWidgetContent(snapshot, now = System.currentTimeMillis())
    }

    override suspend fun providePreview(context: Context, widgetCategory: Int) {
        val snapshot = loadSnapshot(context)
        provideContent { WeatherWidgetContent(snapshot, now = System.currentTimeMillis()) }
    }

    companion object {
        fun loadSnapshot(context: Context): WeatherSnapshot? =
            HomeWidgetPlugin.getData(context).readSnapshot()

        private fun SharedPreferences.readSnapshot(): WeatherSnapshot? =
            WeatherSnapshot.parse(getString("weather", null))
    }
}
