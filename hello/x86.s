
	.text
	.globl	testfunc
testfunc:
    leal -0x10(%ebp),%eax
    leal 0x11(%ebp),%eax
    leal (%edx,%eax,4), %eax
    movl $13,%edx
    movl $61391,%eax
    movl $13,(%edx)
    movl $13,(%eax)
