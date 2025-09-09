	.data
vA: .word 1, 7, 8, 6, 3
vB: .word 1, 7, 0, 2, 4
vC: .space 20
tam: .word 5

	.text
main:
	la	a0, vA		#copia o enderço da memoria para A0
	la	a1, vB
	la	a2, vC
	la	a3, tam
	lw	s0, 0(a3)	#pega o tam 5
	call	conta_qtd
	li	a7, 10		#encerra o programa
	ecall			#pega a função de cima e executa
	
conta_qtd:
	li	s1, 0		#i=0
	li	s2, 0		#j=0
	li	s3, 0		#soma 
	mv	s11, a1		#copia o endereço de a1(vB) para s11
	
for_um:
	blt	s1, s0, for_dois
	ret
	
for_dois:
	blt	s2, s0, if
	sw	s3, 0(a2)	#guarda em s3, na memória
	addi	a3, a3, 4	#passa pro próximo elemento do vC
	addi	a0, a0, 4	#passa pro próximo elemento do vA
	mv	s11, a1		#pro vB voltar pra posição zero
	j	for_um
	
if:
	lw	a4, 0(a0)	#primeira posição vA
	lw	a5, 0(s11)	#posição 0, vB
	beq	a4, a5, soma	#compara os valores nas posições do vetor
	addi	s2, s2, 1	#j++
	addi	a1, a1, 4	#pra ir pra proxima posição do vB
	j	for_dois
	
soma:
	addi	s3, s3, 1	#soma + 1
	addi	s2, s2, 1	#soma + 1
	addi	a1, a1, 4	#vai pra proxima posição de vB
	j	for_dois
	
	




	
