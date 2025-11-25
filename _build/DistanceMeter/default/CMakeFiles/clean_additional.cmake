# Additional clean files
cmake_minimum_required(VERSION 3.16)

if("${CONFIG}" STREQUAL "" OR "${CONFIG}" STREQUAL "")
  file(REMOVE_RECURSE
  "D:\\work\\microchip\\wbz451\\DistanceMeter\\out\\DistanceMeter"
  )
endif()
