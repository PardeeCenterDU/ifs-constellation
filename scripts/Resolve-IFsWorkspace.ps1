[CmdletBinding()]
param(
    [string]$IfsRoot,
    [string]$ConfigPath = (Join-Path $PSScriptRoot '../config.local.json'),
    [switch]$RequireSource
)

$ErrorActionPreference = 'Stop'
$config = [pscustomobject]@{}
if (Test-Path -LiteralPath $ConfigPath -PathType Leaf) {
    $config = Get-Content -LiteralPath $ConfigPath -Raw | ConvertFrom-Json
}

if (-not $IfsRoot) { $IfsRoot = $env:IFS_DEV_ROOT }
if (-not $IfsRoot) { $IfsRoot = $config.ifs_dev_root }
if (-not $IfsRoot) {
    throw 'Supply -IfsRoot, set IFS_DEV_ROOT, or set ifs_dev_root in config.local.json.'
}
$root = Get-Item -LiteralPath ([Environment]::ExpandEnvironmentVariables($IfsRoot))
if (-not $root.PSIsContainer) { throw "IFs root must be a directory: $IfsRoot" }

function Resolve-IfsPath([string]$Value, [string]$Default) {
    if (-not $Value) { $Value = $Default }
    if (-not $Value) { return $null }
    $Value = [Environment]::ExpandEnvironmentVariables($Value)
    if (-not [IO.Path]::IsPathRooted($Value)) { $Value = Join-Path $root.FullName $Value }
    [IO.Path]::GetFullPath($Value)
}

$source = Resolve-IfsPath '' 'Code.Ifs-Translation'
$models = Resolve-IfsPath '' 'Code.Ifs-Translation/src/IFs.Core/Models'
$data = Resolve-IfsPath $config.ifs_data_dir 'DATA'
$runs = Resolve-IfsPath $config.ifs_runfiles_dir 'RUNFILES'
$scenarios = Resolve-IfsPath $config.ifs_scenario_dir 'Scenario'
$hasModels = (Test-Path -LiteralPath (Join-Path $models 'Commons.vb') -PathType Leaf) -and
    (Test-Path -LiteralPath (Join-Path $models 'DeclareVars.vb') -PathType Leaf)

if ($RequireSource -and -not $hasModels) {
    throw "Development model source is missing under $models (expected Commons.vb and DeclareVars.vb)."
}

$projects = @()
if ($hasModels) {
    $projects = @(Get-ChildItem -LiteralPath $source -Recurse -File |
        Where-Object { $_.Extension -in '.sln', '.slnx', '.vbproj', '.csproj' } |
        Sort-Object FullName | Select-Object -ExpandProperty FullName)
}

[ordered]@{
    ifs_dev_root = $root.FullName
    ifs_source_dir = $source
    ifs_models_dir = $models
    has_model_source = $hasModels
    ifs_data_dir = $data
    has_data = (Test-Path -LiteralPath $data -PathType Container)
    ifs_runfiles_dir = $runs
    has_runfiles = (Test-Path -LiteralPath $runs -PathType Container)
    ifs_scenario_dir = $scenarios
    has_scenarios = (Test-Path -LiteralPath $scenarios -PathType Container)
    ifs_archive_root = (Resolve-IfsPath $config.ifs_archive_root '')
    ifs_derived_data_dir = (Resolve-IfsPath $config.ifs_derived_data_dir '')
    project_candidates = $projects
} | ConvertTo-Json -Depth 4
