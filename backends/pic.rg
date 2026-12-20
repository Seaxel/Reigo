; PIC backend
ld -> movf %s, w
st -> movwf %s
call -> call %s
jmp -> goto %s
jz -> btfsc STATUS, Z
jnz -> btfss STATUS, Z
halt -> sleep
add -> addwf %s, w
sub -> subwf %s, w