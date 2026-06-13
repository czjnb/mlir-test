set(LLVM_TARGET_DEFINITIONS HIPUDialect.td)
list(APPEND MLIR_TABLEGEN_ARGS 
    "-I${MLIR_INCLUDE_DIRS}"
    "-I${CMAKE_CURRENT_SOURCE_DIR}/../../../.."  # 指向 HiPU-flow-design/include
)
mlir_tablegen(HIPUDialect.h.inc -gen-dialect-decls -dialect=hipu)
mlir_tablegen(HIPUDialect.cpp.inc -gen-dialect-defs -dialect=hipu)
add_public_tablegen_target(HIPUDialectIncGen_1)