package com.example.tempoweather.widget

import com.example.tempoweather.widget.WeatherSnapshot.AirQuality
import com.example.tempoweather.widget.WeatherSnapshot.Hour
import java.io.File
import org.junit.Assert.assertEquals
import org.junit.Assert.assertNull
import org.junit.Test

/** The JSON is the one the Dart tests check their side of the contract with. */
class WeatherSnapshotTest {
    private val snapshot =
        checkNotNull(
            WeatherSnapshot.parse(File("../../test/fixtures/widget_snapshot.json").readText()),
        )
    private val hours = snapshot.hours

    @Test
    fun `reads what the app writes`() {
        assertEquals("geo-1850147", snapshot.placeId)
        assertEquals("Tokyo", snapshot.city)
        assertEquals("tempoweather://app/weather/geo-1850147", snapshot.link)
        assertEquals(48, hours.size)
        assertEquals(
            Hour(
                time = 1_798_678_200_000,
                label = "Now",
                temperature = "5°",
                highLow = "H:9° L:2°",
                conditionCode = 0,
                condition = "Sunny",
                isDay = true,
                precipitationProbability = 0,
                precipitationNext3h = 0,
                airQuality = AirQuality(index = 97, label = "Moderate"),
                updatedLabel = "Updated 9:50\u202fAM",
                spoken = "Tokyo, Sunny, 5°, Feels like 2°, High 9°, low 2°, " +
                    "0% chance of precipitation",
            ),
            hours.first(),
        )
    }

    @Test
    fun `tells a screen reader what the widget shows`() {
        val present = hours[0]
        assertEquals(
            "Tokyo, Sunny, 5°, Feels like 2°, High 9°, low 2°, 0% chance of precipitation\n" +
                "AQI 97 Moderate",
            present.describe(next = emptyList(), showsAge = false),
        )

        val rain = hours[2].copy(condition = "Rain", precipitationProbability = 60)
        assertEquals(
            listOf("10\u202fAM, Sunny, 6°", "11\u202fAM, Rain, 7°, 60%", "Updated 9:50\u202fAM"),
            present.describe(next = listOf(hours[1], rain), showsAge = true).lines().drop(2),
        )
    }

    @Test
    fun `starts with the reported weather`() {
        val updatedAt = hours[0].time

        assertEquals(hours.subList(0, 6), snapshot.hoursFrom(updatedAt).take(6))
        assertEquals(hours[1].time, snapshot.nextChange(updatedAt))
    }

    @Test
    fun `moves on when the next hour begins`() {
        val nextHour = hours[1].time

        assertEquals(hours[0], snapshot.hoursFrom(nextHour - 1).first())
        assertEquals(hours.subList(1, 7), snapshot.hoursFrom(nextHour).take(6))
        assertEquals(hours[2].time, snapshot.nextChange(nextHour))
    }

    @Test
    fun `says a day later how old it is`() {
        val tomorrow = snapshot.hoursFrom(hours[0].time + 24 * 3_600_000).first()

        assertEquals("Updated Thu 9:50\u202fAM", tomorrow.updatedLabel)
    }

    @Test
    fun `runs out one hour after the last hour has begun`() {
        val last = hours.last()
        val end = last.time + 3_600_000

        assertEquals(listOf(last), snapshot.hoursFrom(end - 1))
        assertEquals(end, snapshot.nextChange(end - 1))
        assertEquals(emptyList<Hour>(), snapshot.hoursFrom(end))
        assertNull(snapshot.nextChange(end))
    }

    @Test
    fun `starts with the first hour if the clock is behind`() {
        assertEquals(hours, snapshot.hoursFrom(hours[0].time - 1))
    }

    @Test
    fun `reads missing values as null`() {
        val hour = """{"time": 0, "label": "", "temperature": "", "highLow": null,
            "conditionCode": 0, "condition": "", "isDay": true, "precipitationProbability": null,
            "precipitationNext3h": null, "airQuality": null, "updatedLabel": "", "spoken": ""}"""
        val sparse = checkNotNull(
            WeatherSnapshot.parse(
                """{"placeId": "", "city": "", "link": "", "hours": [$hour]}""",
            ),
        )

        assertNull(sparse.hours.single().highLow)
        assertNull(sparse.hours.single().precipitationProbability)
        assertNull(sparse.hours.single().precipitationNext3h)
        assertNull(sparse.hours.single().airQuality)
    }

    @Test
    fun `is null without a forecast it can read`() {
        assertNull(WeatherSnapshot.parse(null))
        assertNull(WeatherSnapshot.parse("no JSON"))
        assertNull(WeatherSnapshot.parse("""{"city": "Tokyo"}"""))
    }
}
