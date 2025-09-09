# implemente uma função que recebe de a0 o endereço inicial de um vetor de inteiros e 
# em a1 o tamanho do vetor. A função deve contabilizar a qtd de numeros positivos 
# e numeros negativos presentes no vetor e retornar estes valores em a0 e a1 respectivamente. 
	
	.data
vetor:	.word 7, -3, 5, 0, 8, -9

	.text
main:
	la a0, vetor 	# a0 endereço do vetor
	li a1, 6	# a1 tamanho do vetor
	call func_conta
	
	 # imprime qtd positivos (a0)
	 mv t0, a0
	 mv a0, t0
	 li a7, 1
	 ecall

	 # quebra de linha
	 li a0, 10
	 li a7, 11
	 ecall

	# imprime qtd negativos (a1)
	mv t0, a1
	mv a0, t0
	li a7, 1
	ecall
	
	# fim do programa
	li a7, 10
	ecall
	
	
func_conta:	
	li t0, 0	# indice
	li t1, 0	# positivo
	li t2, 0	# negativo
	
for: 
	beq t0, a1, fim	# indice = tamanho -> fim
	lw t3, 0(a0)	# carrega o valor que está na posição do vetor em a0
	
	bge t3, zero, posi

nega:
	addi t2, t2, 1
	j atualiza
	
posi:
	addi t1, t1, 1
	
atualiza:
	addi t0, t0, 1	# i++
	addi a0, a0, 4	# avança para o proximo valor do vetor
	j for
	
fim:
	mv a0, t1	# qtd de positivo
	mv a1, t2	# qtd de negativos
	ret
	
       
              
                            
	
	
	
	
	
