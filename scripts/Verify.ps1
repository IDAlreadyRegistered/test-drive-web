<#
.SYNOPSIS
从前端仓库根目录安装锁定依赖、类型检查/构建与差异检查，不调用Maven。
.PARAMETER NodeExecutable
符合package.json engines的Node可执行文件，缺省使用PATH。
.PARAMETER NpmCli
npm-cli.js路径，留空时从已安装npm.cmd定位。
#>
param([string]$NodeExecutable = 'node', [string]$NpmCli = '')
$ErrorActionPreference = 'Stop'
$projectRoot = Split-Path $PSScriptRoot -Parent
if (-not $NpmCli) {
    $npmCommand = Get-Command npm.cmd -ErrorAction Stop
    $NpmCli = Join-Path (Split-Path $npmCommand.Source) 'node_modules\npm\bin\npm-cli.js'
}
$env:Path = (Split-Path (Get-Command $NodeExecutable).Source) + ';' + $env:Path
Push-Location $projectRoot
try {
    & $NodeExecutable $NpmCli ci --no-audit --no-fund
    if ($LASTEXITCODE -ne 0) { throw '前端依赖安装失败，请检查Node版本' }
    & $NodeExecutable $NpmCli run build
    if ($LASTEXITCODE -ne 0) { throw '前端类型检查或构建失败' }
    git diff HEAD --check
    if ($LASTEXITCODE -ne 0) { throw '差异格式检查失败' }
} finally { Pop-Location }
