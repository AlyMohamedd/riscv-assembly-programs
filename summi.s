	.file	"summi.c"
	.option nopic
	.text
	.align	2
	.globl	summ
	.type	summ, @function
summ:
	 ble    a0,zero,sum_exit
     add	a1,a1,a0
	 addi   a0,a0,-1
	 jal    zero,summ
	 
sum_exit:
     addi   a2,a1,0
	jalr    zero, 0(ra)

main:
	

	li	a1,0
	li  a0,5
	call	summ
	jr	ra
	.size	main, .-main
	.ident	"GCC: (GNU) 7.2.0"
