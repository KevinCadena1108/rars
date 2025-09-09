.data
msgA:   .asciz "Digite o valor de A: "
msgB:   .asciz "Digite o valor de B: "
msgRes: .asciz "Resultado: "

.text
.globl main

main:
    # Imprime msgA
    la a0, msgA
    call print_str

    # Lê valor de A
    call read_int
    mv t0, a0

    # Imprime msgB
    la a0, msgB
    call print_str

    # Lê valor de B
    call read_int
    mv t1, a0

    # Soma
    add t2, t0, t1

    # Imprime msgRes
    la a0, msgRes
    call print_str

    # Imprime resultado
    mv a0, t2
    call print_int

    # Finaliza
    li a7, 10
    ecall

# Função para ler inteiro
read_int:
    li a7, 5
    ecall
    ret

# Função para imprimir string
print_str:
    li a7, 4
    ecall
    ret

# Função para imprimir inteiro
print_int:
    li a7, 1
    ecall
    ret