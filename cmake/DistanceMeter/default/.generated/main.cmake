# cmake files support debug production
include("${CMAKE_CURRENT_LIST_DIR}/rule.cmake")
include("${CMAKE_CURRENT_LIST_DIR}/file.cmake")

set(DistanceMeter_default_library_list )

# Handle files with suffix s, for group default-XC32
if(DistanceMeter_default_default_XC32_FILE_TYPE_assemble)
add_library(DistanceMeter_default_default_XC32_assemble OBJECT ${DistanceMeter_default_default_XC32_FILE_TYPE_assemble})
    DistanceMeter_default_default_XC32_assemble_rule(DistanceMeter_default_default_XC32_assemble)
    list(APPEND DistanceMeter_default_library_list "$<TARGET_OBJECTS:DistanceMeter_default_default_XC32_assemble>")

endif()

# Handle files with suffix S, for group default-XC32
if(DistanceMeter_default_default_XC32_FILE_TYPE_assembleWithPreprocess)
add_library(DistanceMeter_default_default_XC32_assembleWithPreprocess OBJECT ${DistanceMeter_default_default_XC32_FILE_TYPE_assembleWithPreprocess})
    DistanceMeter_default_default_XC32_assembleWithPreprocess_rule(DistanceMeter_default_default_XC32_assembleWithPreprocess)
    list(APPEND DistanceMeter_default_library_list "$<TARGET_OBJECTS:DistanceMeter_default_default_XC32_assembleWithPreprocess>")

endif()

# Handle files with suffix [cC], for group default-XC32
if(DistanceMeter_default_default_XC32_FILE_TYPE_compile)
add_library(DistanceMeter_default_default_XC32_compile OBJECT ${DistanceMeter_default_default_XC32_FILE_TYPE_compile})
    DistanceMeter_default_default_XC32_compile_rule(DistanceMeter_default_default_XC32_compile)
    list(APPEND DistanceMeter_default_library_list "$<TARGET_OBJECTS:DistanceMeter_default_default_XC32_compile>")

endif()

# Handle files with suffix cpp, for group default-XC32
if(DistanceMeter_default_default_XC32_FILE_TYPE_compile_cpp)
add_library(DistanceMeter_default_default_XC32_compile_cpp OBJECT ${DistanceMeter_default_default_XC32_FILE_TYPE_compile_cpp})
    DistanceMeter_default_default_XC32_compile_cpp_rule(DistanceMeter_default_default_XC32_compile_cpp)
    list(APPEND DistanceMeter_default_library_list "$<TARGET_OBJECTS:DistanceMeter_default_default_XC32_compile_cpp>")

endif()

# Handle files with suffix [cC], for group default-XC32
if(DistanceMeter_default_default_XC32_FILE_TYPE_dependentObject)
add_library(DistanceMeter_default_default_XC32_dependentObject OBJECT ${DistanceMeter_default_default_XC32_FILE_TYPE_dependentObject})
    DistanceMeter_default_default_XC32_dependentObject_rule(DistanceMeter_default_default_XC32_dependentObject)
    list(APPEND DistanceMeter_default_library_list "$<TARGET_OBJECTS:DistanceMeter_default_default_XC32_dependentObject>")

endif()

# Handle files with suffix elf, for group default-XC32
if(DistanceMeter_default_default_XC32_FILE_TYPE_bin2hex)
add_library(DistanceMeter_default_default_XC32_bin2hex OBJECT ${DistanceMeter_default_default_XC32_FILE_TYPE_bin2hex})
    DistanceMeter_default_default_XC32_bin2hex_rule(DistanceMeter_default_default_XC32_bin2hex)
    list(APPEND DistanceMeter_default_library_list "$<TARGET_OBJECTS:DistanceMeter_default_default_XC32_bin2hex>")

endif()


# Main target for this project
add_executable(DistanceMeter_default_image__Ctt_a_3 ${DistanceMeter_default_library_list})

if(NOT CMAKE_HOST_WIN32)
    set_target_properties(DistanceMeter_default_image__Ctt_a_3 PROPERTIES RUNTIME_OUTPUT_DIRECTORY ${DistanceMeter_default_output_dir})
endif()
set_target_properties(DistanceMeter_default_image__Ctt_a_3 PROPERTIES OUTPUT_NAME "default")
set_target_properties(DistanceMeter_default_image__Ctt_a_3 PROPERTIES SUFFIX ".elf")

target_link_libraries(DistanceMeter_default_image__Ctt_a_3 PRIVATE ${DistanceMeter_default_default_XC32_FILE_TYPE_link})


# Add the link options from the rule file.
DistanceMeter_default_link_rule(DistanceMeter_default_image__Ctt_a_3)

# Call bin2hex function from the rule file
DistanceMeter_default_bin2hex_rule(DistanceMeter_default_image__Ctt_a_3)

if(CMAKE_HOST_WIN32)
    add_custom_command(
        TARGET DistanceMeter_default_image__Ctt_a_3
        POST_BUILD
        COMMAND ${CMAKE_COMMAND} -E make_directory ${DistanceMeter_default_output_dir}
        COMMAND ${CMAKE_COMMAND} -E copy $<TARGET_FILE:DistanceMeter_default_image__Ctt_a_3> ${DistanceMeter_default_output_dir}/${DistanceMeter_default_original_image_name}
        BYPRODUCTS ${DistanceMeter_default_output_dir}/${DistanceMeter_default_original_image_name}
        COMMENT "Copying elf to out location")
    set_property(
        TARGET DistanceMeter_default_image__Ctt_a_3
        APPEND PROPERTY ADDITIONAL_CLEAN_FILES
        ${DistanceMeter_default_output_dir}/${DistanceMeter_default_original_image_name})
endif()

