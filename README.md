# Clang Conan CMake Template

A modern C++ project template with Conan package management, CMake build system, and comprehensive tooling setup.

## Quick Start

```bash
just generate_python_env  # Setup Python environment
just fetch_conan_deps     # Install Conan dependencies  
just setup                # Configure CMake
just build                # Build the project
just run                  # Run the executable
just tests                # Run unit tests
```

## Requirements

- **Compiler**: Clang
- **Build**: CMake, Ninja
- **Packages**: Conan, Python
- **Tools**: Just, direnv

## Features

- 📦 **Conan 2.0** for dependency management (Eigen3, fmt)
- 🔧 **Static library** + executable structure
- 🧪 **Unit testing** with CTest
- 📝 **Code quality** tools (.clangd, .clang-format, .clang-tidy)
- 🚀 **CMake presets** for easy configuration

