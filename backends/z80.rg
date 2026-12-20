; Z80 backend
ld -> ld hl, (%s)
st -> ld (%s), hl
call -> call %s
jmp -> jp %s
jz -> jp z, %s
jnz -> jp nz, %s
halt -> halt
add -> add a, %s
sub -> sub %s
inc -> inc hl
dec -> dec hl