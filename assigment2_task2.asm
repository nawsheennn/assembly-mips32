
		.data
name:		.space 20
prompt:		.asciz "Enter your name: "
nl:			.asciz "\n"
printMax:	.asciz "The character with the maximum ascii value is: "
printMin:	.asciz "The character with the minimum ascii value is: "

		.text
main:
		li $v0, 4
		la $a0, prompt
		syscall
		
		li $v0, 8
		la $a0, name
		la $a1, 20
		syscall
		
		li $t0, 0 #t0 is i, which iterates through the string
		lbu $s0, name($t0) #s0 is max, assumed to be first char
		#lbu $s1, name($t0) #s1 is min, assumed to be first char
		move $s1, $s0
		li $t1, 1 #t1 is str[i], initialized to 1
		
		li $t2, 65 #t2 is ascii value of A; all chars are greater than this
Loop:	
		beq $t1, $zero, endLoop
		add $t0, $t0, 1
		lbu $t1, name($t0)
		bgt $t1, $s0, maxNew
		blt $t1, $s1, min
		j Loop
		
maxNew:
		move $s0, $t1
		j Loop
		
min:
		bge $t1, $t2, minNew
		j Loop

minNew:
		move $s1, $t1
		j Loop
				
endLoop:
		li $v0, 4
		la $a0, nl
		syscall
		
		la $a0, printMax
		syscall
		
		move $a0, $s0
		li $v0, 11
		syscall
		
		li $v0, 4
		la $a0, nl
		syscall
		
		la $a0, printMin
		syscall
		
		move $a0, $s1
		li $v0, 11
		syscall
		
		li $v0, 4
		la $a0, nl
		syscall
		
		li $v0, 10
		syscall
