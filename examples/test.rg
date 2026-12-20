; test.rg - testing all Reigo keywords, operators, and symbols

; Comment (everything after semicolon is ignored)

; 1. Include files
include "bare.rg"

; 2. Data definitions
def msg, "Hello, Reigo!"
def buffer, 256
def number, 42

; 3. Label (entry point or function)
start:
  ; 4. Load (ld) and store (st) via implicit accumulator
  ld number
  st buffer

  ; 5. Call with arguments and return
  call add, number, 10 -> result
  call sub, number, 5 <- result

  ; 6. Call without return
  call serial_print, msg

  ; 7. Operators
  ld number
  and 0xFF
  or 0x0F
  xor 0xAA
  not
  ld number
  << 2
  >> 1
  ld number
  + 10
  - 5
  * 2
  / 4
  ld number
  > 10
  < 20

  ; 8. Unconditional jump (jmp)
  jmp check

  ; 9. Conditional jumps (jz, jnz, jc)
label skip
  call serial_print, "Skipped"
  jmp end

check:
  ; 10. Compare (cmp) sets flags for jz/jnz/jc
  cmp result, 52
  jz skip
  jnz end
  jc end

  ; 11. Inline assembly
  asm {
    mov dx, 0x3F8
    mov al, 0x00
    out dx, al
  }

end:
  ; 12. Return from function
  ret
