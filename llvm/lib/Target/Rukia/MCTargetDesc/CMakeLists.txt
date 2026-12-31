add_llvm_component_library(LLVMRukiaDesc
  RukiaMCTargetDesc.cpp

  LINK_COMPONENTS
  RukiaInfo
  Support

  ADD_TO_COMPONENT
  Rukia
  )
