from conan import ConanFile
from conan.tools.cmake import cmake_layout

"""
# Example conan profile for windows/linux with clang-cl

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


class ExampleRecipe(ConanFile):
    settings = "os", "compiler", "build_type", "arch"
    generators = "CMakeDeps", "CMakeToolchain"

    def requirements(self):
        self.requires("fmt/12.0.0")
        self.requires("eigen/3.4.0")
        self.requires("gtest/1.15.0")
        self.requires("spdlog/1.16.0")
        self.requires("qt/6.8.3", options={"shared": True})

    def build_requirements(self):
        self.tool_requires("doxygen/1.14.0")

    def layout(self):
        cmake_layout(self)