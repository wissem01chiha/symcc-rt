# This file is part of the SymCC runtime.
#
# The SymCC runtime is free software: you can redistribute it and/or modify it
# under the terms of the GNU Lesser General Public License as published by the
# Free Software Foundation, either version 3 of the License, or (at your option)
# any later version.
#
# The SymCC runtime is distributed in the hope that it will be useful, but
# WITHOUT ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or
# FITNESS FOR A PARTICULAR PURPOSE. See the GNU Lesser General Public License
# for more details.
#
# You should have received a copy of the GNU Lesser General Public License along
# with SymCC. If not, see <https://www.gnu.org/licenses/>.


set(SymCCRtSrc ${SHARED_RUNTIME_SOURCES} Runtime.cpp)

add_library(SymCCRtObj OBJECT ${SymCCRtSrc})

set_property(TARGET SymCCRtObj PROPERTY POSITION_INDEPENDENT_CODE 1)

add_library(SymCCRtShared SHARED $<TARGET_OBJECTS:SymCCRtObj>)
add_library(SymCCRtStatic STATIC $<TARGET_OBJECTS:SymCCRtObj>)

message(STATUS "Z3_LIBRARIES :${Z3_LIBRARIES}")


set(SymCCRtDeps ${Z3_LIBRARIES})
if(WIN32)
    list(APPEND SymCCRtDeps Ws2_32)
endif()
if(NOT Z3_TRUST_SYSTEM_VERSION)
  add_dependencies(SymCCRtObj z3)
endif()


# Object libraries cannot be linked directly
# https://gitlab.kitware.com/cmake/cmake/-/issues/18090
target_link_libraries(SymCCRtShared ${SymCCRtDeps})
target_link_libraries(SymCCRtStatic ${SymCCRtDeps})

target_include_directories(SymCCRtObj PRIVATE
  ${CMAKE_CURRENT_SOURCE_DIR}
  ${SYMCC_RT_INCLUDE_DIR}
  ${Z3_C_INCLUDE_DIRS}
  "${Z3_SOURCE_DIR}/src/api/c++"
  "${Z3_SOURCE_DIR}/src/api")

if(NOT MSVC)
  set_target_properties(SymCCRtObj PROPERTIES COMPILE_FLAGS "-Werror -Wno-error=deprecated-declarations")
endif()