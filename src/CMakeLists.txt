cmake_minimum_required(VERSION 3.28)

set(CORELIB "${PROJECT_NAME}Core")

set(SOURCES
    "main.cpp"
)

# Add source to this project's core lib
set(CORESOURCES
    "MyTest.cpp"
    "extern/imgui/backends/imgui_impl_glfw.cpp"
    "extern/imgui/backends/imgui_impl_vulkan.cpp"
)

# Create a core library
add_library(${CORELIB} "${CORESOURCES}")

# Target include headers to core lib
target_include_directories(${CORELIB} PUBLIC
    "${PROJECT_SOURCE_DIR}/src"
    "${PROJECT_SOURCE_DIR}/src/extern/imgui/backends"
)

# Add exe target
add_executable(${PROJECT_NAME} ${SOURCES})

# Target include headers to exe
target_include_directories(${PROJECT_NAME} PUBLIC "${PROJECT_SOURCE_DIR}/src")

# add testing
add_subdirectory(tests)

# Find Conan packages/deps
find_package(Eigen3 REQUIRED)
find_package(OpenEXR REQUIRED)
find_package(imgui REQUIRED)
find_package(glfw3 3.4 REQUIRED)
find_package(VulkanLoader REQUIRED)
find_package(VulkanHeaders REQUIRED)
find_package(Vulkan REQUIRED)

# Link other libraries to the core lib
target_link_libraries(${CORELIB} PUBLIC
    Eigen3::Eigen
    OpenEXR::OpenEXR
    imgui::imgui
    glfw3
    glfw
    Vulkan::Loader
    vulkan-headers::vulkan-headers
    Vulkan::Vulkan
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