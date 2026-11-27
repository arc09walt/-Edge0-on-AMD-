# EdgeChatApp.ps1
# Minimal PowerShell desktop chat app for a local OpenAI-compatible endpoint

Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

# Your local endpoint and model
$uri   = "http://127.0.0.1:8000/v1/chat/completions"
$model = "edge0-145b"

# Create the main window
$form = New-Object System.Windows.Forms.Form
$form.Text = "EdgeChat"
$form.Width = 840
$form.Height = 560
$form.StartPosition = "CenterScreen"
$form.KeyPreview = $true

# Input area
$inBox = New-Object System.Windows.Forms.TextBox
$inBox.Multiline = $true
$inBox.Location = New-Object System.Drawing.Point(12, 12)
$inBox.Size = New-Object System.Drawing.Size(808, 240)
$inBox.Font = New-Object System.Drawing.Font("Segoe UI", 11)
$form.Controls.Add($inBox)

# Output area
$outBox = New-Object System.Windows.Forms.TextBox
$outBox.Multiline = $true
$outBox.ReadOnly = $true
$outBox.Location = New-Object System.Drawing.Point(12, 268)
$outBox.Size = New-Object System.Drawing.Size(808, 200)
$outBox.Font = New-Object System.Drawing.Font("Segoe UI", 11)
$outBox.Text = "Type a message, then press Ctrl+Enter or click Send.`n`n"
$form.Controls.Add($outBox)

# Send button
$send = New-Object System.Windows.Forms.Button
$send.Text = "Send"
$send.Location = New-Object System.Drawing.Point(680, 478)
$send.Size = New-Object System.Drawing.Size(80, 40)
$form.Controls.Add($send)

# Clear button
$clear = New-Object System.Windows.Forms.Button
$clear.Text = "Clear"
$clear.Location = New-Object System.Drawing.Point(768, 478)
$clear.Size = New-Object System.Drawing.Size(60, 40)
$form.Controls.Add($clear)

# Send message function
function SendMessage {
    $text = $inBox.Text.Trim()

    if ([string]::IsNullOrWhiteSpace($text)) {
        $outBox.Text += "Type something first.`n`n"
        return
    }

    # Build the JSON payload
    $payload = @{
        model = $model
        messages = @(
            @{
                role = "user"
                content = $text
            }
        )
        max_tokens = 4000
    }

    $json = ConvertTo-Json $payload -Depth 10

    $outBox.Text += "User:`n$text`n`nSending...`n"

    try {
        $response = Invoke-RestMethod `
            -Uri $uri `
            -Method Post `
            -ContentType "application/json" `
            -Body $json

        $reply = $response.choices[0].message.content

        $outBox.Text += "`nAssistant:`n$reply`n`n"
    } catch {
        $outBox.Text += "`nError:`n$($_.Message)`n`n"
    }

    $inBox.Text = ""
    $inBox.Focus()
}

# Button clicks
$send.Add_Click({ SendMessage })
$clear.Add_Click({ $outBox.Text = "" })

# Ctrl+Enter to send
$inBox.Add_KeyDown({
    if ($eventArgs.KeyCode -eq "Enter" -and $eventArgs.Control) {
        SendMessage
        $eventArgs.SuppressKeyPress = $true
    }
})

# Run the app
$form.ShowDialog()
