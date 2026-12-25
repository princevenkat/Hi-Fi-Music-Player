cmake_minimum_required(VERSION 3.22.1)

project(hifi_audio_engine LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

# Portable C++17 audio core (platform-independent headers & future DSP/ring buffer)
add_library(hifi_audio_core INTERFACE)
target_include_directories(hifi_audio_core INTERFACE
    ${CMAKE_CURRENT_SOURCE_DIR}/core
)
target_compile_features(hifi_audio_core INTERFACE cxx_std_17)

# Oboe via Android Gradle Prefab
find_package(oboe REQUIRED CONFIG)
find_library(log-lib log)
find_library(android-lib android)

# Android-specific Oboe & JNI audio engine shared library
add_library(hifi_audio_engine SHARED
    android/oboe_output_scaffold.cpp
    android/jni_bridge.cpp
)

target_include_directories(hifi_audio_engine PRIVATE
    ${CMAKE_CURRENT_SOURCE_DIR}
)

target_link_libraries(hifi_audio_engine
    PRIVATE
        hifi_audio_core
        oboe::oboe
        ${log-lib}
        ${android-lib}
)
