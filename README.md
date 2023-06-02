# SoftwareInstaller

# Description
This project consists of a script that downloads, executes and deletes installer for software.

# Usage
- In listSoftwares.txt, write the softwares you want to install in this format : nameOfTheSofware|urlToDownloadTheSofware.

- Open a powershell window
- Run this : "Set-ExecutionPolicy RemoteSigned -Scope CurrentUser"
(It will grant you access to execute Powershell scripts)

Then, you run the powershell script.
- Run this : "./main.ps1"

# Sources
This project is inspired by this one : https://github.com/matstocks/NinjaRMMScripts/blob/main/Installsoftware.ps1
