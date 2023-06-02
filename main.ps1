$DEFAULT_EXTENSION = ".exe"
$INSTALLER_FOLDER_NAME = "installers"
$INSTALLER_NAME = "installer"
# Set location for installers
$CURRENT_USER_DOWNLOAD_FOLDER = [Environment]::GetFolderPath([Environment+SpecialFolder]::UserProfile) + "\Downloads"
$INSTALLER_FOLDER_LOCATION = "$CURRENT_USER_DOWNLOAD_FOLDER\$INSTALLER_FOLDER_NAME"
$INSTALLER_LOCATION = "$INSTALLER_FOLDER_LOCATION\$INSTALLER_NAME"
# Set file for list of softwares
$LIST_SOFTWARES_FILE = "listSoftwares.txt"

function download {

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
  
  #Set extension to the end of URL or at .exe
  $extension = [System.IO.Path]::GetExtension($url)
  if ([string]::IsNullOrWhiteSpace($extension)) {
    $installerLocation = "$INSTALLER_LOCATION$name$DEFAULT_EXTENSION"
  } 
  else {
    $installerLocation = "$INSTALLER_LOCATION$name$extension"
  }
  
  # Download the file to the output path
  Write-Output "Downloading $name..."
  (New-Object System.Net.WebClient).DownloadFile($url, $installerLocation)
  
  # Separate download
  Write-Output "#########################################################################################"
}

function install{

  # Get all installers
  $installersList = Get-ChildItem -Path $INSTALLER_FOLDER_LOCATION -File
  
  # Get each installer
  foreach($installer in $installersList) {
	  $installerLocation = "$INSTALLER_FOLDER_LOCATION\$installer"
	
    # Run the installer
	  $installerName = $installer.Name.Replace("installer", "").Replace(".exe", "")
    Write-Output $installerName.ToUpper() | Write-Host -ForegroundColor Green
    $installerProcess = Start-Process -FilePath $installerLocation -PassThru
  
    # Wait for the installer process to exit
    Write-Output "Waiting for the installer..."
    $installerProcess | Wait-Process
  
    # Separate install
    Write-Output "#########################################################################################"
  }

}

function main {

  # Get all softwares to install
  $listSoftwares = Get-Content $LIST_SOFTWARES_FILE | Where-Object { $_ -notmatch '^#' -and $_ -notmatch '^\s*$' }
  
  # Create a temporary folder
  Write-Output "Creating the temporary folder" | Write-Host -ForegroundColor Blue
  New-Item -Path $INSTALLER_FOLDER_LOCATION -ItemType Directory | Out-Null
  
  # Download all installers
  Write-Output "-----------------------------------------------------------------------------------------"
  Write-Output "DOWNLOAD" | Write-Host -ForegroundColor Magenta
  Write-Output "-----------------------------------------------------------------------------------------"
  foreach ($software in $listSoftwares) {
    download -software $software
  }
  
  # Execute all installers
  Write-Output "-----------------------------------------------------------------------------------------"
  Write-Output "INSTALL" | Write-Host -ForegroundColor Magenta
  Write-Output "-----------------------------------------------------------------------------------------"
  install
  
  # Delete the temporary folder
  Write-Output "-----------------------------------------------------------------------------------------"
  Write-Output "Deleting the temporary folder" | Write-Host -ForegroundColor Blue
  Get-ChildItem -Path $INSTALLER_FOLDER_LOCATION -Include *.* -File -Recurse | foreach { $_.Delete()}
  Remove-Item -Path $INSTALLER_FOLDER_LOCATION
  Write-Output "-----------------------------------------------------------------------------------------"
  
  # End the script
  Write-Output "Script completed."| Write-Host -ForegroundColor Yellow
  Write-Output "-----------------------------------------------------------------------------------------"
}

# Execute Script
main


