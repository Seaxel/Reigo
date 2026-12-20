text
<div align="center">

<img src="reigo.svg" alt="Reigo logo" width="160">

# Reigo

**Minimalist systems programming language with ASM-like syntax.**

[![License: MPL 2.0](https://img.shields.io/badge/License-MPL%202.0-brightgreen.svg)](https://opensource.org/licenses/MPL-2.0)
[![Status](https://img.shields.io/badge/status-early%20development-orange)]()

</div>

---

## What is Reigo?

Reigo looks like assembly but works like a high-level language. It compiles directly to native code — no virtual machine, no garbage collector, no hidden allocations.

The compiler handles registers and memory layout. The programmer writes the logic. Everything else is implemented as libraries written in Reigo itself.

## Target Platforms

Reigo is designed to run where Forth runs. Bare-metal, no OS required.

| Architecture | Status |
|---|---|
| x86 / x64 | Planned |
| ARM / A64 | Planned |
| Z80 / eZ80 | Planned |
| Xtensa (ESP32) | Planned |
| AVR | Planned |
| 8080 | Planned |
| 8086 | Planned |
| 8051 / 8052 | Planned |
| 6502 | Planned |
| 6809 | Planned |
| PIC | Planned |
| SPARC | Planned |
| PDP-11 | Planned |
| m68k | Planned |
| SuperH | Planned |
| MSP430 | Planned |

## Syntax

```reigo
include "bare.rg"

def msg, "Hello, Reigo!"

start:
  call serial_print, msg
  jmp halt
```

### Key features:

· Line-by-line execution (Bash-style)
· ASM-like keywords (ld, st, call, jmp, jz, jnz, jc)
· Stack-based expressions with [ ] blocks
· User-extensible vocabulary (func)
· Inline assembly (asm { ... }) when needed
· Direct hardware access (@, !, in, out, sti, cli)
· No OS required

### Architecture

```
Reigo/
├── bootstrap/
│   └── reigo.fs          # Forth bootstrap compiler
├── backends/
│   ├── amd64.fs          # x86-64 codegen (Forth)
│   └── ...
├── src/
│   └── *.rg              # Reigo compiler source (self-hosted)
├── lib/
│   └── bare.rg           # Direct hardware access
├── examples/
│   └── hello.rg
└── docs/
```

### Build

```bash
gforth bootstrap/reigo.fs
```

### Status

**Early development. Bootstrap compiler in Forth. Core compiler being written in Reigo. Backends for x86-64 and ARM64 are first in line.**

**License:** MPL 2.0
