# CMakeList.txt : CMake project for ProjectTemplateCmake1, include source and define
# project specific logic here.
#
cmake_minimum_required(VERSION 3.21)

set(PROJECT_NAME "ProjectTemplateCmake")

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

# 1. Install the libs and executables
install(
    TARGETS WorkoutAppBindings
    EXPORT WorkoutAppTargets
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    ARCHIVE DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)

# 2. Install any public headers.
install(
    FILES
        "${CMAKE_SOURCE_DIR}/bindings/WorkoutAppBindings.h"
        "${CMAKE_SOURCE_DIR}/src/core/Utils.h"
    DESTINATION ${CMAKE_INSTALL_INCLUDEDIR}/${PROJECT_NAME}
)

# 3. Generate and install the targets file that we defined at the 1) install() command above.
install(
    EXPORT WorkoutAppTargets
    FILE WorkoutAppTargets.cmake
    NAMESPACE WorkoutApp::
    DESTINATION ${CMAKECONFIG_INSTALL_DIR}
)

# 4. Generate and install the package configuration and version files - main entry point for find_package()
configure_package_config_file(
    "cmake/WorkoutAppConfig.cmake.in"
    "${CMAKE_CURRENT_BINARY_DIR}/WorkoutAppConfig.cmake"
    INSTALL_DESTINATION ${CMAKECONFIG_INSTALL_DIR}
)
# 5. Allows to version control via the find_package() command for the consumer
write_basic_package_version_file(
    "${CMAKE_CURRENT_BINARY_DIR}/WorkoutAppConfigVersion.cmake"
    VERSION ${PROJECT_VERSION}
    COMPATIBILITY AnyNewerVersion
)

# 6. Writes the two files from the 4. and 5. steps to the install location 
install(
    FILES
        "${CMAKE_CURRENT_BINARY_DIR}/WorkoutAppConfig.cmake"
        "${CMAKE_CURRENT_BINARY_DIR}/WorkoutAppConfigVersion.cmake"
    DESTINATION ${CMAKECONFIG_INSTALL_DIR}
)