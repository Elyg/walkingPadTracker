# set shell 
set windows-shell := ["powershell.exe", "-c"]
set shell := ["bash", "-c"]

python_version := "3.12"

python_dir := if os_family() == "windows" { ".\\.venv\\Scripts" } else { "./.venv/bin" }
python := python_dir + if os_family() == "windows" { "\\python.exe" } else { "/python3.12" }
system_python := if os_family() == "windows" { "py.exe -3.9" } else { "python3.12" }

python_activate := "source " + python_dir + if os_family() == "windows" {"\\Activate.ps1" } else {"/activate" }
pip := python_dir+ if os_family() == "windows" {"\\pip.exe" } else {"/pip" }
pytest := python_dir+ if os_family() == "windows" {"\\pytest.exe" } else {"/pytest" }

# List recipes
@default:
    just --list --unsorted

# Print helper path to .venv
print_python_activate:
    echo {{ python_activate }}

# Generate python vnev 
generate_python_venv:
    {{ system_python }} -m venv .venv
    {{ python_activate }}
    {{ pip }} install -r requirements.txt

# Clean python venv
clean_venv:
    {{ if os_family() == "windows" { "Remove-Item -Path \".\\.venv\" -Recurse -Confirm" } else { "rm -rf ./.venv" } }}

# Clean Local Build Dir
@clean:
    {{ if os() == "windows" { "rm -r ./build -Force" } else { "rm -rf ./build" } }}

# Clean Conan dependencies
@clean_conan:
    {{ if os() == "windows" { "rm -r ./conan -Force" } else { "rm -rf ./conan" } }}

# Download conan dependencies. Release, Debug, RelWithDebInfo
@fetch_conan_deps config="RelWithDebInfo":
    {{ if os() == "windows" { "./scripts/create_dir.ps1 ./conan" } else { "mkdir -p ./conan" } }}
    conan install . -of=conan --build=missing --settings=build_type={{ config }}

# Setup cmake config
@setup config="RelWithDebInfo":
    {{ if os() == "windows" { "./scripts/create_dir.ps1 ./build" } else { "mkdir -p ./build" } }}
    cmake --preset ninja-{{ config }} -G "Ninja" 

# Build cmake config
@build config="RelWithDebInfo" target='all':
    cmake --build --preset {{ config }} --target {{ target }} 

# Run the main program
@run:
    {{ if os() == "windows" { "./scripts/run_exe.ps1" } else { "./scripts/run_exe.sh" } }}

# Run unit tests
@tests:
    {{ if os() == "windows" { "./build/bin/MyUnitTests.exe" } else { "./build/bin/MyUnitTests" } }}

# Build and runs the main program exe
@all config="RelWithDebInfo": ( build config ) run

