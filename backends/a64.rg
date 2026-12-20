; ARM64 backend
ld -> ldr x0, [%s]
st -> str x0, [%s]
call -> bl %s
jmp -> b %s
jz -> b.eq %s
jnz -> b.ne %s
halt -> wfi
add -> add x0, x0, %s
sub -> sub x0, x0, %s
inc -> add x0, x0, #1
dec -> sub x0, x0, #1