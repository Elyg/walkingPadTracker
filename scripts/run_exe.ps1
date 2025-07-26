$exePath = try {
    Get-Content "./build/exe_path.txt" -ErrorAction Stop
} catch {
    $null # Set $exePath to null if file doesn't exist
}

if ($exePath -and (Test-Path $exePath -PathType Leaf)) {
    & $exePath 2>&1
} elseif ($exePath) { # If $exePath is not null but the file does not exist.
    Write-Error "Invalid path: $exePath"
} else {
    Write-Warning "exe_path.txt not found."
}