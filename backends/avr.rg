; AVR backend
ld -> lds r24, %s
st -> sts %s, r24
call -> rcall %s
jmp -> rjmp %s
jz -> breq %s
jnz -> brne %s
halt -> sleep
add -> add r24, %s
sub -> sub r24, %s
inc -> inc r24
dec -> dec r24