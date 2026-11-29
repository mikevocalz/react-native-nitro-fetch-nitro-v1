cmake_minimum_required(VERSION 3.22.1)
project(NitroTextDecoder LANGUAGES C CXX)

set(PACKAGE_NAME NitroTextDecoder)

# Define C++ library and add all sources
add_library(${PACKAGE_NAME} SHARED
        src/main/cpp/cpp-adapter.cpp
        ../cpp/HybridTextEncoding.cpp
        ../cpp/HybridTextDecoder.cpp
        ../cpp/TextDecoderUtils.cpp
        ../cpp/simdutf.cpp
)
target_compile_features(${PACKAGE_NAME} PUBLIC cxx_std_20)

# Drop simdutf's base64 support — the decoder only uses UTF transcoding
# (~20-30 KB saved on stripped binary).
target_compile_definitions(${PACKAGE_NAME} PRIVATE
        SIMDUTF_FEATURE_BASE64=0
)

# simdutf is tuned for -O3; ThinLTO lets the JSI binding inline into
# the simdutf entry points. NDK Release defaults to -O2, which leaves
# perf on the table.
target_compile_options(${PACKAGE_NAME} PRIVATE -O3 -flto=thin)
target_link_options(${PACKAGE_NAME} PRIVATE -flto=thin)

# Nitrogen V1 specs: generated sources, include dirs, fbjni / NitroModules /
# ReactAndroid links and Folly definitions, all scoped to this target.
include(${CMAKE_CURRENT_SOURCE_DIR}/../nitrogen/generated/android/NitroTextDecoder+autolinking.cmake)

# Set up local includes
target_include_directories(${PACKAGE_NAME} PRIVATE "src/main/cpp" "../cpp")

find_library(LOG_LIB log)

# Link all libraries together
target_link_libraries(
        ${PACKAGE_NAME}
        ${LOG_LIB}
        android                                   # <-- Android core
)
