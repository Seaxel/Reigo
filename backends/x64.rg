; x86-64 backend
ld -> lea rsi, [%s]
st -> mov [%s], rax
call -> call %s
jmp -> jmp %s
jz -> jz %s
jnz -> jnz %s
halt -> hlt
add -> add rax, %s
sub -> sub rax, %s
inc -> inc rax
dec -> dec rax