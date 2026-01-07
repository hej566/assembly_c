	.file	"setjmp.c"
	.comm	buf,200,32
	.globl	error1
	.bss
	.align 4
	.type	error1, @object
	.size	error1, 4
error1:
	.zero	4
	.globl	error2
	.data
	.align 4
	.type	error2, @object
	.size	error2, 4
error2:
	.long	1
	.section	.rodata
	.align 8
.LC0:
	.string	"Detected an error1 condition in foo"
	.align 8
.LC1:
	.string	"Detected an error2 condition in foo"
	.align 8
.LC2:
	.string	"Unknown error condition in foo"
	.text
	.globl	main
	.type	main, @function
main:
.LFB0:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	leaq	buf(%rip), %rdi
	call	_setjmp@PLT
	cmpl	$1, %eax
	je	.L3
	cmpl	$2, %eax
	je	.L4
	testl	%eax, %eax
	jne	.L7
	call	foo
	jmp	.L6
.L3:
	leaq	.LC0(%rip), %rdi
	call	puts@PLT
	jmp	.L6
.L4:
	leaq	.LC1(%rip), %rdi
	call	puts@PLT
	jmp	.L6
.L7:
	leaq	.LC2(%rip), %rdi
	call	puts@PLT
.L6:
	movl	$0, %edi
	call	exit@PLT
	.cfi_endproc
.LFE0:
	.size	main, .-main
	.globl	foo
	.type	foo, @function
foo:
.LFB1:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	movl	error1(%rip), %eax
	testl	%eax, %eax
	je	.L9
	movl	$1, %esi
	leaq	buf(%rip), %rdi
	call	longjmp@PLT
.L9:
	call	bar
	nop
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE1:
	.size	foo, .-foo
	.globl	bar
	.type	bar, @function
bar:
.LFB2:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	movl	error2(%rip), %eax
	testl	%eax, %eax
	je	.L12
	movl	$2, %esi
	leaq	buf(%rip), %rdi
	call	longjmp@PLT
.L12:
	nop
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE2:
	.size	bar, .-bar
	.ident	"GCC: (Ubuntu 5.5.0-12ubuntu1) 5.5.0 20171010"
	.section	.note.GNU-stack,"",@progbits
