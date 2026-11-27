# Plants the Desktop shortcut for the Edge0 AMD interface app.
# Run once. The shortcut wakes the brain (hidden, no window) and opens its chat.
$name = "Edge0-145B on AMD"
$base = "D:\edge0"
$shell = New-Object -ComObject WScript.Shell
$link = $shell.CreateShortcut("$env:USERPROFILE\Desktop\$name.lnk")
$link.TargetPath = "$base\Start-Edge0.cmd"
$link.WorkingDirectory = $base
$link.IconLocation = "$base\edge0-app.ico"
$link.Description = "Wake the Edge0-145B brain on the RX 6800 and open its chat."
$link.Save()
Write-Host "Shortcut planted on the Desktop: $name"
