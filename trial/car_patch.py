"""Turns the phone app into one that an Android Automotive emulator can show. For the trial only."""
import pathlib

gradle = pathlib.Path('android/app/build.gradle.kts')
text = gradle.read_text()
assert 'minSdk = 37' in text
text = text.replace('minSdk = 37', 'minSdk = 36')
library = '    implementation("androidx.car.app:app:1.8.0")\n'
assert library in text
gradle.write_text(text.replace(library, library + '    implementation("androidx.car.app:app-automotive:1.8.0")\n'))

manifest = pathlib.Path('android/app/src/main/AndroidManifest.xml')
text = manifest.read_text()
level = text.index('android:name="androidx.car.app.minCarApiLevel"')
text = text[:level] + text[level:].replace('android:value="8"', 'android:value="5"', 1)
text = text.replace('        <!-- Read by the Flutter tool. -->\n', '''        <meta-data
            android:name="com.android.automotive"
            android:resource="@xml/automotive_app_desc" />
        <activity
            android:name="androidx.car.app.activity.CarAppActivity"
            android:exported="true"
            android:label="Tempo in the car"
            android:launchMode="singleTask"
            android:theme="@android:style/Theme.DeviceDefault.NoActionBar">
            <intent-filter>
                <action android:name="android.intent.action.MAIN" />
                <category android:name="android.intent.category.LAUNCHER" />
            </intent-filter>
            <meta-data android:name="distractionOptimized" android:value="true" />
        </activity>

        <!-- Read by the Flutter tool. -->
''', 1)
assert 'CarAppActivity' in text
manifest.write_text(text)
