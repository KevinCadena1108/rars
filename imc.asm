.data
peso:   .asciz "Digite seu peso (kg): "
altura: .asciz "Digite sua altura (cm): "
resul:  .asciz "IMC = "

.text
.globl main

main:
    # Solicita peso
    li a7, 4
    la a0, peso
    ecall

    li a7, 5
    ecall
    mv t0, a0     # peso

    # Solicita altura
    li a7, 4
    la a0, altura
    ecall

    li a7, 5
    ecall
    mv t1, a0     # altura

    # Chama função IMC
    mv a0, t0     # peso
    mv a1, t1     # altura
    call imc
    mv t2, a0     # resultado do IMC

    # Imprime "IMC = "
    li a7, 4
    la a0, resul
    ecall

    # Imprime valor do IMC
    mv a0, t2
    li a7, 1
    ecall

    # Finaliza programa
    li a7, 10
    ecall

# Função imc: (peso * 10000) / (altura * altura)
imc:
    li t2, 10000       # t2 = 10000
    mul a0, a0, t2     # a0 = peso * 10000
    mul a1, a1, a1     # a1 = altura²
    div a0, a0, a1     # a0 = (peso * 10000) / altura²
    ret
