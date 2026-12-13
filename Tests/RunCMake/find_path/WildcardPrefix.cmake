# The platform's prefixes include Fluffy's packages' (/sw/*); and a prefix
# with a '*' is every directory it matches, in order: for find_path (its
# <prefix>/include) and find_package (its <prefix>/lib/cmake/<name>).
if(NOT "/sw/*" IN_LIST CMAKE_SYSTEM_PREFIX_PATH)
  message(FATAL_ERROR "CMAKE_SYSTEM_PREFIX_PATH has no /sw/*: ${CMAKE_SYSTEM_PREFIX_PATH}")
endif()
set(CMAKE_SYSTEM_PREFIX_PATH "${CMAKE_CURRENT_SOURCE_DIR}/Wild/*")
foreach(name IN ITEMS wild.h wild2.h wild3.h)
  unset(HDR)
  find_path(HDR ${name} NO_CACHE)
  message(STATUS "HDR='${HDR}'")
endforeach()
find_package(WildPkg CONFIG)
message(STATUS "WildPkg_DIR='${WildPkg_DIR}'")
