cmake_minimum_required(VERSION 3.22)

project(
    BugOS
    VERSION 0.0.1
    LANGUAGES CXX ASM
)

set(CMAKE_CXX_STANDARD 23)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_EXPORT_COMPILE_COMMANDS ON)

add_executable(kernel.elf
    boot/boot.S
    kernel/kernel.cpp
)

target_include_directories(kernel.elf PRIVATE
    include
    kernel
)

target_compile_options(kernel.elf PRIVATE
    -Wall
    -Wextra
    -Wpedantic
    -g
    -ffreestanding       # Indica que não temos a biblioteca padrão do C/C++ (libC)
    -fno-exceptions      # Desativa exceções do C++ (precisam de suporte do SO para funcionar)
    -fno-rtti            # Desativa Run-Time Type Information (poupa espaço e dependências)
    -m32                 # Se o teu linker.ld for para 32-bit (Multiboot clássico)
)

# Opções de LINKAGEM cruciais para apontar para o teu linker.ld
target_link_options(kernel.elf PRIVATE
    -m32                 # Garante que o linker liga em modo 32-bit
    -nostdlib            # Não liga as bibliotecas padrão do Linux (evita o erro do crt1.o e main)
    -T ${CMAKE_CURRENT_SOURCE_DIR}/linker/linker.ld # Aponta exatamente para o teu ficheiro linker.ld
)
