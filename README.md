# ProjectTemplate

How to run

```
open vscode terminal
just fetch_deps
just setup
just build
just run
```

## Pre-Requisites

Basically, use conan with msvc and then from visual studio,
use clang++ to build local files

vscode extensions:
- clangd
  - Set as default formatter
- c++ (intelisense disable)
- cmake language
- bookmarks
- cmake tools
- cmake language support
- c-mantic
- back and forward buttons
- CodeLDDB
- Tasks Shell Input
- C++ TestMate

Install:

- python
- cmake
- ninja
- visual studion 2022
- just
- pip install conan

Config files:

- .clang-format
- .clang-tidy

CMake:

- CMakeLists.txt
- CmakePresets.json

Conan:

For Windows
```
# Example conan profile for windows with clang-cl

[settings]
os=Windows
arch=x86_64
build_type=Release
compiler=msvc
compiler.version=194
compiler.cppstd=17
compiler.runtime=dynamic
compiler.runtime_type=Release

[conf]
tools.cmake.cmaketoolchain:generator=Ninja
```

Clangd:

- "--header-insertion=never"
- turn on formatting on save

VSCode:

- warp lines 80
- warpLineColumn mode
- configure terminal for cpp

```
    "C_Cpp.default.compileCommands": [
        ""
    ],
    "terminal.integrated.profiles.windows": {
        "PowerShell": {
            "source": "PowerShell",
            "icon": "terminal-powershell"
        },
        "Command Prompt": {
            "path": [
                "${env:windir}\\Sysnative\\cmd.exe",
                "${env:windir}\\System32\\cmd.exe"
            ],
            "args": [],
            "icon": "terminal-cmd"
        },
        "Git Bash": {
            "source": "Git Bash"
        },
        "CppTerminal": {
            "path": "powershell",
            "args": [
                "-noexit",
                "-command",
                "& { Push-Location; cd '${workspaceFolder}'; Invoke-BatchFile 'C:\\Program Files\\Microsoft Visual Studio\\2022\\Community\\VC\\Auxiliary\\Build\\vcvars64.bat'; Pop-Location }"
            ]
        }
    },
    "terminal.integrated.cwd": "${workspaceFolder}",
    "C_Cpp.intelliSenseEngine": "disabled",
    "clangd.path": "C:\\Program Files\\Microsoft Visual Studio\\2022\\Community\\VC\\Tools\\Llvm\\x64\\bin\\clangd.exe",
    "editor.wordWrap": "wordWrapColumn",
    "clangd.arguments": [
        "--header-insertion=never"
    ],
    "C_Cpp.formatting": "clangFormat",
    "editor.formatOnSave": true,
    "editor.inlayHints.enabled": "off"
```

.vscode settings.json

```
    "clangd.arguments": [
        "--compile-commands-dir=${workspaceFolder}/build"
    ],
    "clangd.fallbackFlags": [
        "-I${workspaceFolder}/include"
    ],

    "C_Cpp.codeAnalysis.clangTidy.enabled": true
```