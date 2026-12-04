		.data
array:	.word 1, 3, 5, 7, 9, 11, 13, 15, 17, 19, 21
n:		.word 11
ui:		.asciiz "The sum of the array is: "

		.text
main:	
		li $t2, 11 #t2 is n
		
		li $v0, 4
		la $a0, ui
		syscall
		
		li $t0, 0 #t0 is i
		li $t4, 0 #t4 is sum
		jal sumArray
				
		li $v0, 10
		syscall
		
sumArray:
		bge $t0, $t2, endLoop
		mul $t3, $t0, 4 #t3 is 4*i, i.e., alignment for word loading
		lw $t1, array($t3) #t1 is array[i]
		add $t4, $t4, $t1
		move $v0, $t4 #passing sum to return value
		addi $t0, $t0, 1
		j sumArray
				
endLoop:
		#move $v0, $s0
		move $a0, $v0
		li $v0, 1
		syscall
		j $ra
