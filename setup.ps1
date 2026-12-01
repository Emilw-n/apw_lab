$ErrorActionPreference = "Stop"
Set-Location $PSScriptRoot

$python = Get-Command py -ErrorAction SilentlyContinue
if ($python) {
    & py -3.12 -c "import sys; sys.exit(sys.version_info < (3, 10))" 2>$null
    if ($LASTEXITCODE -eq 0) {
        $pythonCommand = "py"
        $pythonArgs = @("-3.12")
    }
}

if (-not $pythonCommand) {
    $pythonCommand = "python"
    $pythonArgs = @()
    & $pythonCommand -c "import sys; sys.exit(sys.version_info < (3, 10))"
    if ($LASTEXITCODE -ne 0) {
        throw "Python 3.10 or newer was not found."
    }
}

if (-not (Test-Path ".venv")) {
    & $pythonCommand @pythonArgs -m venv .venv
}

& .\.venv\Scripts\python.exe -m pip install --upgrade pip
& .\.venv\Scripts\python.exe -m pip install ipykernel numpy pandas polars pyarrow matplotlib jinja2
& .\.venv\Scripts\python.exe -m ipykernel install --user --name trading-workshop --display-name "Trading workshop (.venv)"

Write-Host "Done! Kernel: Trading workshop (.venv)"
