# Mini serveur HTTP local pour tester le jeu sur le telephone
# Usage : clic droit sur ce fichier -> "Executer avec PowerShell"
$root = "c:\Users\Ngiu\Desktop\jeux produits\Les Seigneurs des Gaules"
$port = 8000

$listener = [System.Net.Sockets.TcpListener]::new([System.Net.IPAddress]::Any, $port)
$listener.Start()
Write-Host "=============================================" -ForegroundColor Yellow
Write-Host " Serveur lance ! Sur ton telephone (meme Wi-Fi) :" -ForegroundColor Yellow
Write-Host " Ouvre Chrome -> http://192.168.1.100:8000" -ForegroundColor Green
Write-Host "=============================================" -ForegroundColor Yellow
Write-Host "(Laisse cette fenetre ouverte. Ctrl+C pour arreter.)"

while($true){
  $client = $listener.AcceptTcpClient()
  try {
    $stream = $client.GetStream()
    $reader = New-Object IO.StreamReader($stream)
    $reqLine = $reader.ReadLine()
    if($reqLine -match "^GET\s+(\S+)"){
      $path = [Uri]::UnescapeDataString($Matches[1]).Split("?")[0]
      if($path -eq "/"){$path = "/index.html"}
      $file = Join-Path $root ($path.TrimStart("/") -replace "/","\")
      if(Test-Path $file -PathType Leaf){
        $bytes = [IO.File]::ReadAllBytes($file)
        $ct = "application/octet-stream"
        if($file -match "\.html?$"){$ct="text/html; charset=utf-8"}
        elseif($file -match "\.png$"){$ct="image/png"}
        elseif($file -match "\.js$"){$ct="application/javascript"}
        elseif($file -match "\.css$"){$ct="text/css"}
        $hdr = "HTTP/1.1 200 OK`r`nContent-Type: $ct`r`nContent-Length: $($bytes.Length)`r`nConnection: close`r`n`r`n"
        $hb = [Text.Encoding]::ASCII.GetBytes($hdr)
        $stream.Write($hb,0,$hb.Length)
        $stream.Write($bytes,0,$bytes.Length)
      } else {
        $body = [Text.Encoding]::ASCII.GetBytes("404 Not Found")
        $hdr = "HTTP/1.1 404 Not Found`r`nContent-Length: $($body.Length)`r`nConnection: close`r`n`r`n"
        $hb = [Text.Encoding]::ASCII.GetBytes($hdr)
        $stream.Write($hb,0,$hb.Length)
        $stream.Write($body,0,$body.Length)
      }
      $stream.Close()
    }
  } catch {}
  finally { $client.Close() }
}