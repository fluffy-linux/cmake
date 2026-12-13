# A PATH element with a '*' names every directory it matches, in order
# (glob's GLOB_PATHS search lists), for find_program and for
# get_filename_component(PROGRAM); a later element is still searched.
set(ENV_PATH "$ENV{PATH}")
set(ENV{PATH} "${CMAKE_CURRENT_SOURCE_DIR}/Wild/*/bin:${CMAKE_CURRENT_SOURCE_DIR}/Wild/*/none:${CMAKE_CURRENT_SOURCE_DIR}/B")
foreach(name IN ITEMS testWild testWild2 testB testWildNone)
  unset(PROG)
  find_program(PROG NAMES ${name} NO_CACHE)
  message(STATUS "PROG='${PROG}'")
endforeach()
foreach(name IN ITEMS testWild testWild2 testB)
  get_filename_component(PROG ${name} PROGRAM)
  message(STATUS "PROGRAM='${PROG}'")
endforeach()
set(ENV{PATH} "${ENV_PATH}")
