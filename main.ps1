function installsoftware {

  # Set the variables here
  $url = 'https://files.teamspeak-services.com/releases/client/3.5.6/TeamSpeak3-Client-win64-3.5.6.exe'
  $path = "c:\Users\phils\Downloads"
  $installer_location = "c:\Users\phils\Downloads\installer.exe"
  $log_date = Get-Date -Format "MM-dd-yyyy-HHmmss"

  # Start a timer
  $start_time = Get-Date

  # Download the file to the output path
  Write-Output "Downloading package..."
  (New-Object System.Net.WebClient).DownloadFile($url, $installer_location)

  # Run the installer
  Write-Output "Running Installation..."
  $installerProcess = Start-Process -FilePath $installer_location -ArgumentList '/S' -PassThru
  
  # Wait for the installer process to exit
  Write-Output "Waiting for the installer..."
  $installerProcess | Wait-Process
  
  # Delete the installer
  Write-Output "Deleting Installer"
  Remove-Item -Path $installer_location -Force

  # End the timer and output the total time taken
  Write-Output "Script completed. Total time taken: $((Get-Date).Subtract($start_time).Seconds) second(s)"
  Write-Output "#########################################################################################"

}

installsoftware
