		.data
prompt1:	.asciz "Enter first side, a: "
prompt2:	.asciz "Enter second side, b: "
prompt3:	.asciz "Enter third side, c: "
valid:		.asciz "Triangle is valid"
invalid:	.asciz "Triangle is invalid"
nl:			.asciz "\n"

		.text
main:	li $v0, 4
		la $a0, prompt1
		syscall
		
		li $v0, 5
		syscall
		move $t0, $v0 #t0 is a
		
		li $v0, 4
		la $a0, nl
		syscall
		
		la $a0, prompt2
		syscall
		
		li $v0, 5
		syscall
		move $t1, $v0 #t1 is b
		
		li $v0, 4
		la $a0, nl
		syscall
		
		la $a0, prompt3
		syscall
		
		li $v0, 5
		syscall
		move $t2, $v0 #t2 is c
		
		add $t3, $t0, $t1 #t3 = a+b
		add $t4, $t0, $t2 #t4 = a+c
		add $t5, $t1, $t2 #t5 = b+c
		
		slt $s0, $t2, $t3 #s0 = 1 if c<a+b
		slt $s1, $t1, $t4 #s1 = 1 if b<a+c
		slt $s2, $t0, $t5 #s2 = 1 if a<b+c
		
		li $s3, 2
		and $s3, $s0, $s1 
		and $s3, $s3, $s2 #s3 = 1 if all three conditions are valid
		
		li $v0, 4
		la $a0, nl
		syscall
		
		beq $s3, $zero, L1
		la $a0, valid
		syscall
		j Exit
		
L1:
		la $a0, invalid
		syscall
		
Exit:
		la $a0, nl
		syscall
		
		li $v0, 10
		syscall
