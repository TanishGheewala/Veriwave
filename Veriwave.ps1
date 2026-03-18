$designFiles = Get-ChildItem -File -Filter "*.sv" | Where-Object { $_.BaseName -notmatch "_tb$" }

if ($designFiles.Count -eq 0) {
    Write-Error "[Veriwave] No design .sv file found."
    exit 1
}

if ($designFiles.Count -gt 1) {
    Write-Host "[Veriwave] Multiple .sv files found."
    $designFiles | ForEach-Object { Write-Host " - $($_.Name)" }
    Write-Error "[Veriwave] Please ensure only one .sv file is present in the directory."
    exit 1
}

$designFile = $designFiles[0]
$tbBaseName = "$($designFile.BaseName)_tb"
$tbFile = Get-ChildItem -File -Filter "$tbBaseName.sv"

if (-not $tbFile) {
    Write-Error "[Veriwave] Testbench file '$tbBaseName.sv' missing."
    exit 1
}

$simvFile = "simv"
$vcdFile = "$tbBaseName.vcd"

if (Test-Path $simvFile) {
    Remove-Item $simvFile -Force
}

if (Test-Path $vcdFile) {
    Remove-Item $vcdFile -Force
}

Write-Host "[Veriwave] Compiling $($designFile.Name) with $($tbFile.Name)"

iverilog -g2012 -o $simvFile $designFile.Name $tbFile.Name

if ($LASTEXITCODE -ne 0) {
    Write-Error "[Veriwave] Compilation failed."
    exit 1
}

Write-Host "[Veriwave] Running simulation."

vvp $simvFile

if ($LASTEXITCODE -ne 0) {
    Write-Error "[Veriwave] Simulation failed."
    exit 1
}

if (-not (Test-Path $vcdFile)) {
    Write-Error "[Veriwave] '$vcdFile' was not generated."
    exit 1
}

Write-Host "[Veriwave] Opening '$vcdFile' in GTKWave."
gtkwave $vcdFile