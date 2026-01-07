	.file	"pointer.c"
	.section	.rodata
.LC0:
	.string	"say_hello:%d\n"
	.text
	.globl	say_hello
	.type	say_hello, @function
say_hello:
.LFB0:
	.cfi_startproc
	pushl	%ebp
	.cfi_def_cfa_offset 8
	.cfi_offset 5, -8
	movl	%esp, %ebp
	.cfi_def_cfa_register 5
	subl	$8, %esp
	subl	$8, %esp
	pushl	8(%ebp)
	pushl	$.LC0
	call	printf
	addl	$16, %esp
	movl	$0, %eax
	leave
	.cfi_restore 5
	.cfi_def_cfa 4, 4
	ret
	.cfi_endproc
.LFE0:
	.size	say_hello, .-say_hello
	.globl	func_pointer
	.type	func_pointer, @function
func_pointer:
.LFB1:
	.cfi_startproc
	pushl	%ebp
	.cfi_def_cfa_offset 8
	.cfi_offset 5, -8
	movl	%esp, %ebp
	.cfi_def_cfa_register 5
	subl	$24, %esp
	movl	$say_hello, -20(%ebp)
	subl	$12, %esp
	pushl	$2
	movl	-20(%ebp), %eax
	call	*%eax
	addl	$16, %esp
	movl	$say_hello, -16(%ebp)
	subl	$12, %esp
	pushl	$3
	movl	-16(%ebp), %eax
	call	*%eax
	addl	$16, %esp
	movl	$say_hello, -12(%ebp)
	subl	$12, %esp
	pushl	$4
	movl	-12(%ebp), %eax
	call	*%eax
	addl	$16, %esp
	nop
	leave
	.cfi_restore 5
	.cfi_def_cfa 4, 4
	ret
	.cfi_endproc
.LFE1:
	.size	func_pointer, .-func_pointer
	.section	.rodata
	.align 4
.LC1:
	.string	"pi:%p,i:%d,pc:%p,p1:%p,p1:%p,pi+3:%p,pc+3:%p\n"
.LC2:
	.string	"sizeof(pi):%d,sizeof(pc):%d\n"
	.text
	.globl	pointer_test
	.type	pointer_test, @function
pointer_test:
.LFB2:
	.cfi_startproc
	pushl	%ebp
	.cfi_def_cfa_offset 8
	.cfi_offset 5, -8
	movl	%esp, %ebp
	.cfi_def_cfa_register 5
	subl	$56, %esp
	movl	%gs:20, %eax
	movl	%eax, -12(%ebp)
	xorl	%eax, %eax
	movl	$5, -52(%ebp)
	leal	-52(%ebp), %eax
	movl	%eax, -48(%ebp)
	movl	-48(%ebp), %eax
	movl	$6, (%eax)
	movb	$49, -53(%ebp)
	leal	-53(%ebp), %eax
	movl	%eax, -44(%ebp)
	movl	$2241535, -40(%ebp)
	movl	-40(%ebp), %eax
	movl	%eax, -36(%ebp)
	movl	-36(%ebp), %eax
	movl	%eax, -32(%ebp)
	movl	-32(%ebp), %eax
	movl	%eax, -28(%ebp)
	movl	-36(%ebp), %eax
	movl	%eax, -28(%ebp)
	leal	-52(%ebp), %eax
	movl	%eax, -24(%ebp)
	movl	-24(%ebp), %eax
	movl	$4, (%eax)
	movl	-48(%ebp), %eax
	addl	$12, %eax
	movl	%eax, -20(%ebp)
	movl	-44(%ebp), %eax
	addl	$3, %eax
	movl	%eax, -16(%ebp)
	movl	-52(%ebp), %eax
	pushl	-16(%ebp)
	pushl	-20(%ebp)
	pushl	-32(%ebp)
	pushl	-36(%ebp)
	pushl	-44(%ebp)
	pushl	%eax
	pushl	-48(%ebp)
	pushl	$.LC1
	call	printf
	addl	$32, %esp
	subl	$4, %esp
	pushl	$4
	pushl	$4
	pushl	$.LC2
	call	printf
	addl	$16, %esp
	call	func_pointer
	nop
	movl	-12(%ebp), %eax
	xorl	%gs:20, %eax
	je	.L5
	call	__stack_chk_fail
.L5:
	leave
	.cfi_restore 5
	.cfi_def_cfa 4, 4
	ret
	.cfi_endproc
.LFE2:
	.size	pointer_test, .-pointer_test
	.globl	swap
	.type	swap, @function
swap:
.LFB3:
	.cfi_startproc
	pushl	%ebp
	.cfi_def_cfa_offset 8
	.cfi_offset 5, -8
	movl	%esp, %ebp
	.cfi_def_cfa_register 5
	subl	$16, %esp
	movl	8(%ebp), %eax
	movl	(%eax), %eax
	movl	%eax, -4(%ebp)
	movl	12(%ebp), %eax
	movl	(%eax), %edx
	movl	8(%ebp), %eax
	movl	%edx, (%eax)
	movl	12(%ebp), %eax
	movl	-4(%ebp), %edx
	movl	%edx, (%eax)
	movl	8(%ebp), %eax
	leave
	.cfi_restore 5
	.cfi_def_cfa 4, 4
	ret
	.cfi_endproc
.LFE3:
	.size	swap, .-swap
	.section	.rodata
.LC3:
	.string	"now i=%d j=%d *p=%d\n"
	.text
	.globl	main
	.type	main, @function
main:
.LFB4:
	.cfi_startproc
	leal	4(%esp), %ecx
	.cfi_def_cfa 1, 0
	andl	$-16, %esp
	pushl	-4(%ecx)
	pushl	%ebp
	.cfi_escape 0x10,0x5,0x2,0x75,0
	movl	%esp, %ebp
	pushl	%ecx
	.cfi_escape 0xf,0x3,0x75,0x7c,0x6
	subl	$20, %esp
	movl	%gs:20, %eax
	movl	%eax, -12(%ebp)
	xorl	%eax, %eax
	call	pointer_test
	movl	$10, -24(%ebp)
	movl	$20, -20(%ebp)
	subl	$8, %esp
	leal	-20(%ebp), %eax
	pushl	%eax
	leal	-24(%ebp), %eax
	pushl	%eax
	call	swap
	addl	$16, %esp
	movl	%eax, -16(%ebp)
	movl	-16(%ebp), %eax
	movl	(%eax), %ecx
	movl	-20(%ebp), %edx
	movl	-24(%ebp), %eax
	pushl	%ecx
	pushl	%edx
	pushl	%eax
	pushl	$.LC3
	call	printf
	addl	$16, %esp
	movl	$0, %eax
	movl	-12(%ebp), %edx
	xorl	%gs:20, %edx
	je	.L10
	call	__stack_chk_fail
.L10:
	movl	-4(%ebp), %ecx
	.cfi_def_cfa 1, 0
	leave
	.cfi_restore 5
	leal	-4(%ecx), %esp
	.cfi_def_cfa 4, 4
	ret
	.cfi_endproc
.LFE4:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 5.4.0-6ubuntu1~16.04.12) 5.4.0 20160609"
	.section	.note.GNU-stack,"",@progbits
