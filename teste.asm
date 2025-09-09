	.data

msgA:   .asciz "Digite o valor de A: "
msgB:   .asciz "Digite o valor de B: "
msgC:   .asciz "Digite o valor de C: "
msgD:   .asciz "Digite o valor de D: "
msgRes: .asciz "Resultado = "

	.text

# lendo A
li a7, 4
la a0, msgA
ecall

li a7, 5
ecall 

mv t0, a0


# lendo B
li a7, 4
la a0, msgB
ecall

li a7, 5
ecall 

mv t1, a0


# lendo C
li a7, 4
la a0, msgC
ecall

li a7, 5
ecall 

mv t2, a0


# lendo D
li a7, 4
la a0, msgD
ecall

li a7, 5
ecall 

mv t3, a0


# ---- Calcular ((A-C)*D)/(C-B) ----
sub s1, t0, t2     # s1 = A - C
mul s2, s1, t3     # s2 = (A - C)*D
sub s3, t2, t1     # s3 = C - B
div s4, s2, s3     # s4 = resultado


# ---- Imprimir resultado ----
li a7, 4
la a0, msgRes
ecall

# --- Printar um número inteiro ----
li a7, 1
mv a0, s4
ecall
