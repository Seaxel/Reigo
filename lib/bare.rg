; lib/bare.rg - bare-metal hardware access without asm
serial_init:
  ld 0x3F8
  ld 0
  out
  ld 0x3F9
  ld 0x80
  out
  ld 0x3F8
  ld 0x03
  out
  ld 0x3FB
  ld 0x03
  out
  ret

serial_print:
  ld 0x3F8
  ld [arg0]
  out
  ret

halt:
  cli
  hlt
  jmp halt
