$ErrorActionPreference = 'Stop'
. "$PSScriptRoot/activate-idf61.ps1"
$root = Split-Path $PSScriptRoot
python "$env:IDF_PATH/tools/idf.py" -C "$root" build
exit $LASTEXITCODE
