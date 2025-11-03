# set shell 
set windows-shell := ["powershell.exe", "-c"]
set shell := ["bash", "-c"]

# --- Defaults ---
# Define build targets and configurations
ARCHS := "linux-x64"
CONFIGS := "Debug Release"

# Default target architecture and build config for simple commands
default_arch := "linux-x64"
default_config := "Debug"

# --- Python Setup ---
python_version := "3.12"

python_dir := if os_family() == "windows" { ".\\.venv\\Scripts" } else { "./.venv/bin" }
python := python_dir + if os_family() == "windows" { "\\python.exe" } else { "/python" + python_version }
system_python := if os_family() == "windows" { "py.exe -" + python_version } else { "python" + python_version }

python_activate := "source " + python_dir + if os_family() == "windows" {"\\Activate.ps1" } else {"/activate" }
pip := python_dir+ if os_family() == "windows" {"\\pip.exe" } else {"/pip" }
pytest := python_dir+ if os_family() == "windows" {"\\pytest.exe" } else {"/pytest" }


# List recipes
@default:
    just --list --unsorted

# --- Python generate ---
# Print helper path to .venv
print_python_activate:
    echo {{ python_activate }}

# Generate python vnev 
generate_python_venv:
    {{ system_python }} -m venv .venv
    {{ python_activate }}
    {{ pip }} install -r requirements.txt

# --- Cleaning ---
# Clean python venv
clean_venv:
    {{ if os_family() == "windows" { "Remove-Item -Path \".\\.venv\" -Recurse -Confirm" } else { "rm -rf ./.venv" } }}

# Clean Local Build Dir
@clean:
    {{ if os() == "windows" { "rm -r ./build -Force" } else { "rm -rf ./build" } }}

# Clean Conan dependencies
@clean_conan:
    {{ if os() == "windows" { "rm -r ./conan -Force" } else { "rm -rf ./conan" } }}

# Clean everything
@clean_all: clean clean_conan

# --- Conan Package Management ---
# Helper recipe to install dependencies for a single profile and build type.
# Prefixed with `_` to indicate it's not meant to be called directly.
@_conan-install profile config:
    conan install . -of="conan/{{ profile }}/{{ config }}" --build=missing --settings="build_type={{ config }}" --profile="{{ profile }}"

# Fetch all Conan dependencies for all architectures and configurations
@fetch_conan_deps:
    #!/usr/bin/env bash
    set -euxo pipefail
    mkdir -p ./conan
    for arch in {{ ARCHS}}; do
        for config in {{CONFIGS}}; do
            just _conan-install "conan-$arch-clang" $config
        done
    done


# Setup cmake config
@setup arch=default_arch config=default_config:
    cmake --preset {{ arch }}-{{ config }}

# Build cmake config
@build arch=default_arch config=default_config target='all': (setup arch config)
    cmake --build --preset {{ arch }}-{{ config }} --target {{ target }}

# Install cmake config
@install arch=default_arch config=default_config: build
    cmake --install ./build/{{ arch }}-{{ config }} --prefix ./build/install/{{ arch }}-{{ config }}
    
# Build doxygen docs 
@docs arch=default_arch config=default_config target='docs':
    cmake --build --preset {{ arch }}-{{ config }} --target {{ target }} 

# Build all architectures and configurations
@build_all:
    #!/usr/bin/env bash
    set -euxo pipefail
    for arch in {{ ARCHS }}; do
        for config in {{ CONFIGS }}; do
            # For non-native architectures, we build a specific library target
            # instead of 'all' to avoid the build system trying to run the
            # cross-compiled test executable on the host machine.
            # You may need to change 'WorkoutAppCore' to your actual main library/app target name.
            if [[ "$arch" == "linux-x64" ]]; then
                just build $arch $config
            else
                echo "Non native build here!" 
            fi
        done
    done

# Install all architectures and configurations
@install_all:
    #!/usr/bin/env bash
    set -euxo pipefail
    for arch in {{ ARCHS }}; do
        for config in {{ CONFIGS }}; do
            just install $arch $config
        done
    done

# Open doxygen docs 
@docs_open: docs
    google-chrome $PWD/build/{{ default_arch }}-{{ default_config }}/docs/html/index.html

# Run the main program
@run arch=default_arch config=default_config: (build arch config)
    {{ if os() == "windows" { "./scripts/run_exe.ps1 " + arch + " " + config } else { "./scripts/run_exe.sh " + arch + " " + config } }}

# Run unit tests
@tests arch=default_arch config=default_config: (build arch config)
    {{ if os() == "windows" { "./scripts/run_tests.ps1 -Arch " + arch + " -Config " + config } else { "./scripts/run_tests.sh " + arch + " " + config } }}

# Build and runs the main program exe
@all arch=default_arch config=default_config: ( build arch config ) run

# Initialize empty project
@init: generate_python_venv fetch_conan_deps setup build run