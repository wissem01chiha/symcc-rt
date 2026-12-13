# Install/Configure LLVM 
#
#  Required Varibales:
#    LLVM_VERSION 
#  Optional Varibles 
#       LLVM_TRUST_SYSTEM_VERSION
#       LLVM_INSTALL_DIR
#
# if the  LLVM_TRUST_SYSTEM_VERSION is set to ON, the script will just use 
# find_package to locat LLVM installation on host system and thrw a build failure if not found
# otherwise it will proceed to install the exact binaries of the requested LLVM_VERSION 
# 
# note due to the heavy aspect of building LLVM from scratch , this script do not
# support fteching and builidng the LLVM toolhcina from scrath, so it dowloaded and 
# installed the raw binaries, to mad ethem avliable for build system
# this script is often paired with a FindLLVM cmake module find a copy here
# 
# Note this script is very expeoimrntal and subjetc to many updates get a copy at 
# https://github.com/wissem01chiha/symcc-rt/tree/main/cmake/LLVM.cmake
#

if(NOT DEFINED LLVM_VERSION)
  message(FATAL_ERROR
  "LLVM version must be specified with the LLVM_VERSION variable.")
endif()

if(LLVM_TRUST_SYSTEM_VERSION)
    find_package(LLVM ${LLVM_VERSION} REQUIRED CONFIG)
    add_definitions(${LLVM_DEFINITIONS})
    include_directories(SYSTEM ${LLVM_INCLUDE_DIRS})
endif()

if(NOT DEFINED LLVM_INSTALL_DIR)
  set(LLVM_INSTALL_DIR "${CMAKE_CURRENT_BINARY_DIR}/install/llvm")
endif()