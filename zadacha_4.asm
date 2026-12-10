format PE console
entry start

include 'win32a.inc'

section '.text' code readable executable
start:
    mov eax, 4
    imul eax, 2

    cdq
    mov ebx, 5
    idiv ebx

    push eax
    call [ExitProcess]

section '.idata' import data readable writeable
    library kernel32, 'KERNEL32.DLL'
    import kernel32, ExitProcess, 'ExitProcess'