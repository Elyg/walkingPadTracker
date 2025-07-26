from conan import ConanFile
from conan.tools.cmake import CMake, cmake_layout

"""
# Example conan profile for windows/linux with clang-cl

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

[settings]
arch=x86_64
build_type=Release
compiler=clang
compiler.cppstd=gnu17
compiler.libcxx=libstdc++11
compiler.version=20
os=Linux

[conf]
tools.cmake.cmaketoolchain:generator=Ninja

"""

from conan import ConanFile
from conan.tools.cmake import CMake, cmake_layout

class ExampleRecipe(ConanFile):
    settings = "os", "compiler", "build_type", "arch"
    generators = "CMakeDeps", "CMakeToolchain"

    def layout(self):
        cmake_layout(self)

    def requirements(self):
        self.requires("eigen/3.4.0")
        self.requires("openexr/3.2.3")
        self.requires("onetbb/2021.12.0")
        self.requires("materialx/1.39.1")
        self.requires("openimageio/2.5.18.0")
        self.requires("imgui/1.91.5")
        self.requires("glfw/3.4")
        self.requires("vulkan-headers/1.3.290.0")
        self.requires("vulkan-loader/1.3.290.0")
        self.requires("gtest/1.15.0")
        self.requires("zstd/1.5.7", override=True)

    def layout(self):
        cmake_layout(self)