package com.example.tempoweather.widget

import androidx.annotation.DrawableRes
import com.example.tempoweather.R

/** The picture for a WMO weather code. It is the one the app itself shows (`condition_glyph.dart`). */
@DrawableRes
internal fun weatherIcon(code: Int, isDay: Boolean): Int = when (code) {
    0, 1 -> if (isDay) R.drawable.ic_weather_clear_day else R.drawable.ic_weather_clear_night
    2 ->
        if (isDay) {
            R.drawable.ic_weather_partly_cloudy_day
        } else {
            R.drawable.ic_weather_partly_cloudy_night
        }
    45, 48 -> R.drawable.ic_weather_fog
    51, 53, 55 -> R.drawable.ic_weather_drizzle
    56, 57, 66, 67 -> R.drawable.ic_weather_sleet
    61, 63 -> R.drawable.ic_weather_rain
    65, 82 -> R.drawable.ic_weather_heavy_rain
    71, 73, 77 -> R.drawable.ic_weather_snow
    75, 86 -> R.drawable.ic_weather_heavy_snow
    80, 81 -> if (isDay) R.drawable.ic_weather_showers_day else R.drawable.ic_weather_showers_night
    85 ->
        if (isDay) {
            R.drawable.ic_weather_snow_showers_day
        } else {
            R.drawable.ic_weather_snow_showers_night
        }
    95, 97 -> R.drawable.ic_weather_thunderstorm
    96, 99 -> R.drawable.ic_weather_thunderstorm_hail
    else -> R.drawable.ic_weather_overcast
}
