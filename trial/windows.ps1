# Starts the app on Windows and looks at it.
$ErrorActionPreference = 'Continue'
Add-Type -AssemblyName System.Windows.Forms, System.Drawing
New-Item -ItemType Directory -Force shots | Out-Null
$exe = (Resolve-Path build\windows\x64\runner\Debug\tempo_weather_app.exe).Path
function Shot($name) {
  $bounds = [System.Windows.Forms.Screen]::PrimaryScreen.Bounds
  $bitmap = New-Object System.Drawing.Bitmap $bounds.Width, $bounds.Height
  [System.Drawing.Graphics]::FromImage($bitmap).CopyFromScreen($bounds.Location, [System.Drawing.Point]::Empty, $bounds.Size)
  $bitmap.Save("$PWD\shots\$name.png")
}
function Press($keys) { [System.Windows.Forms.SendKeys]::SendWait($keys); Start-Sleep 3 }
$app = Start-Process $exe -PassThru
Start-Sleep 15
Shot '01-first-start'
"running: $(-not $app.HasExited), title: $((Get-Process -Id $app.Id).MainWindowTitle)"
Stop-Process -Id $app.Id
Start-Sleep 2
$data = Get-ChildItem -Path $env:APPDATA, $env:LOCALAPPDATA -Recurse -Filter shared_preferences.json -ErrorAction SilentlyContinue
$data | ForEach-Object { $_.FullName }
$folder = if ($data) { $data[0].DirectoryName } else { "$env:APPDATA\com.example\tempo_weather_app" }
Get-ChildItem -Recurse "$env:APPDATA\com.example*" -ErrorAction SilentlyContinue | ForEach-Object { $_.FullName }
New-Item -ItemType Directory -Force $folder | Out-Null
$places = Get-Content trial\places.json -Raw
@{ places = $places } | ConvertTo-Json -Compress | Set-Content "$folder\shared_preferences.json" -Encoding utf8NoBOM
$app = Start-Process $exe -PassThru
Start-Sleep 15
Shot '02-dashboard'
Press '^,'
Shot '03-settings'
Press '{ESC}'
Press '^k'
Press 'Osaka'
Start-Sleep 3
Shot '04-search'
Press '{ESC}'
Press '{ESC}'
Set-ItemProperty -Path HKCU:\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize -Name AppsUseLightTheme -Value 0
Start-Sleep 3
Shot '05-after-theme-change'
"running: $(-not $app.HasExited)"
$app.CloseMainWindow()
Start-Sleep 3
"closed: $($app.HasExited), code: $($app.ExitCode)"
$app = Start-Process $exe -PassThru
Start-Sleep 12
Shot '06-dark'
Stop-Process -Id $app.Id
Get-WinEvent -FilterHashtable @{ LogName = 'Application'; Level = 2 } -MaxEvents 10 -ErrorAction SilentlyContinue | Format-List TimeCreated, Message
Get-ChildItem shots
exit 0
