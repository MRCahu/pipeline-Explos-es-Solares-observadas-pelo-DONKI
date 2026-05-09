$ErrorActionPreference = "Stop"

$ProjectRoot = Resolve-Path (Join-Path $PSScriptRoot "..")
$Python = Join-Path $ProjectRoot ".venv\Scripts\python.exe"
$Notebook = Join-Path $ProjectRoot "notebooks\AULA06_DONKI_explosoes_solares_Beatriz_Bonafini.ipynb"

if (-not (Test-Path $Python)) {
    Write-Host "Ambiente virtual nao encontrado. Criando .venv..."
    python -m venv (Join-Path $ProjectRoot ".venv")
}

& $Python -m pip install --upgrade pip
& $Python -m pip install -r (Join-Path $ProjectRoot "requirements.txt")

& $Python -m jupyter nbconvert `
    --to notebook `
    --execute `
    --inplace `
    $Notebook `
    --ExecutePreprocessor.kernel_name=python3 `
    --ExecutePreprocessor.timeout=120

Write-Host "Notebook executado com sucesso."
