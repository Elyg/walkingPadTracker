param (
    [Parameter(Mandatory = $false, HelpMessage = "The path of the directory to create.")]
    [string]$directoryPath
)

# Check if directoryPath is empty
if ([string]::IsNullOrEmpty($directoryPath)) {
    Write-Host "No directory path provided. Exiting."
    return # Exit the script
}

# Check if the directory exists
if (-not (Test-Path -Path $directoryPath -PathType Container)) {
    # Directory does not exist, create it
    try {
        New-Item -ItemType Directory -Path $directoryPath | Out-Null
        Write-Host "Directory '$directoryPath' created successfully."
    }
    catch {
        Write-Error "Failed to create directory '$directoryPath': $($_.Exception.Message)"
    }
} else {
    # Directory exists
    Write-Host "Directory '$directoryPath' already exists."
}