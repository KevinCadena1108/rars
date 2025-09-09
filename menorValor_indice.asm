	.data
vetor:	.word -1, 3, 9, 8, 4, 0

main: 
	la a0, vetor 	# a0 endereço do vetor
	li a1, 6	# t1 tamanho do vetor
	call func
	
	
	# imprime o menor 
	 mv a0, t2
	 li a7, 1
	 ecall

	 # quebra de linha
	 li a0, 10
	 li a7, 11
	 ecall

	# imprime a posição
	mv a0, t2
	li a7, 1
	ecall
	
	# fim do programa
	li a7, 10
	ecall

	

func:
	lw t0, 0(a0)	# menor valor inicial
	li t1, 0	# indice menor valor
	li t2, 1	# i = 1
	
for:	
	beq t2, a1, fim
	
	addi t3, t3, 1
	j atualiza
	
	bgt t1, t2, condicao
	mv t1, t2
	j for

atualiza:
	addi t0, t0, 1	# i++
	j for
	
condicao:
	addi a0, a0, 4	# avança para o proximo valor do vetor
	mv t2, a0
	
	
	
	


fim:
	ret


	
	