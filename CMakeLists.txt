cmake_minimum_required(VERSION 3.20)
project(AutomaticESP32Compilation LANGUAGES C)

set(CMAKE_SYSTEM_NAME Generic)
set(CMAKE_SYSTEM_PROCESSOR xtensa)
set(CMAKE_TRY_COMPILE_TARGET_TYPE STATIC_LIBRARY)

set(CMAKE_C_COMPILER xtensa-esp32-elf-gcc CACHE STRING "C compiler")
set(CMAKE_OBJCOPY xtensa-esp32-elf-objcopy CACHE STRING "Objcopy tool")

set(CMAKE_C_FLAGS "${CMAKE_C_FLAGS} -g -O2 -Werror -Wall")
set(CMAKE_EXE_LINKER_FLAGS "${CMAKE_EXE_LINKER_FLAGS} -T${CMAKE_SOURCE_DIR}/linker/linker.ld")

set(OUTPUT_DIR "${CMAKE_SOURCE_DIR}/output")

file(MAKE_DIRECTORY ${OUTPUT_DIR})

file(GLOB_RECURSE PROJECT_SOURCES CONFIGURE_DEPENDS
  ${CMAKE_SOURCE_DIR}/src/*.c
  ${CMAKE_SOURCE_DIR}/startup/*.c
)

add_executable(firmware ${PROJECT_SOURCES})
set_target_properties(firmware PROPERTIES
  OUTPUT_NAME "firmware"
  SUFFIX ".elf"
  RUNTIME_OUTPUT_DIRECTORY "${OUTPUT_DIR}"
  ARCHIVE_OUTPUT_DIRECTORY "${OUTPUT_DIR}"
  LIBRARY_OUTPUT_DIRECTORY "${OUTPUT_DIR}"
)

add_custom_command(TARGET firmware POST_BUILD
  COMMAND ${CMAKE_COMMAND} -E make_directory ${OUTPUT_DIR}
  COMMAND ${CMAKE_OBJCOPY} -O binary $<TARGET_FILE:firmware> ${OUTPUT_DIR}/firmware.bin
  COMMENT "Creating firmware binary"
)
