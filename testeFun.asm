.data
varA:   .asciz "Digite o valor de A: "
varB:   .asciz "Digite o valor de B: "
varC:   .asciz "Digite o valor de C: "
varD:   .asciz "Digite o valor de D: "
resul:  .asciz "Resultado = "

.text

main:
    la a0, varA
    call print_str
    call le_int
    mv t0, a0

    la a0, varB
    call print_str
    call le_int
    mv t1, a0

    la a0, varC
    call print_str
    call le_int
    mv t2, a0

    la a0, varD
    call print_str
    call le_int
    mv t3, a0


    mv a0, t0
    mv a1, t1
    mv a2, t2
    mv a3, t3
    call equacao
    mv t4, a0   
    
    la a0, resul
    call print_str

    mv a0, t4
    call print_int

    li a7, 10
    ecall

equacao:
    add a0, a0, a1
    add a0, a0, a2
    add a0, a0, a3
    ret


le_int:
    li a7, 5
    ecall
    ret


print_str:
    li a7, 4
    ecall
    ret


print_int:
    li a7, 1
    ecall
    ret