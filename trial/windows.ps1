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
Add-Type -Namespace Win -Name User -MemberDefinition @'
[DllImport("user32.dll")] public static extern bool SetForegroundWindow(IntPtr window);
[DllImport("user32.dll")] public static extern IntPtr GetForegroundWindow();
[DllImport("user32.dll")] public static extern bool SetCursorPos(int x, int y);
[DllImport("user32.dll")] public static extern void mouse_event(uint flags, int x, int y, int data, UIntPtr extra);
[DllImport("user32.dll")] public static extern bool MoveWindow(IntPtr window, int x, int y, int width, int height, bool repaint);
[DllImport("user32.dll")] public static extern bool GetWindowRect(IntPtr window, int[] rect);
'@
function Press($keys) { [System.Windows.Forms.SendKeys]::SendWait($keys); Start-Sleep 3 }
function Click($x, $y) {
  [Win.User]::SetCursorPos($x, $y) | Out-Null
  Start-Sleep -Milliseconds 300
  [Win.User]::mouse_event(2, 0, 0, 0, [UIntPtr]::Zero)
  [Win.User]::mouse_event(4, 0, 0, 0, [UIntPtr]::Zero)
  Start-Sleep 2
}
function Rect($process) {
  $rect = [int[]]::new(4)
  [Win.User]::GetWindowRect($process.MainWindowHandle, $rect) | Out-Null
  "$rect"
}
$app = Start-Process $exe -PassThru
Start-Sleep 15
Shot '01-first-start'
"running: $(-not $app.HasExited), title: $((Get-Process -Id $app.Id).MainWindowTitle)"
Stop-Process -Id $app.Id
Start-Sleep 2
Get-ChildItem -Recurse "$env:APPDATA\Tempo" -ErrorAction SilentlyContinue | ForEach-Object { $_.FullName }
$folder = "$env:APPDATA\Tempo\Tempo Weather App"
New-Item -ItemType Directory -Force $folder | Out-Null
$places = Get-Content trial\places.json -Raw
@{ places = $places } | ConvertTo-Json -Compress | Set-Content "$folder\shared_preferences.json" -Encoding utf8NoBOM
$app = Start-Process $exe -PassThru
Start-Sleep 15
Shot '02-dashboard'
$app.Refresh()
"window: $(Rect $app), in front: $([Win.User]::GetForegroundWindow() -eq $app.MainWindowHandle)"
Click 640 120
Press '^,'
Shot '03-settings'
Press '{ESC}'
Press '^k'
Press 'Osaka'
Start-Sleep 3
Shot '04-search'
Press '{ENTER}'
Start-Sleep 4
Shot '05-osaka'
Set-ItemProperty -Path HKCU:\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize -Name AppsUseLightTheme -Value 0
Set-ItemProperty -Path HKCU:\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize -Name SystemUsesLightTheme -Value 0
Start-Sleep 3
Shot '06-after-theme-change'
[Win.User]::MoveWindow($app.MainWindowHandle, 200, 40, 460, 660, $true) | Out-Null
Start-Sleep 3
Shot '07-narrow'
"window: $(Rect $app)"
"running: $(-not $app.HasExited)"
$app.CloseMainWindow()
Start-Sleep 4
"closed: $($app.HasExited), code: $($app.ExitCode)"
Get-Content "$folder\shared_preferences.json" -Raw | ForEach-Object { $_.Substring(0, [Math]::Min(400, $_.Length)) }
Get-ChildItem $folder | ForEach-Object { "$($_.Name) $($_.Length)" }
Set-ItemProperty -Path 'HKCU:\Control Panel\International' -Name sShortTime -Value 'HH:mm'
$app = Start-Process $exe -PassThru
Start-Sleep 12
$app.Refresh()
Shot '08-started-again'
"window: $(Rect $app)"
Stop-Process -Id $app.Id
Get-WinEvent -FilterHashtable @{ LogName = 'Application'; Level = 2 } -MaxEvents 10 -ErrorAction SilentlyContinue | Format-List TimeCreated, Message
Get-ChildItem shots
exit 0
