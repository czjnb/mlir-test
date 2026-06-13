cmake_minimum_required(VERSION 3.20)
project(MLIR_TEST LANGUAGES C CXX)


set(CMAKE_CXX_STANDARD 17 CACHE STRING "")
set(CMAKE_CXX_STANDARD_REQUIRED ON)
add_compile_options(-fPIC -fno-rtti)

# LLVM/MLIR 安装路径
set(LLVM_DIR "${CMAKE_CURRENT_SOURCE_DIR}/install/lib/cmake/llvm")
set(MLIR_DIR "${CMAKE_CURRENT_SOURCE_DIR}/install/lib/cmake/mlir")

# ========== 加载 LLVM 和 MLIR ==========
find_package(LLVM REQUIRED CONFIG)
find_package(MLIR REQUIRED CONFIG)

message(STATUS "Using LLVMConfig.cmake in: ${LLVM_DIR}")
message(STATUS "Using MLIRConfig.cmake in: ${MLIR_DIR}")

# ========== 引入必要的 CMake 模块 ==========
list(APPEND CMAKE_MODULE_PATH "${MLIR_CMAKE_DIR}")
list(APPEND CMAKE_MODULE_PATH "${LLVM_CMAKE_DIR}")

include(LLVMConfig)
include(MLIRConfig)
include(TableGen)
include(AddLLVM)
include(AddMLIR)
# ========== 头文件路径 ==========
include_directories(${LLVM_INCLUDE_DIRS})
include_directories(${MLIR_INCLUDE_DIRS})

# ========== 引入你自己的 Dialect 子项目 ==========
add_subdirectory(HIPU-flow-design)