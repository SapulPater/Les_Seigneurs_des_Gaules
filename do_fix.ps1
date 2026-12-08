$ErrorActionPreference='Stop'
$path='C:\Users\Ngiu\Desktop\jeux produits\Les Seigneurs des Gaules\index.html'
$c=[System.IO.File]::ReadAllText($path,[System.Text.Encoding]::UTF8)

$target='const accepted=confirm(`${getFactionDisplayName(ally)} vous demande de restituer ${getDepartmentLabel(dept)}.\\\\n\\\\nC'
$i=$c.IndexOf($target)
Write-Host "idx=$i"
if($i -ge 0){
  $lineStart=$c.LastIndexOf("`n",$i-1)+1
  $lineEnd=$c.IndexOf("`n",$i)
  $line2=$c.IndexOf("`n",$lineEnd+1)
  # remove from lineStart to line2 (removes both confirm lines)
  $c=$c.Substring(0,$lineStart)+$c.Substring($line2+1)
  # Now fix the backslashes: replace 4 backslashes + n with 2 backslashes + n
  $c=$c.Replace("const accepted=confirm(`","const msg=")
  $c=$c.Replace('\\u00e9',[char]0x00E9)
  $c=$c.Replace('\\u00f9','\u00f9')
  $c=$c.Replace('\\u00e0','\u00e0')
  # Fix the .\\\\n\\\\n -> actual newlines in string: use \n\n in JS source
  # Actually, the old code has \\\\n\\\\n (4 backslashes rendering as \\n literal text)
  # We want \n\n (2 backslashes in JS source -> actual newlines)
  # Let's just use a simple approach: remove the backslash-n and replace with a single space
  $c=$c.Replace('.\\\\n\\\\nCe d\u00e9partement','. Ce d\u00e9partement')
  $c=$c.Replace('.\\\\n\\\\nCe d\u00e9partement','. Ce d\u00e9partement')
  # Actually, let me just do the simplest thing: build the replacement confirm line
  # Find the exact range of the remaining confirm call
}
[System.IO.File]::WriteAllText($path,$c,[System.Text.Encoding]::UTF8)
Write-Host 'done'