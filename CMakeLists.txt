cmake_minimum_required(VERSION 3.18)
project(vec_add_demo C ASM_NASM)

# NASM flags: 64-bit ELF object
set(CMAKE_ASM_NASM_OBJECT_FORMAT elf64)
set(CMAKE_ASM_NASM_FLAGS "-f elf64")

add_executable(vec_add_demo
    main.c
    vec_add.asm
)

target_compile_options(vec_add_demo PRIVATE
    $<$<COMPILE_LANGUAGE:C>:-Wall -O0 -g>
)