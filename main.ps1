# Set location for installers
$CURRENT_USER_DOWNLOAD_FOLDER = [Environment]::GetFolderPath([Environment+SpecialFolder]::UserProfile) + "\Downloads"
$DEFAULT_EXTENSION = ".exe"
$INSTALLER_LOCATION = "$CURRENT_USER_DOWNLOAD_FOLDER\installer"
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
  
  #Set extension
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

  $files = Get-ChildItem -Path $CURRENT_USER_DOWNLOAD_FOLDER -File
  
  foreach($file in $files) {
	$fileLocation = "$CURRENT_USER_DOWNLOAD_FOLDER\$file"
    # Run the installer
    Write-Output "Running $CURRENT_USER_DOWNLOAD_FOLDER$file..."
    $installerProcess = Start-Process -FilePath $fileLocation -PassThru
  
    # Wait for the installer process to exit
    Write-Output "Waiting for the installer..."
    $installerProcess | Wait-Process
  
    # Delete the installer
    Write-Output "Deleting Installer"
    Remove-Item -Path $fileLocation -Force
  
    # Separate download
    Write-Output "#########################################################################################"
  }

}

function main {

  # Get all softwares to install
  $listSoftwares = Get-Content $LIST_SOFTWARES_FILE | Where-Object { $_ -notmatch '^#' -and $_ -notmatch '^\s*$' }
  foreach ($software in $listSoftwares) {
    download -software $software
  }
  install
  
  # End the script
  Write-Output "Script completed."| Write-Host -ForegroundColor Yellow
  Write-Output "#########################################################################################"
}

# Execute Script
main


