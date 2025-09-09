	.data
vetor: 	.word 	1, 2, 3, 4, 5, 7, 15, 21
tam:	.word	8
s_par:	.asciz  "\npar: "
s_impar:	.asciz  "impar: "
	.text
main: 
	la 	a0, vetor
	la	t1, tam
	lw	a1, 0(t1)
	li	s1, 0
	li	s2, 0
	jal	func		
	j	fim		
	
func:
for:	
	beqz	a1, return
	addi	a1, a1, -1
	
	lw	s0, 0(a0)		
	addi	a0, a0, 4
		
	andi	t0, s0, 1
	beqz	t0, f_par
	j	f_impar
	
f_impar:
	addi	s1, s1, 1		
	j	for
	
f_par:
	addi	s2, s2, 1	
	j	for
	
return:
	ret				

fim:	
	li	a7, 4			
	la	a0, s_impar
	ecall
	
	li	a7, 1			
	mv	a0, s1
	ecall
	
	li	a7, 4			
	la	a0, s_par
	ecall
	
	li	a7, 1				
	mv	a0, s2
	ecall
