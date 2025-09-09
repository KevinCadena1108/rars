		.data
a: .word 5
b: .word 10

		.text
main:
	la	t0, a
	lw	s0, 0(t0)
	la	t1, b
	lw	s1, 0(t1)
	li	s2, 0
	li	s3, 0
	call	func
	li	a7, 1
	ecall
	li a7, 10
	ecall

func:
while: 
	bne	s0, s2, soma
	mv	a0, s3
	ret
	
soma:
	add	s3, s3, s1
	addi	s2, s2, 1
	j	while