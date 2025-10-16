cmake_minimum_required(VERSION 3.21)

set(TEST_PROJECT "MyUnitTests")

find_package(GTest REQUIRED)

add_executable(${TEST_PROJECT}
    "MainTests.cpp" # Your test file
)

target_link_libraries(${TEST_PROJECT} PRIVATE
    ${CORELIB}
    GTest::gtest_main
)

# Enforce dependency
add_dependencies(${TEST_PROJECT} ${CORELIB})

target_include_directories(${TEST_PROJECT} PRIVATE ${GTEST_INCLUDE_DIRS})

set_target_properties(${TEST_PROJECT} PROPERTIES
    RUNTIME_OUTPUT_DIRECTORY ${CMAKE_BINARY_DIR}/bin
)

get_target_property(TESTS_RUNTIME_OUTPUT_DIR ${TEST_PROJECT} RUNTIME_OUTPUT_DIRECTORY)

add_custom_command(TARGET ${TEST_PROJECT}
    POST_BUILD
    WORKING_DIRECTORY "${PROJECT_SOURCE_DIR}/src/tests"
    COMMAND echo "$<TARGET_FILE:${TEST_PROJECT}>" > "${TESTS_RUNTIME_OUTPUT_DIR}/../tests_exe_path.txt"
    DEPENDS ${TEST_PROJECT}
    VERBATIM
)

include(GoogleTest)
gtest_discover_tests(${TEST_PROJECT})