; x86 32-bit backend
ld -> mov esi, [%s]
st -> mov [%s], eax
call -> call %s
jmp -> jmp %s
jz -> jz %s
jnz -> jnz %s
halt -> hlt
add -> add eax, %s
sub -> sub eax, %s
inc -> inc eax
dec -> dec eax