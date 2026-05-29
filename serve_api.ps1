# HTTP Server with REST API for Vehicle System Demo
# Static files + JSON CRUD API
$root = "C:\Users\PC\Desktop\โปรเจคเติ้ล\offsite_demo"
$dataDir = "$root\data"
$port = 8080
$prefix = "http://localhost:$port/"
$utf8 = [System.Text.UTF8Encoding]::new($false)

$listener = New-Object System.Net.HttpListener
$listener.Prefixes.Add($prefix)
$listener.Start()
Write-Host "🚀 Server running at $prefix"
Write-Host "📁 Root: $root"
Write-Host "💾 Data: $dataDir"
Write-Host "📡 API: $prefix`api/{table}"
Write-Host "Press Ctrl+C to stop"
Write-Host ""

try { Start-Process "msedge.exe" $prefix -ErrorAction Stop } catch { try { Start-Process "chrome.exe" $prefix -ErrorAction Stop } catch { & cmd /c start "" $prefix } }

while ($listener.IsListening) {
    try {
        $ctx = $listener.GetContext()
        $req = $ctx.Request
        $resp = $ctx.Response
        $url = $req.Url.AbsolutePath
        $method = $req.HttpMethod
        $ts = [DateTime]::Now.ToString('HH:mm:ss')

        # CORS headers
        $resp.Headers.Add("Access-Control-Allow-Origin", "*")
        $resp.Headers.Add("Access-Control-Allow-Methods", "GET, POST, PUT, DELETE, OPTIONS")
        $resp.Headers.Add("Access-Control-Allow-Headers", "Content-Type")

        if ($method -eq "OPTIONS") {
            $resp.StatusCode = 204; $resp.Close(); continue
        }

        # =============== API Routes ===============
        if ($url -match "^/api/([\w-]+)/?(.*)$") {
            $table = $matches[1]
            $itemId = $matches[2]
            $jsonFile = "$dataDir\$table.json"
            Write-Host "[$ts] 📡 $method /api/$table$(if($itemId){'/'+$itemId})" -ForegroundColor Cyan

            $resp.ContentType = "application/json; charset=utf-8"

            if (-not (Test-Path $jsonFile)) {
                # Create empty file
                [System.IO.File]::WriteAllText($jsonFile, "[]", $utf8)
            }

            # Read current data
            $rawJson = [System.IO.File]::ReadAllText($jsonFile, $utf8)
            if ([string]::IsNullOrWhiteSpace($rawJson)) { $rawJson = "[]" }
            $data = $rawJson | ConvertFrom-Json
            if ($data -isnot [array]) { $data = @($data) }

            if ($method -eq "GET") {
                if ($itemId) {
                    # GET /api/table/{id}
                    $item = $data | Where-Object { $_.id -eq $itemId -or $_.code -eq $itemId -or $_.request_id -eq $itemId }
                    if ($item) {
                        $body = $item | ConvertTo-Json -Depth 10
                    } else {
                        $resp.StatusCode = 404
                        $body = '{"error":"Not found"}'
                    }
                } else {
                    # GET /api/table → all
                    $body = $rawJson
                }
            }
            elseif ($method -eq "POST") {
                # POST /api/table → create new
                $bodyStream = New-Object System.IO.StreamReader($req.InputStream)
                $bodyText = $bodyStream.ReadToEnd()
                $bodyStream.Close()
                $newItem = $bodyText | ConvertFrom-Json
                $newList = @($data) + @($newItem)
                $newJson = $newList | ConvertTo-Json -Depth 10
                [System.IO.File]::WriteAllText($jsonFile, $newJson, $utf8)
                $resp.StatusCode = 201
                $body = $newItem | ConvertTo-Json -Depth 10
                Write-Host "  ✓ Added 1 record to $table" -ForegroundColor Green
            }
            elseif ($method -eq "PUT" -and $itemId) {
                # PUT /api/table/{id} → update
                $bodyStream = New-Object System.IO.StreamReader($req.InputStream)
                $bodyText = $bodyStream.ReadToEnd()
                $bodyStream.Close()
                $updated = $bodyText | ConvertFrom-Json
                $newList = $data | ForEach-Object {
                    if ($_.id -eq $itemId -or $_.code -eq $itemId -or $_.request_id -eq $itemId) { $updated } else { $_ }
                }
                $newJson = @($newList) | ConvertTo-Json -Depth 10
                [System.IO.File]::WriteAllText($jsonFile, $newJson, $utf8)
                $body = $updated | ConvertTo-Json -Depth 10
                Write-Host "  ✓ Updated $table/$itemId" -ForegroundColor Yellow
            }
            elseif ($method -eq "DELETE" -and $itemId) {
                # DELETE /api/table/{id}
                $newList = $data | Where-Object { $_.id -ne $itemId -and $_.code -ne $itemId -and $_.request_id -ne $itemId }
                $newJson = @($newList) | ConvertTo-Json -Depth 10
                [System.IO.File]::WriteAllText($jsonFile, $newJson, $utf8)
                $body = '{"deleted":true}'
                Write-Host "  ✓ Deleted $table/$itemId" -ForegroundColor Red
            }
            else {
                $resp.StatusCode = 405
                $body = '{"error":"Method not allowed"}'
            }

            $bytes = $utf8.GetBytes($body)
            $resp.ContentLength64 = $bytes.Length
            $resp.OutputStream.Write($bytes, 0, $bytes.Length)
            $resp.Close()
            continue
        }

        # =============== Static Files ===============
        if ($url -eq "/") { $url = "/index.html" }
        $file = Join-Path $root $url.TrimStart('/').Replace('/', '\')
        Write-Host "[$ts] $method $url" -ForegroundColor Gray

        if (Test-Path $file -PathType Leaf) {
            $bytes = [System.IO.File]::ReadAllBytes($file)
            $ext = [System.IO.Path]::GetExtension($file).ToLower()
            $mime = switch ($ext) {
                ".html" { "text/html; charset=utf-8" }
                ".css" { "text/css; charset=utf-8" }
                ".js" { "application/javascript; charset=utf-8" }
                ".json" { "application/json; charset=utf-8" }
                ".png" { "image/png" }
                ".jpg" { "image/jpeg" }
                ".svg" { "image/svg+xml" }
                default { "application/octet-stream" }
            }
            $resp.ContentType = $mime
            $resp.ContentLength64 = $bytes.Length
            $resp.OutputStream.Write($bytes, 0, $bytes.Length)
        } else {
            $msg = $utf8.GetBytes("404 Not Found: $url")
            $resp.StatusCode = 404
            $resp.OutputStream.Write($msg, 0, $msg.Length)
        }
        $resp.Close()
    } catch {
        Write-Host "Error: $_" -ForegroundColor Red
    }
}
