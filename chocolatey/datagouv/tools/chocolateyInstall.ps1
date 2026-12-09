$ErrorActionPreference = 'Stop'

$url = 'https://github.com/datagouv/datagouv-cli/releases/download/v0.4.3/datagouv-windows-amd64.zip'
$checksum = 'f527c915ac200ec7f45e89bbae065124921bbb51dd8ac0783147b2a4ed4757b6'
$checksumType = 'sha256'

$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition
$installDir = Join-Path $toolsDir 'datagouv'
$file = Join-Path $installDir 'datagouv.exe'

$packageArgs = @{
  packageName   = $env:ChocolateyPackageName
  unzipLocation = $toolsDir
  url           = $url
  checksum      = $checksum
  checksumType  = $checksumType
}

Install-ChocolateyZipPackage @packageArgs
Install-BinFile -Path $file -Name 'datagouv'
