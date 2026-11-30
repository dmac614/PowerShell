$downloads = "${env:USERPROFILE}\Downloads\"


$entraDevices = get-childitem -Path $downloads | Where-Object { $_.name -match "exportDevices_"} | Sort-Object LastWriteTime | Select-Object -Last 2

$importDevicesCSV = Import-Csv -Path $entraDevices | Select-Object -Property "displayName","operatingSystem","operatingSystemVersion"


# This section formats the display table of the devices grouping the selected properties
$formattedDevices = $importDevicesCSV |
Group-Object "displayName","operatingSystem","operatingSystemVersion" |
Select-Object @{
        Name='Count'
        Expression={$_.Count}
    }, @{
        Name='displayName'
        Expression={$_.Group[0].displayName}
    }, @{
        Name='operatingSystem'
        Expression={$_.Group[0].'operatingSystem'}
    }, @{
        Name='operatingSystemVersion'
        Expression={$_.Group[0].'operatingSystemVersion'}
    } |
Sort-Object "operatingSystemVersion" |
Format-Table -AutoSize

$formattedDevices