cmake_minimum_required(VERSION 3.21)

set(CORELIB "${PROJECT_NAME}Core")

set(SOURCES
    "main.cpp"
)

# Add source to this project's core lib
set(CORESOURCES
    "MyTest.cpp"
)

# Create a core library
add_library(${CORELIB} "${CORESOURCES}")
set_target_properties( ${CORELIB}
    PROPERTIES
    POSITION_INDEPENDENT_CODE ON
)

# Target include headers to core lib
target_include_directories(${CORELIB} PUBLIC
  $<BUILD_INTERFACE:${PROJECT_SOURCE_DIR}/src>
  $<INSTALL_INTERFACE:include>
)

# Add exe target
add_executable(${PROJECT_NAME} ${SOURCES})

# Target include headers to exe
target_include_directories(${PROJECT_NAME} PRIVATE
    $<BUILD_INTERFACE:${PROJECT_SOURCE_DIR}/src>
)

# add testing
add_subdirectory(tests)

# Find Conan packages/deps
find_package(Eigen3 REQUIRED)
find_package(fmt REQUIRED)

# Link other libraries to the core lib
target_link_libraries(${CORELIB} PUBLIC
    Eigen3::Eigen
    fmt::fmt
)

# Link Core lib to exe
target_link_libraries(${PROJECT_NAME} PUBLIC
    ${CORELIB}
)

# Set the output directory for the executable
set_target_properties(${PROJECT_NAME} PROPERTIES
    RUNTIME_OUTPUT_DIRECTORY ${CMAKE_BINARY_DIR}/bin
)
get_target_property(RUNTIME_OUTPUT_DIR ${PROJECT_NAME} RUNTIME_OUTPUT_DIRECTORY)

add_custom_command(TARGET ${PROJECT_NAME}
    POST_BUILD
    WORKING_DIRECTORY ${PROJECT_SOURCE_DIR}
    COMMAND echo "$<TARGET_FILE:${PROJECT_NAME}>" > "${RUNTIME_OUTPUT_DIR}/../exe_path.txt"
    DEPENDS ${PROJECT_NAME}
    VERBATIM
)

# Install the core library and export it
install(TARGETS ${CORELIB}
    EXPORT WorkoutAppTargets
    ARCHIVE DESTINATION ${CMAKE_INSTALL_LIBDIR}
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)
