# CMakeList.txt : CMake project for ProjectTemplateCmake1, include source and define
# project specific logic here.
#
cmake_minimum_required(VERSION 3.21)

# Make project name easily changeable
set(PROJECT_NAME "ProjectTemplateCmake" CACHE STRING "Name of the project")
set(CORE_LIB_NAME "${PROJECT_NAME}Core")

# Qt Configuration
set(CMAKE_AUTOMOC ON)
set(CMAKE_AUTORCC ON)
set(CMAKE_AUTOUIC ON)

# Require Qt6_DIR environment variable - no fallbacks
if(NOT DEFINED ENV{Qt6_DIR})
    message(FATAL_ERROR "Qt6_DIR environment variable must be set. Please set it in .envrc or your environment.")
endif()

# Use Qt6_DIR from environment
set(Qt6_DIR "$ENV{Qt6_DIR}" CACHE PATH "Qt6 installation directory from environment")

# Add Qt prefix path from environment
if(DEFINED ENV{QT_ROOT_PATH})
    list(APPEND CMAKE_PREFIX_PATH "$ENV{QT_ROOT_PATH}")
endif()

project(${PROJECT_NAME}
        VERSION 1.0
        DESCRIPTION "Very nice project"
        LANGUAGES CXX)


# Define the source files explicitly
add_subdirectory(src)
add_subdirectory(docs)

#-----------------------------------------------------------------------------
# Installation and Packaging
#-----------------------------------------------------------------------------
include(CMakePackageConfigHelpers) # Tools for creating config files
include(GNUInstallDirs)          # Standard directory variables

# Where CMake config files will be installed
set(CMAKECONFIG_INSTALL_DIR ${CMAKE_INSTALL_DATADIR}/cmake/${PROJECT_NAME})

# Install the library binary (.a/.so files)
install(
    TARGETS ${CORE_LIB_NAME}
    EXPORT ${PROJECT_NAME}Targets
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}    # Shared libs
    ARCHIVE DESTINATION ${CMAKE_INSTALL_LIBDIR}    # Static libs  
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}    # Executables
)

# Install public headers for API consumers
install(
    FILES
        "${CMAKE_SOURCE_DIR}/src/MyTest.h"
    DESTINATION ${CMAKE_INSTALL_INCLUDEDIR}/${PROJECT_NAME}
)

# Create targets file with linking info for find_package()
# this is used by other projects to find and link against the library
# it contains all the necessary information about the library target
install(
    EXPORT ${PROJECT_NAME}Targets
    FILE ${PROJECT_NAME}Targets.cmake
    NAMESPACE ${PROJECT_NAME}::
    DESTINATION ${CMAKECONFIG_INSTALL_DIR}
)

# Generate main config file from template
configure_package_config_file(
    "cmake/ProjectConfig.cmake.in"
    "${CMAKE_CURRENT_BINARY_DIR}/${PROJECT_NAME}Config.cmake"
    INSTALL_DESTINATION ${CMAKECONFIG_INSTALL_DIR}
)

# Generate version compatibility file 
write_basic_package_version_file(
    "${CMAKE_CURRENT_BINARY_DIR}/${PROJECT_NAME}ConfigVersion.cmake"
    VERSION ${PROJECT_VERSION}
    COMPATIBILITY AnyNewerVersion
)

# Install generated config files
install(
    FILES
        "${CMAKE_CURRENT_BINARY_DIR}/${PROJECT_NAME}Config.cmake"
        "${CMAKE_CURRENT_BINARY_DIR}/${PROJECT_NAME}ConfigVersion.cmake"
    DESTINATION ${CMAKECONFIG_INSTALL_DIR}
)