	.file	"strcpy.c"
	.option nopic
	.text
	.align	2
	.globl	fib
	.type	fib, @function

strcpy:
      addi  sp,sp,-4
	  sw    s3,0(sp)
	  add   s3,zero,zero
	  
L1:  
      add   t0,s3,a1
	  lbu   t1,0(t0)
	  add   t2,s3,a0
	  sb    t1,0(t2)
	  beq   t1,zero,L2
	  addi  s3,s3,1
	  jal   zero,L1
	  
L2:  
      lw    s3,0(sp)
      addi   sp,sp,4
	  jalr   zero,0(ra)
	  



main:

     li   a1, 0x5c0
	 li   a0, 0x5d0
	 li   t2, 0x24
	 sw   t2, 0(a1)
	
	 
	
	call	strcpy
	
	jr	ra
	.size	main, .-main
	.ident	"GCC: (GNU) 7.2.0"