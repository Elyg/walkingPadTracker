# CMakeList.txt : CMake project for ProjectTemplateCmake1, include source and define
# project specific logic here.
#
cmake_minimum_required(VERSION 3.28)

set(PROJECT_NAME "ProjectTemplateCmake")

project(${PROJECT_NAME}
        VERSION 1.0
        DESCRIPTION "Very nice project"
        LANGUAGES CXX)

list(APPEND CMAKE_PREFIX_PATH "${CMAKE_SOURCE_DIR}/conan/build/${CMAKE_BUILD_TYPE}/generators")

# Define the source files explicitly
add_subdirectory(src)