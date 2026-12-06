$root  = "$env:LOCALAPPDATA\Microsoft\WinGet\Packages"
$bison = (Get-ChildItem $root -Recurse -Filter "win_bison.exe" -ErrorAction SilentlyContinue | Select-Object -First 1).FullName
$flex  = (Get-ChildItem $root -Recurse -Filter "win_flex.exe"  -ErrorAction SilentlyContinue | Select-Object -First 1).FullName

if (-not $bison -or -not $flex) {
    Write-Host "win_bison ba win_flex paoa jayni"
    exit 1
}

& $bison -d -o build/calc.tab.c src/calc.y
& $flex --wincompat -o build/lex.yy.c src/calc.l
gcc -Ibuild build/calc.tab.c build/lex.yy.c -o build/calc.exe -lm
if ($LASTEXITCODE -eq 0) { Write-Host "Build OK" }
