cmake_minimum_required(VERSION 3.13)
project(runner LANGUAGES CXX)

# Define the application target. To change its name, change BINARY_NAME in the
# top-level CMakeLists.txt, not the value here, or `flutter run` will no longer
# work.
#
# Any new source files that you add to the application should be added here.
add_executable(${BINARY_NAME}
  "main.cc"
  "my_application.cc"
  "renderer_fallback.cc"
  "font_family_guard.cc"
  "${FLUTTER_MANAGED_DIR}/generated_plugin_registrant.cc"
)

# Apply the standard set of build settings. This can be removed for applications
# that need different build settings.
apply_standard_settings(${BINARY_NAME})

# Add preprocessor definitions for the application ID and per-edition product
# name (docs/releases.md §2.6; both set in the top-level CMakeLists.txt).
add_definitions(-DAPPLICATION_ID="${APPLICATION_ID}")
add_definitions(-DHALO_PRODUCT_NAME="${HALO_PRODUCT_NAME}")

# Add dependency libraries. Add any application-specific dependencies here.
target_link_libraries(${BINARY_NAME} PRIVATE flutter)
target_link_libraries(${BINARY_NAME} PRIVATE PkgConfig::GTK)
# EGL, through the same libepoxy the engine uses (renderer_fallback.cc).
pkg_check_modules(EPOXY REQUIRED IMPORTED_TARGET epoxy)
target_link_libraries(${BINARY_NAME} PRIVATE PkgConfig::EPOXY)
# First in the link, so that every library takes the C++ unwinder from libgcc_s.
# The engine library exports part of its own, and an exception a plugin throws
# and catches itself aborts the app when the two are mixed (docs/quirks.md).
target_link_options(${BINARY_NAME} PRIVATE "LINKER:--push-state,--no-as-needed" "-lgcc_s" "LINKER:--pop-state")
# The fontconfig the engine loads its fonts with (font_family_guard.cc).
pkg_check_modules(FONTCONFIG REQUIRED IMPORTED_TARGET fontconfig)
target_link_libraries(${BINARY_NAME} PRIVATE PkgConfig::FONTCONFIG ${CMAKE_DL_LIBS})

target_include_directories(${BINARY_NAME} PRIVATE "${CMAKE_SOURCE_DIR}")
