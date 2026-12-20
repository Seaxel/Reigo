if exists("b:current_syntax")
  finish
endif

syntax case match

syntax keyword reigoKeyword def end include call jmp jz jnz jc ret ld st asm label syscall in out sti cli hlt
syntax match reigoComment ";.*$"
syntax match reigoLabel "\v^[a-zA-Z_][a-zA-Z0-9_]*:"
syntax match reigoNumber "\v\b\d+\b"
syntax match reigoString "\v\"[^\"]*\""
syntax match reigoOperator "\v(<-|->|>|<|<<|>>|\+|-|\*|\/|and|or|xor|not|@|!)"
syntax match reigoRegister "\v\b(rax|rbx|rcx|rdx|rsi|rdi|rsp|rbp|eax|ebx|ecx|edx|esi|edi|esp|ebp|x0|x1|x2|x3|x4|x5|x6|x7|sp|lr|pc)\b"

highlight link reigoKeyword Keyword
highlight link reigoComment Comment
highlight link reigoLabel Label
highlight link reigoNumber Number
highlight link reigoString String
highlight link reigoOperator Operator
highlight link reigoRegister Identifier

let b:current_syntax = "reigo"