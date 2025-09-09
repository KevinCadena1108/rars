	.data
vetorA: .word 3, 5, 6, 11, 4
vetorB: .word 5, 9, 11, 11, 6
vetorC:	.word 0, 0, 0, 0, 0
tamanho: .word 5

	.text
main:
	la	a0, vetorA	#endereço da memória do vetor
	la	a1, vetorB	#endereço da memória do vetor
	la	a2, vetorC	#endereço da memória do vetor
	la	s0, tamanho	#endereço da memória do tamanho
	lw	a0, 0(s0)	
	jal	conta_qtd	
	li	a7, 10		
	ecall
	
conta_qtd:
	mv	s4, a1		#copia o endereço de a1, pra a4
	li	s0, 0		#salva 0 em s0
	
for_ext:
	beq	s0, a3, fim	#se o valor de s0 = s3, vai pro fim
	mv	a2, s4		#copia o endereço de s4, para a2
	lw	t0, 0(a0)	#pega o primeiro elemento do vetor A e joga em t0
	li	s1, 0		#j do for = 0
	li	t2, 0		#inicia o contador com 0
	
for_int:
	beq	s1, a3, fim_laco_int	#valor de s1=a3, vai pro fim laço int
	lw	t1, 0(a1)	#pega o primeiro elemento do vetor B e joga em t1
	beq	t0, t1, iguais	#valor de t0=t1, vai pra iguais
	
segue_laco_int:
	addi	s1, s1, 1	#acrescenta o valor no j
	addi	a1, a1, 4	#vai pro próximo elemento do vetor B
	j	for_int
	
iguais:
	addi	t2, t2, 1	#acrescenta no contador
	j	segue_laco_int

fim_laco_int:
	sw	t2, 0(a2)	#grava em t2, a posição do vetor C
	addi	a2, a2, 4	#passa pra próxima posição do vetor C
	addi	a0, a0, 4
	addi	s0, s0, 1
	j	for_ext
	
fim:
	ret











