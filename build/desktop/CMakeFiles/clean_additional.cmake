# Additional clean files
cmake_minimum_required(VERSION 3.16)

if("${CONFIG}" STREQUAL "" OR "${CONFIG}" STREQUAL "")
  file(REMOVE_RECURSE
  "CMakeFiles/oos-desktop_autogen.dir/AutogenUsed.txt"
  "CMakeFiles/oos-desktop_autogen.dir/ParseCache.txt"
  "oos-desktop_autogen"
  )
endif()
