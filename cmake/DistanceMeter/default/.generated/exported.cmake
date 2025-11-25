set(DEPENDENT_MP_BIN2HEXDistanceMeter_default__Ctt_a_3 "c:/Program Files/Microchip/xc32/v4.60/bin/xc32-bin2hex.exe")
set(DEPENDENT_DEPENDENT_TARGET_ELFDistanceMeter_default__Ctt_a_3 ${CMAKE_CURRENT_LIST_DIR}/../../../../out/DistanceMeter/default.elf)
set(DEPENDENT_TARGET_DIRDistanceMeter_default__Ctt_a_3 ${CMAKE_CURRENT_LIST_DIR}/../../../../out/DistanceMeter)
set(DEPENDENT_BYPRODUCTSDistanceMeter_default__Ctt_a_3 ${DEPENDENT_TARGET_DIRDistanceMeter_default__Ctt_a_3}/${sourceFileNameDistanceMeter_default__Ctt_a_3}.c)
add_custom_command(
    OUTPUT ${DEPENDENT_TARGET_DIRDistanceMeter_default__Ctt_a_3}/${sourceFileNameDistanceMeter_default__Ctt_a_3}.c
    COMMAND ${DEPENDENT_MP_BIN2HEXDistanceMeter_default__Ctt_a_3} --image ${DEPENDENT_DEPENDENT_TARGET_ELFDistanceMeter_default__Ctt_a_3} --image-generated-c ${sourceFileNameDistanceMeter_default__Ctt_a_3}.c --image-generated-h ${sourceFileNameDistanceMeter_default__Ctt_a_3}.h --image-copy-mode ${modeDistanceMeter_default__Ctt_a_3} --image-offset ${addressDistanceMeter_default__Ctt_a_3} 
    WORKING_DIRECTORY ${DEPENDENT_TARGET_DIRDistanceMeter_default__Ctt_a_3}
    DEPENDS ${DEPENDENT_DEPENDENT_TARGET_ELFDistanceMeter_default__Ctt_a_3})
add_custom_target(
    dependent_produced_source_artifactDistanceMeter_default__Ctt_a_3 
    DEPENDS ${DEPENDENT_TARGET_DIRDistanceMeter_default__Ctt_a_3}/${sourceFileNameDistanceMeter_default__Ctt_a_3}.c
    )
