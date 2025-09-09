	.data
string: .asciz "Kevin and Raul"
letras: .asciz "KR"
nova_string: .space 15

	.text
main: 
	la 	a0, string		#salva posição inicial da string[]
	la 	a2, nova_string		#salva posição inicial da nova_string[]
	jal	func			#chama a função de remoção das letras
	j	fim			#vai pro fim
	
func:
for:
	lb	s0, 0(a0)		#salva o valor da posição atual da string[]
	addi	a0, a0, 1		#vai pra proxima posição da string[]
	la 	a1, letras		#salva posição inicial da letras[]
	
for2:
	lb	s1, 0(a1)		#salva o valor da posição atual da letras[]
	beqz	s1, conc		#compara se chegou no final da letras[], se sim, vai pro conc
	beq	s1, s0, for		#compara se o valor da string[] é igual a o valor da letras[], se sim, vai pro for
	addi	a1, a1, 1		#vai pra proxima posição da letras[]
	j	for2			#vai pro for2
	
conc:
	beqz	s0, return		#compara se chegou no final da string[], se sim, vai pro return
	sb	s0, 0(a2)		#salva o valor da posição atual da string[] na nova_string[]
	addi	a2, a2, 1		#vai pra proxima posição da nova_string[]
	j	for			#vai pro for

return:
	ret				#retorna

fim:
	
	li	a7, 4			#printa nova_string
	la	a0, nova_string
	ecall
