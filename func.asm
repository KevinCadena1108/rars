.data
varA:   .asciz "Digite o valor de A: "
varB:   .asciz "Digite o valor de B: "
resul:  .asciz "Resultado: "

.text
.globl main

main:
    # Imprime mensagem para A
    li a7, 4
    la a0, varA
    ecall

    # Lê valor de A
    li a7, 5
    ecall
    mv t0, a0

    # Imprime mensagem para B
    li a7, 4
    la a0, varB
    ecall

    # Lê valor de B
    li a7, 5
    ecall
    mv t1, a0

    # Chama função equacao
    mv a0, t0      # Passa A como argumento
    mv a1, t1      # Passa B como argumento
    call equacao   # Chama função
    mv t2, a0      # Guarda resultado da soma

    # Imprime "Resultado: "
    li a7, 4
    la a0, resul
    ecall

    # Imprime o valor da soma
    mv a0, t2
    li a7, 1
    ecall

    # Finaliza programa
    li a7, 10
    ecall

# Função equacao: soma a0 + a1 e retorna em a0
equacao:
    add a0, a0, a1
    ret
