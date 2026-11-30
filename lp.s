	.file	"m.c"
	.option nopic
	.text
	.align	2


main:
	li	s6,0
	li	s8,2
	li  s9, 0x5f4	
	li  t1,2
	li  t2,3
	sw  t1,0(s9)
	sw  t1,4(s9)
    sw  t2,8(s9)
	j    Loop
Loop:
   slli  a0, s6, 2
   add   a0, a0, s9
   lw    s1, 0(a0)
   bne   s1, s8, Exit
   addi  s6, s6, 1
   beq   zero, zero, Loop
Exit:
	jr	ra
	.size	main, .-main
	.ident	"GCC: (GNU) 7.2.0"
