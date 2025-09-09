.data
vetor: .word -20, -3, -1, -20, -7, -4, -10, -2
tamanho: .word 8

	.text
main:	
	la 	t0, vetor 
	la 	t1, tamanho 
	lw	s1, 0(t1) 
	
	li	s2, 0
	li	s4, 1
	
	call	func
	mv	a0, s2
	li	a7, 1
	ecall
	
	li	a7, 10
	ecall
	
	
func:
	lw	s3, 0(t0)
	mv	s2, s3
	addi	t0, t0, 4

for:
	blt	s4, s1, if
	ret

if:
	lw	s5, 0(t0)
	blt	s2, s5, troca
	addi	s4, s4, 1
	addi	t0, t0, 4
	j	for
	
troca:
	mv	s2, s5
	addi	s4, s4, 1
	addi	t0, t0, 4
	j 	for
