$packageName = 'zstandard'
$packageVersion = '1.6.0'
$urlArray = @('https://github.com/meta/zstd/releases/download/v1.6.0/zstd-v1.6.0-win32.zip', 'https://github.com/meta/zstd/releases/download/v1.6.0/zstd-v1.6.0-win64.zip')
$url = $urlArray[0]
$checksum = '8484b68316dfa95df293c48a81eb6df64a2c8e9dcdb29ad887948e7e564cc10eb3bd70e3ff2cdbaff72c1cd75129dff195ce4867b79cce66587ff94c74c46552'
$checksumType = 'sha512'
$url64 = $urlArray[1]
$checksum64 = '975f2c9fda7ef36514f08f5d1860df2e5eb6a4c68f1bc5f60f90b76f547830572c76118376915a599f04403c408527e41cfda9cae57255d8bf5423cdfe76fe6b'
$checksumType64 = 'sha512'
$toolsDir = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"
 
Install-ChocolateyZipPackage -PackageName "$packageName" `
                             -Url "$url" `
                             -UnzipLocation "$toolsDir" `
                             -Url64bit "$url64" `
                             -Checksum "$checksum" `
                             -ChecksumType "$checksumType" `
                             -Checksum64 "$checksum64" `
                             -ChecksumType64 "$checksumType64"
