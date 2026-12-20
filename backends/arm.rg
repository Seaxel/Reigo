; ARM 32-bit backend
ld -> ldr r0, [%s]
st -> str r0, [%s]
call -> bl %s
jmp -> b %s
jz -> beq %s
jnz -> bne %s
halt -> wfi
add -> add r0, r0, %s
sub -> sub r0, r0, %s
inc -> add r0, r0, #1
dec -> sub r0, r0, #1