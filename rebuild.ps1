[CmdletBinding()]
param(
    [string]$InputApk = (Join-Path $PSScriptRoot 'DogeandBee.apk'),
    [string]$ProjectDir = (Join-Path $PSScriptRoot 'apktool-project'),
    [string]$OutputApk = (Join-Path $PSScriptRoot 'DogeandBee-NoAds.apk'),
    [string]$ApktoolJar = 'C:\Windows\apktool.jar',
    [string]$BuildTools = 'D:\SDK\build-tools\36.0.0',
    [string]$KeyStore = (Join-Path $PSScriptRoot '.signing\dogeandbee-test.p12')
)

$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

function Invoke-Checked {
    param([string]$Executable, [string[]]$Arguments)
    & $Executable @Arguments
    if ($LASTEXITCODE -ne 0) {
        throw "$Executable failed with exit code $LASTEXITCODE"
    }
}

$InputApk = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($InputApk)
$ProjectDir = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($ProjectDir)
$OutputApk = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($OutputApk)
$KeyStore = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($KeyStore)
$expectedHash = 'C4D6D8D430163B3ECF10452FEDEE5A6306E37A8F73C7352F51ECD1476A83A74E'
if ((Get-FileHash -LiteralPath $InputApk -Algorithm SHA256).Hash -ne $expectedHash) {
    throw 'The input APK does not match Doge and Bee 1.0.6 (version code 7).'
}
if ($InputApk -eq $OutputApk) {
    throw 'Choose a different output path to preserve the original APK.'
}

$zipalign = Join-Path $BuildTools 'zipalign.exe'
$signer = Join-Path $BuildTools 'apksigner.bat'
foreach ($dependency in @($ApktoolJar, $zipalign, $signer)) {
    if (-not (Test-Path -LiteralPath $dependency -PathType Leaf)) {
        throw "Missing build dependency $dependency"
    }
}

$jobId = [Guid]::NewGuid().ToString('N')
$outputDirectory = Split-Path -Parent $OutputApk
$null = New-Item -ItemType Directory -Force -Path $outputDirectory
$buildDir = Join-Path $outputDirectory ".doge-build-$jobId"
$null = New-Item -ItemType Directory -Path $buildDir
try {
    if (-not (Test-Path -LiteralPath $ProjectDir)) {
        $null = New-Item -ItemType Directory -Force -Path (Split-Path -Parent $ProjectDir)
        $stage = Join-Path (Split-Path -Parent $ProjectDir) ('.p' + $jobId.Substring(0, 6))
        Invoke-Checked java @('-jar', $ApktoolJar, 'd', '-o', $stage, $InputApk)
        Invoke-Checked python @((Join-Path $PSScriptRoot 'prepare_project.py'), $stage)
        & python -c 'import importlib.util,sys; sys.exit(importlib.util.find_spec("UnityPy") is None)'
        if ($LASTEXITCODE -ne 0) {
            $unityPackages = Join-Path $PSScriptRoot '.work\unity-python'
            if (-not (Test-Path -LiteralPath (Join-Path $unityPackages 'UnityPy'))) {
                Invoke-Checked python @('-m', 'pip', 'install', '--target', $unityPackages, 'UnityPy==1.25.4')
            }
            $previousPythonPath = $env:PYTHONPATH
            $env:PYTHONPATH = $unityPackages
            try {
                Invoke-Checked python @((Join-Path $PSScriptRoot 'patch_reward_art.py'), $stage)
            }
            finally {
                $env:PYTHONPATH = $previousPythonPath
            }
        } else {
            Invoke-Checked python @((Join-Path $PSScriptRoot 'patch_reward_art.py'), $stage)
        }
        [IO.Directory]::Move($stage, $ProjectDir)
    }
    if (-not (Test-Path -LiteralPath (Join-Path $ProjectDir 'apktool.yml') -PathType Leaf)) {
        throw "Invalid Apktool project at $ProjectDir"
    }

    $unsigned = Join-Path $buildDir 'unsigned.apk'
    $aligned = Join-Path $buildDir 'aligned.apk'
    $signed = Join-Path $buildDir 'signed.apk'
    Invoke-Checked java @('-jar', $ApktoolJar, 'b', '--use-aapt2', '-o', $unsigned, $ProjectDir)
    Invoke-Checked $zipalign @('-P', '16', '-f', '4', $unsigned, $aligned)

    $keyAlias = 'dogeandbee-test'
    $testPassword = 'android'
    if (-not (Test-Path -LiteralPath $KeyStore)) {
        $null = New-Item -ItemType Directory -Force -Path (Split-Path -Parent $KeyStore)
        Invoke-Checked keytool @('-genkeypair', '-noprompt', '-storetype', 'PKCS12', '-keystore', $KeyStore,
            '-storepass', $testPassword, '-alias', $keyAlias, '-dname', 'CN=Doge and Bee Local Test',
            '-keyalg', 'RSA', '-keysize', '2048', '-validity', '10000')
    }
    Invoke-Checked $signer @('sign', '--ks', $KeyStore, '--ks-key-alias', $keyAlias,
        '--ks-pass', "pass:$testPassword", '--v4-signing-enabled', 'false', '--out', $signed, $aligned)
    Invoke-Checked $signer @('verify', '--verbose', $signed)
    Invoke-Checked $zipalign @('-c', '-P', '16', '4', $signed)
    Invoke-Checked python @((Join-Path $PSScriptRoot 'verify_apk.py'), $signed)
    Move-Item -LiteralPath $signed -Destination $OutputApk -Force
    Write-Host "APK: $OutputApk"
}
finally {
    foreach ($artifact in @('unsigned.apk', 'aligned.apk', 'signed.apk')) {
        $path = Join-Path $buildDir $artifact
        if (Test-Path -LiteralPath $path) { Remove-Item -LiteralPath $path }
    }
    [IO.Directory]::Delete($buildDir)
}
