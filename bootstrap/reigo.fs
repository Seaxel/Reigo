\ bootstrap/reigo.fs - minimal Reigo bootstrap compiler
\ Reads .rg file, outputs .s assembly for x86-64 Linux

create input-buf 65536 allot
variable input-len

: read-file ( addr u -- )
  r/o open-file throw dup value fid
  input-buf 65536 fid read-file throw input-len !
  fid close-file throw ;

: emit-line ( addr u -- )
  type cr ;

: process-line ( addr u -- )
  2dup s" def " compare 0= if
    \ def name, value
    4 /string
    dup >r
    s" ," find-nip if
      2dup 2drop
    then
    r> 2drop
  then
  2dup s" start:" compare 0= if
    2drop
    s" _start:" emit-line
    exit
  then
  2dup s" call sys_exit, " compare 0= if
    2drop
    s"   mov rax, 60" emit-line
    s"   mov rdi, 0" emit-line
    s"   syscall" emit-line
    exit
  then
  2dup s" halt" compare 0= if
    2drop
    s"   hlt" emit-line
    exit
  then
  2drop ;

: main ( -- )
  s" examples/hello.rg" read-file
  input-buf input-len @ evaluate
  s" _start:" emit-line
  s"   call sys_exit" emit-line
  s" sys_exit:" emit-line
  s"   mov rax, 60" emit-line
  s"   xor rdi, rdi" emit-line
  s"   syscall" emit-line ;

main
bye
