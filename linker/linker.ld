
/* Define the entry point of the Kernel */
ENTRY(_start)

SECTIONS
{
    /* 
    * The kernel code will be loaded at the 1 Megabyte (1M) physical address.
    * This is the standard for 32-bit x86 kernels to avoid the lower memory
    * area reserved for BIOS and hardware components.
    */
    . = 0x00100000;

    /* Executable code section */
    .text BLOCK(4K) : ALIGN(4K)
    {
        /* Ensures the Multiboot header is at the very beginning of the binary */
        *(.multiboot)
        /* Includes all other code sections from all compiled object files */
        *(.text)
    }

    /* Read-only data section (constants, string literals) */
    .rodata BLOCK(4K) : ALIGN(4K)
    {
        *(.rodata)
    }

    /* Initialized data section (global variables with a starting value) */
    .data BLOCK(4K) : ALIGN(4K)
    {
        *(.data)
    }

    /* Uninitialized data section (global variables initialized to zero and the Stack) */
    .bss BLOCK(4K) : ALIGN(4K)
    {
        *(COMMON)
        *(.bss)
    }

    /* 
    * End of the kernel in memory. 
    * This symbol can be used in your C/C++ code to know where free RAM begins.
    */
    _kernel_end = .;
}
