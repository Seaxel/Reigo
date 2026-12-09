Reigo

Minimalist systems programming language with ASM-like syntax.

Reigo is designed for low-level development: operating systems, embedded firmware, network daemons, and bare-metal programming. It looks like assembly but compiles to native code. No virtual machine, no garbage collector, no hidden allocations.

Philosophy:

Looks like assembly, works like a high-level language. The programmer writes logic. The compiler handles registers and memory layout.

No hidden magic. Every byte in the compiled output traces back to a line in the source.

Extensible by design. The core language provides only basic constructs. Everything else (networking, I/O, peripheral access) is implemented as libraries written in Reigo itself.

Cross-platform. The same source code compiles for x86-64, ARM64, eZ80, Xtensa (ESP32), AVR, and other architectures. Only the backend changes.

Syntax:

Comments: ; this is a comment

Data definitions:
def msg, "Hello, Reigo!"
def buffer, 1024

Functions and labels:
start:
  call sys_write, 1, msg
  call sys_exit, 0

Function calls with arguments and return values:
call add, x, y -> result
call print, msg

Control flow:
jmp loop
jz done
jnz loop

Inline assembly:
asm {
    mov rax, 60
    xor rdi, rdi
    syscall
}

Includes:
include "sys.rg"

Architecture:

Core - Parser, code generator, basic commands (ld, st, call, jmp, jz, jnz, asm, def, include). Platform-agnostic.

Backends - Code generators for specific architectures. Selected at compile time.

Libraries - Written in Reigo. Include system calls (sys.rg), networking (net.rg), peripheral access (io.rg).

Bootstrap - The first compiler is written in Forth. It reads .rg files, generates .s assembly, and invokes as and ld. Once the bootstrap compiler works, Reigo can compile itself.

Example: Hello World

include "sys.rg"

def msg, "Hello, Reigo!"

start:
  call sys_write, 1, msg
  call sys_exit, 0

Build pipeline:

1. Write code in .rg files.
2. Run the compiler (bootstrap or self-hosted).
3. Compiler generates .s assembly for the target architecture.
4. System assembler (as) creates object files.
5. System linker (ld) produces the final executable or firmware image.

Target platforms:

Linux x86-64
Linux ARM64
eZ80 / Z80
ESP32 (Xtensa)
AVR (Arduino)
Others as backends are implemented

Status:

Early development. Core compiler being written in Reigo. Bootstrap compiler in Forth.

License:

MPL 2.0
