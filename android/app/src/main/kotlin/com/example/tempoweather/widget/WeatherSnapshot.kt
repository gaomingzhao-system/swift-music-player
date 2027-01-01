package com.example.tempoweather.widget

import org.json.JSONException
import org.json.JSONObject

/**
 * The forecast the app last saved for its widget, with every text ready to display.
 *
 * `lib/features/widgets/widget_snapshot.dart` writes the JSON and describes it.
 */
internal data class WeatherSnapshot(
    val placeId: String,
    val city: String,
    val link: String,
    val hours: List<Hour>,
) {
    data class AirQuality(val index: Int, val label: String)

    /** The weather from [time] until the next hour begins. */
    data class Hour(
        val time: Long,
        val label: String,
        val temperature: String,
        val highLow: String?,
        val conditionCode: Int,
        val condition: String,
        val isDay: Boolean,
        val precipitationProbability: Int?,
        val precipitationNext3h: Int?,
        val airQuality: AirQuality?,
        val updatedLabel: String,
        val spoken: String,
    ) {
        /** The chance of rain or snow, unless it is too low to be worth a line. */
        val notableChance: Int?
            get() = precipitationProbability?.takeIf { it >= NOTABLE_CHANCE }

        /**
         * Everything about a widget that shows this hour and the [next] ones. A screen reader takes
         * the whole widget for one button, and would skip the texts on it.
         */
        fun describe(next: List<Hour>, showsAge: Boolean): String =
            buildList {
                add(spoken)
                airQuality?.let { add("AQI ${it.index} ${it.label}") }
                for (hour in next) {
                    val chance = hour.notableChance?.let { "$it%" }
                    add(listOfNotNull(hour.label, hour.condition, hour.temperature, chance).joinToString())
                }
                if (showsAge) add(updatedLabel)
            }.joinToString("\n")
    }

    /** When each of the [hours] is over. */
    private val ends: List<Long> =
        hours.zipWithNext { _, next -> next.time } +
            listOfNotNull(hours.lastOrNull()?.let { it.time + HOUR_MILLIS })

    /** The hour that [now] lies in and all after it. Empty once the forecast has run out. */
    fun hoursFrom(now: Long): List<Hour> = hours.drop(ends.count { it <= now })

    /** When the present hour is over. Null once the forecast has run out. */
    fun nextChange(now: Long): Long? = ends.firstOrNull { it > now }

    companion object {
        private const val HOUR_MILLIS = 3_600_000L
        private const val NOTABLE_CHANCE = 20

        /** Null if nothing was saved yet, or if another version of the app has saved it. */
        fun parse(json: String?): WeatherSnapshot? =
            try {
                json?.let { snapshotOf(JSONObject(it)) }
            } catch (_: JSONException) {
                null
            }

        private fun snapshotOf(json: JSONObject) =
            WeatherSnapshot(
                placeId = json.getString("placeId"),
                city = json.getString("city"),
                link = json.getString("link"),
                hours = json.getJSONArray("hours").let { hours ->
                    List(hours.length()) { hourOf(hours.getJSONObject(it)) }
                },
            )

        private fun hourOf(json: JSONObject) =
            Hour(
                time = json.getLong("time"),
                label = json.getString("label"),
                temperature = json.getString("temperature"),
                highLow = json.orNull("highLow", JSONObject::getString),
                conditionCode = json.getInt("conditionCode"),
                condition = json.getString("condition"),
                isDay = json.getBoolean("isDay"),
                precipitationProbability = json.orNull("precipitationProbability", JSONObject::getInt),
                precipitationNext3h = json.orNull("precipitationNext3h", JSONObject::getInt),
                airQuality = json.optJSONObject("airQuality")?.let {
                    AirQuality(index = it.getInt("index"), label = it.getString("label"))
                },
                updatedLabel = json.getString("updatedLabel"),
                spoken = json.getString("spoken"),
            )

        private fun <T> JSONObject.orNull(key: String, read: JSONObject.(String) -> T): T? =
            if (isNull(key)) null else read(key)
    }
}
