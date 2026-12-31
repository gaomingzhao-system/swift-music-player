package com.example.tempoweather.widget

import android.content.Context
import android.content.Intent
import android.util.TypedValue
import androidx.annotation.DrawableRes
import androidx.compose.runtime.Composable
import androidx.compose.ui.unit.Dp
import androidx.compose.ui.unit.DpSize
import androidx.compose.ui.unit.TextUnit
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.core.net.toUri
import androidx.glance.ColorFilter
import androidx.glance.GlanceModifier
import androidx.glance.GlanceTheme
import androidx.glance.Image
import androidx.glance.ImageProvider
import androidx.glance.LocalContext
import androidx.glance.LocalSize
import androidx.glance.action.clickable
import androidx.glance.appwidget.action.actionStartActivity
import androidx.glance.appwidget.appWidgetBackground
import androidx.glance.appwidget.cornerRadius
import androidx.glance.background
import androidx.glance.layout.Alignment
import androidx.glance.layout.Box
import androidx.glance.layout.Column
import androidx.glance.layout.Row
import androidx.glance.layout.Spacer
import androidx.glance.layout.fillMaxSize
import androidx.glance.layout.fillMaxWidth
import androidx.glance.layout.height
import androidx.glance.layout.padding
import androidx.glance.layout.size
import androidx.glance.layout.width
import androidx.glance.semantics.contentDescription
import androidx.glance.semantics.semantics
import androidx.glance.text.FontWeight
import androidx.glance.text.Text
import androidx.glance.text.TextAlign
import androidx.glance.text.TextStyle
import androidx.glance.unit.ColorProvider
import com.example.tempoweather.MainActivity
import com.example.tempoweather.R
import com.example.tempoweather.widget.WeatherSnapshot.Hour

private val PADDING = 12.dp
private val HOUR_ICON = 28.dp

private const val MAX_HOURS = 5

/** A lower chance of rain is not worth a line. */
private const val NOTABLE_CHANCE = 20

@Composable
internal fun WeatherWidgetContent(snapshot: WeatherSnapshot?, now: Long) = GlanceTheme {
    val context = LocalContext.current
    val hours = snapshot?.hoursFrom(now).orEmpty()
    val present = hours.firstOrNull()
    val spoken = present?.spoken ?: context.getString(R.string.widget_empty)
    Box(
        modifier = GlanceModifier
            .fillMaxSize()
            .appWidgetBackground()
            .background(GlanceTheme.colors.widgetBackground)
            .cornerRadius(android.R.dimen.system_app_widget_background_radius)
            .clickable(actionStartActivity(openApp(context, snapshot?.link)))
            .semantics { contentDescription = spoken }
            .padding(PADDING),
    ) {
        if (snapshot == null || present == null) {
            OpenAppHint()
        } else {
            Weather(snapshot, present, next = hours.drop(1))
        }
    }
}

/**
 * Has to be explicit, or the tap could end up in another app, and has to have a link, because Glance
 * would make one up that means nothing to Flutter.
 */
private fun openApp(context: Context, link: String?): Intent =
    Intent(
        Intent.ACTION_VIEW,
        (link ?: "tempoweather://app/").toUri(),
        context,
        MainActivity::class.java,
    )

/**
 * Shows as much as there is room for. Large text takes that room, too, so the widget then shows less
 * instead of cutting everything off.
 */
@Composable
private fun Weather(snapshot: WeatherSnapshot, present: Hour, next: List<Hour>) {
    val size = LocalSize.current - DpSize(PADDING * 2, PADDING * 2)
    val columns = (size.width / (12.sp.toDp() * 3)).toInt()
    val headerHeight = maxOf(44.sp.line(), 16.sp.line() + 14.sp.line() + 12.sp.line())
    val hoursHeight = 12.sp.line() + HOUR_ICON + 14.sp.line()
    when {
        columns >= 4 && size.height >= headerHeight + hoursHeight -> {
            val moreLines = ((size.height - headerHeight - hoursHeight) / 12.sp.line()).toInt()
            Column(GlanceModifier.fillMaxSize()) {
                Header(snapshot.city, present)
                Spacer(GlanceModifier.defaultWeight())
                Hours(next.take(columns), GlanceModifier.fillMaxWidth(), showsChance = moreLines >= 1)
                if (moreLines >= 2) {
                    Spacer(GlanceModifier.defaultWeight())
                    Extras(snapshot, present, showsAge = size.width >= 300.dp)
                }
            }
        }
        columns >= 5 && size.height >= hoursHeight -> {
            val presentSize = DpSize(size.width * 0.45f, size.height)
            Row(GlanceModifier.fillMaxSize(), verticalAlignment = Alignment.CenterVertically) {
                Present(snapshot.city, present, presentSize, GlanceModifier.width(presentSize.width))
                Hours(
                    next.take(columns / 2),
                    GlanceModifier.defaultWeight(),
                    showsChance = size.height >= hoursHeight + 12.sp.line(),
                )
            }
        }
        else -> Present(snapshot.city, present, size, GlanceModifier.fillMaxSize())
    }
}

@Composable
private fun Present(city: String, hour: Hour, size: DpSize, modifier: GlanceModifier) {
    val isTall = size.height >= 140.dp
    val isIconAbove = isTall && size.width < 140.dp
    val citySize = if (isTall) 14.sp else 12.sp
    val temperatureSize = if (isTall) 40.sp else 28.sp
    val iconSize = if (isTall) 44.dp else 32.dp

    var room = size.height - temperatureSize.line() - if (isIconAbove) iconSize else 0.dp
    val showsCity = room >= citySize.line()
    room -= citySize.line()
    val showsCondition = room >= 12.sp.line()
    room -= 12.sp.line()
    val showsHighLow = room >= 12.sp.line()

    Column(modifier) {
        if (showsCity) Label(city, citySize, weight = FontWeight.Medium)
        Spacer(GlanceModifier.defaultWeight())
        if (isIconAbove) WeatherIcon(hour, iconSize)
        Row(verticalAlignment = Alignment.CenterVertically) {
            Label(hour.temperature, temperatureSize)
            // The width of a temperature such as "-12°" is up to 1.7 times its text size.
            if (!isIconAbove && size.width >= temperatureSize.toDp() * 1.7f + iconSize) {
                Spacer(GlanceModifier.width(4.dp))
                WeatherIcon(hour, iconSize)
            }
        }
        if (showsCondition) Detail(hour.condition)
        if (showsHighLow) hour.highLow?.let { Detail(it) }
    }
}

@Composable
private fun Header(city: String, hour: Hour) {
    Row(GlanceModifier.fillMaxWidth(), verticalAlignment = Alignment.CenterVertically) {
        Column(GlanceModifier.defaultWeight()) {
            Label(city, 16.sp, weight = FontWeight.Medium)
            Detail(hour.condition, 14.sp)
            hour.highLow?.let { Detail(it) }
        }
        WeatherIcon(hour, 44.dp)
        Spacer(GlanceModifier.width(8.dp))
        Label(hour.temperature, 44.sp)
    }
}

@Composable
private fun Hours(hours: List<Hour>, modifier: GlanceModifier, showsChance: Boolean) {
    val shown = hours.take(MAX_HOURS)
    val hasChanceLine = showsChance && shown.any { it.notableChance != null }
    Row(modifier) {
        for (hour in shown) {
            Column(
                GlanceModifier.defaultWeight(),
                horizontalAlignment = Alignment.CenterHorizontally,
            ) {
                Detail(hour.label)
                WeatherIcon(hour, HOUR_ICON)
                if (hasChanceLine) {
                    // An empty line keeps the temperatures of all hours at the same height.
                    val chance = hour.notableChance?.let { "$it%" }.orEmpty()
                    Detail(chance, color = GlanceTheme.colors.primary)
                }
                Label(hour.temperature, 14.sp, weight = FontWeight.Medium)
            }
        }
    }
}

private val Hour.notableChance: Int?
    get() = precipitationProbability?.takeIf { it >= NOTABLE_CHANCE }

/** The chance of rain in the next three hours, the air quality and the age of the forecast. */
@Composable
private fun Extras(snapshot: WeatherSnapshot, present: Hour, showsAge: Boolean) {
    val context = LocalContext.current
    Row(GlanceModifier.fillMaxWidth(), verticalAlignment = Alignment.CenterVertically) {
        present.precipitationNext3h?.let {
            Image(
                ImageProvider(R.drawable.ic_drop),
                contentDescription = null,
                GlanceModifier.size(12.dp),
                colorFilter = ColorFilter.tint(GlanceTheme.colors.primary),
            )
            Spacer(GlanceModifier.width(2.dp))
            Detail(context.getString(R.string.widget_precipitation, it))
            Spacer(GlanceModifier.width(12.dp))
        }
        Detail(
            snapshot.airQuality?.let {
                context.getString(R.string.widget_air_quality, it.index, it.label)
            }.orEmpty(),
            modifier = GlanceModifier.defaultWeight(),
        )
        if (showsAge) {
            Spacer(GlanceModifier.width(8.dp))
            Detail(snapshot.updatedLabel)
        }
    }
}

@Composable
private fun OpenAppHint() {
    Column(
        GlanceModifier.fillMaxSize(),
        verticalAlignment = Alignment.CenterVertically,
        horizontalAlignment = Alignment.CenterHorizontally,
    ) {
        if (LocalSize.current.height >= PADDING * 2 + 36.dp + 12.sp.line() * 3) {
            Picture(R.drawable.ic_weather_partly_cloudy_day, 32.dp)
            Spacer(GlanceModifier.height(4.dp))
        }
        Text(
            LocalContext.current.getString(R.string.widget_empty),
            style = TextStyle(
                color = GlanceTheme.colors.onSurface,
                fontSize = 12.sp,
                textAlign = TextAlign.Center,
            ),
            maxLines = 3,
        )
    }
}

@Composable
private fun Detail(
    text: String,
    size: TextUnit = 12.sp,
    color: ColorProvider = GlanceTheme.colors.onSurfaceVariant,
    modifier: GlanceModifier = GlanceModifier,
) = Label(text, size, color = color, modifier = modifier)

@Composable
private fun Label(
    text: String,
    size: TextUnit,
    weight: FontWeight = FontWeight.Normal,
    color: ColorProvider = GlanceTheme.colors.onSurface,
    modifier: GlanceModifier = GlanceModifier,
) = Text(text, modifier, TextStyle(color = color, fontSize = size, fontWeight = weight), maxLines = 1)

/** The height of a line of text, which is a third higher than its letters. */
@Composable
private fun TextUnit.line(): Dp = toDp() * 4 / 3

/** Depends on the text size in the settings of the phone, which affects small text the most. */
@Composable
private fun TextUnit.toDp(): Dp {
    val metrics = LocalContext.current.resources.displayMetrics
    val pixels = TypedValue.applyDimension(TypedValue.COMPLEX_UNIT_SP, value, metrics)
    return (pixels / metrics.density).dp
}

@Composable
private fun WeatherIcon(hour: Hour, size: Dp) = Picture(weatherIcon(hour.conditionCode, hour.isDay), size)

/** Decoration. The widget as a whole has a description. */
@Composable
private fun Picture(@DrawableRes id: Int, size: Dp) =
    Image(ImageProvider(id), contentDescription = null, GlanceModifier.size(size))
