$downloads = "${env:USERPROFILE}\Downloads\"

# This function extracts the downloaded zip folder
$zipFolder = get-childitem -Path $downloads | Where-Object { $_.name -match "DevicesWithInventory"} | Sort-Object LastWriteTime | Select-Object -Last 1
$destinationFolder = $downloads
function ExtractCSV {
    Expand-Archive -Path $zipFolder -DestinationPath $destinationFolder
    Remove-Item -Path $zipFolder
}

ExtractCSV

# Identify the extracted file and import it as a CSV
$devicesCSV = get-childitem -Path $downloads | Where-Object { $_.name -match "DevicesWithInventory" -and $_.Extension -eq '.csv'}

if ($oneCSV){
    $devicesCSV | Sort-Object LastWriteTime | Select-Object -Last 1
    
} elseif ($twoCSVs){
    $devicesCSV | Sort-Object LastWriteTime | Select-Object -Last 2
}



$importDevicesCSV = Import-Csv -Path $devicesCSV | Select-Object -Property "Manufacturer","OS","OS version","Model"

# This section formats the display of the devices with the selected properties
$formattedDevices = $importDevicesCSV |
Group-Object "Manufacturer","OS","OS version" |
Select-Object @{
        Name='Count'
        Expression={$_.Count}
    }, @{
        Name='Manufacturer'
        Expression={$_.Group[0].Manufacturer}
    }, @{
        Name='OS'
        Expression={$_.Group[0].'OS'}
    }, @{
        Name='OS version'
        Expression={$_.Group[0].'OS version'}
    }, @{
        Name='Model'
        Expression={$_.Group[0].Model}
    } |
Sort-Object "OS Version" |
Format-Table -AutoSize

$formattedDevices