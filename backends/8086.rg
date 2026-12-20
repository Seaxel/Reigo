; 8086 backend
ld -> mov ax, [%s]
st -> mov [%s], ax
call -> call %s
jmp -> jmp %s
jz -> jz %s
jnz -> jnz %s
halt -> hlt
add -> add ax, %s
sub -> sub ax, %s
inc -> inc ax
dec -> dec ax
