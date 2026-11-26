
# Read Yogurt configuration
$config = Get-Content "C:\Users\Administrator\Documents\Shadow0-1\data\default\extra\milky-0c7e91a3-4f61-4c8f-83db-757d0bfb42ad\config.json" -Raw |
    ConvertFrom-Json

$port = $config.milky.http.port
$token = $config.milky.http.accessToken

$logFile = "$env:USERPROFILE\Desktop\dice_uptime.log"

Write-Host "Monitoring Phillip on port $port"
Write-Host "Interval: 300 seconds"

while ($true) {
    $time = Get-Date -Format "yyyy-MM-dd HH:mm:ss"

    try {
        $result = Invoke-RestMethod `
            -Uri "http://127.0.0.1:$port/api/get_login_info" `
            -Method Post `
            -Headers @{Authorization = "Bearer $token"} `
            -ContentType "application/json" `
            -Body '{}' `
            -TimeoutSec 10

        if ($result.status -eq "ok") {
            $line = "$time | ONLINE"
            Write-Host $line -ForegroundColor Green
        }
        else {
            $line = "$time | FAILED | $($result.retcode)"
            Write-Host $line -ForegroundColor Red
        }
    }
    catch {
        $line = "$time | ERROR | $($_.Exception.Message)"
        Write-Host $line -ForegroundColor Yellow
    }

    Add-Content -Path $logFile -Value $line -Encoding UTF8

    Start-Sleep -Seconds 300
}
