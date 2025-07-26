include(FetchContent)

# Fetch Imath
FetchContent_Declare(
    Imath
    GIT_REPOSITORY https://github.com/AcademySoftwareFoundation/Imath.git
    GIT_TAG        v3.1.12
)

# Fetch OpenEXR
FetchContent_Declare(
    OpenEXR
    GIT_REPOSITORY https://github.com/AcademySoftwareFoundation/openexr.git
    GIT_TAG        v3.3.1
)

# Make Imath available
FetchContent_MakeAvailable(Imath)

# Make OpenEXR available
set(CMAKE_CXX_FLAGS_OLD "${CMAKE_CXX_FLAGS}")
set(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} -Wno-parentheses -Wno-unused-variable -Wno-deprecated-declarations")
FetchContent_MakeAvailable(OpenEXR)
#target_compile_features(OpenEXR PRIVATE ssse3)
set(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS_OLD}")
