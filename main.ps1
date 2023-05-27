# Set location for installers
$CURRENT_USER_DOWNLOAD_FOLDER = [Environment]::GetFolderPath([Environment+SpecialFolder]::UserProfile) + "\Downloads"
$DEFAULT_EXTENSION = ".exe"
$INSTALLER_LOCATION = "$CURRENT_USER_DOWNLOAD_FOLDER\installer"
# Set file for list of softwares
$LIST_SOFTWARES_FILE = "listSoftwares.txt"

function installSoftware {
  
  # Set parameter
  param(
    [string]$software
  )
  
  # Set the variables here
  $softwareParts = $software.Split("|")
  $name = $softwareParts[0]
  $url = $softwareParts[1]

  # Write title
  Write-Output $name.ToUpper() | Write-Host -ForegroundColor Green
  
  #Set extension
  $extension = [System.IO.Path]::GetExtension($url)
  if ([string]::IsNullOrWhiteSpace($extension)) {
    $installerLocation = "$INSTALLER_LOCATION$DEFAULT_EXTENSION"
  } 
  else {
    $installerLocation = "$INSTALLER_LOCATION$extension"
  }
  
  # Download the file to the output path
  Write-Output "Downloading $installerLocation..."
  (New-Object System.Net.WebClient).DownloadFile($url, $installerLocation)

  # Run the installer
  Write-Output "Running Installation..."
  $installerProcess = Start-Process -FilePath $installerLocation -ArgumentList '/S' -PassThru
  
  # Wait for the installer process to exit
  Write-Output "Waiting for the installer..."
  $installerProcess | Wait-Process
  
  # Delete the installer
  Write-Output "Deleting Installer"
  Remove-Item -Path $installerLocation -Force
  
  # Separate download
  Write-Output "#########################################################################################"
}

function main {

  # Start a timer
  $start_time = Get-Date
  
  # Get all softwares to install
  $listSoftwares = Get-Content $LIST_SOFTWARES_FILE
  foreach ($software in $listSoftwares) {
	installSoftware -software $software
  }
  
  # End the timer and output the total time taken
  Write-Output "Script completed. Total time taken: $((Get-Date).Subtract($start_time).Seconds) second(s)" | Write-Host -ForegroundColor Yellow
  Write-Output "#########################################################################################"
}

# Execute Script
main


