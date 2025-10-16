# PowerShell script to run unit tests
param(
    [string]$Arch = "win-x64",
    [string]$Config = "Debug",
    [switch]$Help
)

# Function to display usage
function Show-Usage {
    Write-Host "Usage: run_tests.ps1 [-Arch <ARCH>] [-Config <CONFIG>] [-Help]"
    Write-Host "  -Arch: Target architecture (default: win-x64)"
    Write-Host "  -Config: Build configuration (default: Debug)"
    Write-Host "  -Help: Show this help message"
    Write-Host ""
    Write-Host "Examples:"
    Write-Host "  .\run_tests.ps1                    # Use defaults (win-x64 Debug)"
    Write-Host "  .\run_tests.ps1 -Arch win-x64 -Config Release # Use win-x64 Release"
}

# Check if help was requested
if ($Help) {
    Show-Usage
    exit 0
}

# Build the paths
$BuildDir = ".\build\$Arch-$Config"
$TestExe = "$BuildDir\bin\MyUnitTests.exe"

# Validate build directory exists
if (-not (Test-Path $BuildDir)) {
    Write-Error "Error: Build directory '$BuildDir' does not exist."
    Write-Error "Please run 'just build $Arch $Config' first."
    exit 1
}

# Check if test executable exists
if (-not (Test-Path $TestExe)) {
    Write-Error "Error: Test executable not found at '$TestExe'."
    Write-Error "Please ensure the project has been built successfully with tests enabled."
    exit 1
}

# Run the tests
Write-Host "Running unit tests: $TestExe"
Write-Host "Build: $Arch-$Config"
Write-Host "----------------------------------------"

# Execute the test executable with any additional arguments
& $TestExe $args
