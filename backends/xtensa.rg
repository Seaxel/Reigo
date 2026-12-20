; Xtensa backend (ESP32)
ld -> l32i a2, a3, 0
st -> s32i a2, a3, 0
call -> call4 %s
jmp -> j %s
jz -> beqz a2, %s
jnz -> bnez a2, %s
halt -> waiti 0
add -> add a2, a2, %s
sub -> sub a2, a2, %s