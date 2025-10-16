# CMakeList.txt : CMake project for ProjectTemplateCmake1, include source and define
# project specific logic here.
#
cmake_minimum_required(VERSION 3.21)

# Make project name easily changeable
set(PROJECT_NAME "ProjectTemplateCmake" CACHE STRING "Name of the project")
set(CORE_LIB_NAME "${PROJECT_NAME}Core")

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
include(CMakePackageConfigHelpers)
include(GNUInstallDirs)

# Define a variable for the CMake package installation directory
set(CMAKECONFIG_INSTALL_DIR ${CMAKE_INSTALL_DATADIR}/cmake/${PROJECT_NAME})

# 1. Install the core library (this is the actual target that exists)
install(
    TARGETS ${CORE_LIB_NAME}
    EXPORT ${PROJECT_NAME}Targets
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    ARCHIVE DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)

# 2. Install public headers from the core library
install(
    FILES
        "${CMAKE_SOURCE_DIR}/src/MyTest.h"
    DESTINATION ${CMAKE_INSTALL_INCLUDEDIR}/${PROJECT_NAME}
)

# 3. Generate and install the targets file
install(
    EXPORT ${PROJECT_NAME}Targets
    FILE ${PROJECT_NAME}Targets.cmake
    NAMESPACE ${PROJECT_NAME}::
    DESTINATION ${CMAKECONFIG_INSTALL_DIR}
)

# 4. Generate and install the package configuration and version files
configure_package_config_file(
    "cmake/ProjectConfig.cmake.in"
    "${CMAKE_CURRENT_BINARY_DIR}/${PROJECT_NAME}Config.cmake"
    INSTALL_DESTINATION ${CMAKECONFIG_INSTALL_DIR}
)

# 5. Allows version control via find_package()
write_basic_package_version_file(
    "${CMAKE_CURRENT_BINARY_DIR}/${PROJECT_NAME}ConfigVersion.cmake"
    VERSION ${PROJECT_VERSION}
    COMPATIBILITY AnyNewerVersion
)

# 6. Install the config files
install(
    FILES
        "${CMAKE_CURRENT_BINARY_DIR}/${PROJECT_NAME}Config.cmake"
        "${CMAKE_CURRENT_BINARY_DIR}/${PROJECT_NAME}ConfigVersion.cmake"
    DESTINATION ${CMAKECONFIG_INSTALL_DIR}
)