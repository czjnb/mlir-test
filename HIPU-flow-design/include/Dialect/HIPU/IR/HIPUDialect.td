//    Copyright 2025 CAG

//    Licensed under the Apache License, Version 2.0 (the "License");
//    you may not use this file except in compliance with the License.
//    You may obtain a copy of the License at

//        http://www.apache.org/licenses/LICENSE-2.0

//    Unless required by applicable law or agreed to in writing, software
//    distributed under the License is distributed on an "AS IS" BASIS,
//    WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
//    See the License for the specific language governing permissions and
//    limitations under the License.

#ifndef DIALECT_HIPU
#define DIALECT_HIPU
include "mlir/IR/DialectBase.td"
include "mlir/Dialect/Tensor/IR/Tensor.td"

def HIPU_Dialect : Dialect{
    let name = "hipu";
    let summary = "hipu fusion operators";
    let description = "define hipu fusion operators";
    let dependentDialects = ["::mlir::Tensor::TensorDialect"];
    let discardableAttrs = (ins);
    let cppNamespace = "::mlir::hipu";
    
    //  额外的声明,把下面内容原封不动的插入生成的代码中
    let extraClassDeclaration = [
        {
            static void sayHello();
        }
    ]

    let hasConstantMaterializer = 0;     // 规范化的声明
    let hasNonDefaultDestructor = 1;     // 是否生成默认的析构函数
    let hasOperationAttrVerify = 0;      // 操作数的属性检验
    
    let hasRegionArgAttrVerify = 0;      // RegionArg的属性检验

    let hasRegionResultAttrVerify = 0;  // RegionResult的属性检验 
    let hasOperationInterfaceFallback = 0;
    let useDefaultAttributePrinterParser = 0;  // 使用MLIR默认的属性解析输出.
    let useDefaultTypePrinterParser = 0;       //  使用MLIR默认的类型解析输出
    let hasCanonicalizer = 0;          // 是否有规范化patten
    let isExtensible = 0;              // 是否是可扩展的方言
    let usePropertiesForAttributes = 1;
}
#endif  // DIALECT_HIPU