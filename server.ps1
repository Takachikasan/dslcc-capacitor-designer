param(
  [int]$Port = 8765
)

$Root = Split-Path -Parent $MyInvocation.MyCommand.Path
$Listener = New-Object System.Net.HttpListener
$Prefix = "http://localhost:$Port/"
$Listener.Prefixes.Add($Prefix)
$Listener.Start()

Write-Host "DS-LCC Web App running at $Prefix"
Write-Host "Serving directory: $Root"

$MimeTypes = @{
  ".html" = "text/html; charset=utf-8"
  ".css"  = "text/css; charset=utf-8"
  ".js"   = "application/javascript; charset=utf-8"
  ".json" = "application/json; charset=utf-8"
  ".svg"  = "image/svg+xml"
  ".png"  = "image/png"
  ".ico"  = "image/x-icon"
}

try {
  while ($Listener.IsListening) {
    $Context = $Listener.GetContext()
    $Req = $Context.Request
    $Res = $Context.Response

    $RelPath = $Req.Url.AbsolutePath.TrimStart("/")
    if ([string]::IsNullOrWhiteSpace($RelPath)) { $RelPath = "index.html" }
    $RelPath = $RelPath.Replace("/", "\")
    $FilePath = Join-Path $Root $RelPath

    if ((Test-Path $FilePath) -and -not (Get-Item $FilePath).PSIsContainer) {
      $Ext = [System.IO.Path]::GetExtension($FilePath).ToLowerInvariant()
      $Res.ContentType = if ($MimeTypes.ContainsKey($Ext)) { $MimeTypes[$Ext] } else { "application/octet-stream" }
      $Res.Headers.Add("Cache-Control", "no-store, no-cache, must-revalidate")
      $Bytes = [System.IO.File]::ReadAllBytes($FilePath)
      $Res.ContentLength64 = $Bytes.Length
      $Res.OutputStream.Write($Bytes, 0, $Bytes.Length)
      $Res.StatusCode = 200
    } else {
      $Res.StatusCode = 404
      $Msg = [System.Text.Encoding]::UTF8.GetBytes("404 Not Found")
      $Res.ContentLength64 = $Msg.Length
      $Res.OutputStream.Write($Msg, 0, $Msg.Length)
    }
    $Res.OutputStream.Close()
  }
} finally {
  $Listener.Stop()
  $Listener.Close()
}
