format PE console
entry start

include 'win32a.inc'

section '.text' code readable executable
start:
    mov eax, 2
    add eax, 3
    sub eax, 1

    push eax
    call [ExitProcess]

section '.idata' import data readable writeable
    library kernel32, 'KERNEL32.DLL'
    import kernel32, ExitProcess, 'ExitProcess'