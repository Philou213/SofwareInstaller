function installsoftware {

  # Set the variables here
  $url = 'https://download.mozilla.org/?product=firefox-stub&os=win&lang=en-CA&attribution_code=c291cmNlPXd3dy5nb29nbGUuY29tJm1lZGl1bT1yZWZlcnJhbCZjYW1wYWlnbj0obm90IHNldCkmY29udGVudD0obm90IHNldCkmZXhwZXJpbWVudD0obm90IHNldCkmdmFyaWF0aW9uPShub3Qgc2V0KSZ1YT1maXJlZm94JmNsaWVudF9pZD0obm90IHNldCkmc2Vzc2lvbl9pZD0obm90IHNldCkmZGxzb3VyY2U9bW96b3Jn&attribution_sig=b2f5dc1c8fc3f2e0d7f7d42f846bd0100addc8be47dcd49b026416a468f4b487'
  $output = "c:\Users\phils\Downloads\installer.exe"
  $path = "c:\Users\phils\Downloads"
  $log_date = Get-Date -Format "MM-dd-yyyy-HHmmss"
  $installer_location = "c:\Users\phils\Downloads\installer.exe"

  # Start a timer
  $start_time = Get-Date
  Write-Output "Variables set. They are as follows:" 
  Write-Output "Download URL is $url"
  Write-Output "This will be saved to $output"
  Write-Output "The path is $path"
  Write-Output "The process was started at $start_time"
  Write-Output "The installer location is $installer_location"

  # Check if the directory exists, create if necessary
  Write-Output "Checking if $path exists..."
  if (!(Test-Path $path)) {
    Write-Output "$path does not exist. Creating the path..."
    New-Item -ItemType Directory -Path $path | Out-Null
  }
  else {
    Write-Output "$path exists...continuing"
  }

  # Download the file to the output path
  Write-Output "Downloading package from $url and saving to $output ..."
  (New-Object System.Net.WebClient).DownloadFile($url, $output)

  # Run the installer
  Write-Output "Running Installation... Command being used is: Start-Process -FilePath $installer_location -ArgumentList '/S' -Wait"
  Start-Process -FilePath $installer_location -ArgumentList '/S' -Wait

  # End the timer and output the total time taken
  Write-Output "Script completed. Total time taken: $((Get-Date).Subtract($start_time).Seconds) second(s)"
  Write-Output "#########################################################################################"

}

installsoftware
