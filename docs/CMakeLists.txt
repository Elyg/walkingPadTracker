# docs/CMakeLists.txt

# Find Doxygen 
find_program(DOXYGEN_EXECUTABLE doxygen REQUIRED)

# Set input/output paths for Doxygen
set(DOXYGEN_INPUT "${CMAKE_SOURCE_DIR}/src")
set(DOXYGEN_OUTPUT "${CMAKE_BINARY_DIR}/docs")

# Configure the Doxyfile template
configure_file(Doxyfile.in Doxyfile @ONLY)

# Add a custom target for the documentation
add_custom_target(docs
    COMMAND ${DOXYGEN_EXECUTABLE} Doxyfile
    WORKING_DIRECTORY ${CMAKE_CURRENT_BINARY_DIR}
    COMMENT "Generating Doxygen documentation"
)