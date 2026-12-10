$ErrorActionPreference = 'Stop'

$url = 'https://github.com/datagouv/datagouv-cli/releases/download/v0.4.4/datagouv-windows-amd64.zip'
$checksum = '88427f547d1e43160b98c275812fecf95d586718571ea6fdd83cf5e59df34176'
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
