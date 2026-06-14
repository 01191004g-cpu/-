<#
.SYNOPSIS
  Sends a Telegram notification when a Claude Code hook fires.

.DESCRIPTION
  Invoked by the Stop and Notification hooks defined in .claude/settings.json.
  Claude Code pipes the hook payload (JSON) to this script's stdin, and passes
  the event type as the first positional argument.

.NOTES
  Bot token / chat id are read from environment variables when present, and
  otherwise fall back to the values below. To keep the token out of git, set
  TELEGRAM_BOT_TOKEN / TELEGRAM_CHAT_ID instead of editing this file.
#>

param(
    [string]$EventType = "Event"
)

# ===== Telegram configuration =====
$BotToken = if ($env:TELEGRAM_BOT_TOKEN) { $env:TELEGRAM_BOT_TOKEN } else { "8796380132:AAG-qHi3Hz6W7rX8aqyS7qWjljIjL-FovBk" }
$ChatId   = if ($env:TELEGRAM_CHAT_ID)   { $env:TELEGRAM_CHAT_ID }   else { "8731674032" }

# ===== Read the hook payload from stdin (JSON) =====
$raw = ""
try { $raw = [Console]::In.ReadToEnd() } catch { }

$cwd  = ""
$note = ""
try {
    if ($raw) {
        $payload = $raw | ConvertFrom-Json
        if ($payload.cwd)     { $cwd  = [string]$payload.cwd }
        if ($payload.message) { $note = [string]$payload.message }
    }
} catch { }

$project = if ($cwd) { Split-Path $cwd -Leaf } else { "" }

# ===== Build the message =====
switch ($EventType) {
    "Stop"         { $text = "✅ Claude Code: 작업 완료" }
    "Notification" { $text = "🔔 Claude Code: 입력/허가 대기 중" }
    default        { $text = "Claude Code: $EventType" }
}
if ($project) { $text += "`n📁 $project" }
if ($note)    { $text += "`n💬 $note" }
$text += "`n🕒 " + (Get-Date -Format "yyyy-MM-dd HH:mm:ss")

# ===== Send to Telegram =====
$uri  = "https://api.telegram.org/bot$BotToken/sendMessage"
$body = @{ chat_id = $ChatId; text = $text } | ConvertTo-Json -Compress
$bytes = [System.Text.Encoding]::UTF8.GetBytes($body)

try {
    Invoke-RestMethod -Uri $uri -Method Post `
        -ContentType "application/json; charset=utf-8" `
        -Body $bytes -TimeoutSec 10 | Out-Null
} catch {
    # Never let a notification failure block Claude Code.
}

exit 0
