# Loaded via the CMAKE_TOOLCHAIN_FILE env var on CI (see build.sh) so it also reaches the nested
# camera-extension build. Streamlabs Desktop re-signs the installer and extension when packaging.
set(CMAKE_XCODE_ATTRIBUTE_CODE_SIGNING_ALLOWED NO)

if(NOT DEFINED ENV{APPLE_TEAM_ID} OR "$ENV{APPLE_TEAM_ID}" STREQUAL "")
  message(FATAL_ERROR "APPLE_TEAM_ID must be set for unsigned CI builds")
endif()
set(CMAKE_XCODE_ATTRIBUTE_TeamIdentifierPrefix "$ENV{APPLE_TEAM_ID}.")
