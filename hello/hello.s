	.file	"hello.c"
	.text
	.globl	g
	.bss
	.align 4
	.type	g, @object
	.size	g, 4
g:
	.zero	4
	.local	init
	.comm	init,4,4
	.globl	aa
	.data
	.align 4
	.type	aa, @object
	.size	aa, 4
aa:
	.long	255
	.globl	bb
	.type	bb, @object
	.size	bb, 1
bb:
	.byte	97
	.globl	cc
	.align 2
	.type	cc, @object
	.size	cc, 2
cc:
	.value	3
	.type	dd, @object
	.size	dd, 1
dd:
	.byte	101
	.section	.rodata
.LC0:
	.string	"testfunc 4"
.LC1:
	.string	"testfunc 5"
	.text
	.globl	testfunc
	.type	testfunc, @function
testfunc:
.LFB0:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$16, %rsp
	movl	$5, -4(%rbp)
	movl	$7, -8(%rbp)
	movl	-4(%rbp), %eax
	cmpl	-8(%rbp), %eax
	jge	.L2
	leaq	.LC0(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	jmp	.L4
.L2:
	leaq	.LC1(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
.L4:
	nop
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE0:
	.size	testfunc, .-testfunc
	.section	.rodata
.LC4:
	.string	"testfloat 4"
.LC5:
	.string	"testfloat 5"
	.text
	.globl	testfloat
	.type	testfloat, @function
testfloat:
.LFB1:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$16, %rsp
	movss	.LC2(%rip), %xmm0
	movss	%xmm0, -4(%rbp)
	pxor	%xmm1, %xmm1
	cvtss2sd	-4(%rbp), %xmm1
	movsd	.LC3(%rip), %xmm0
	comisd	%xmm1, %xmm0
	jbe	.L10
	leaq	.LC4(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	jmp	.L11
.L10:
	leaq	.LC5(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
.L11:
	nop
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE1:
	.size	testfloat, .-testfloat
	.section	.rodata
.LC6:
	.string	"Hello World %d,%d,%d\n"
	.text
	.globl	hello
	.type	hello, @function
hello:
.LFB2:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$16, %rsp
	movl	aa(%rip), %eax
	movl	%eax, -4(%rbp)
	movl	-4(%rbp), %eax
	movl	%eax, %ecx
	movl	$2, %edx
	movl	$3, %esi
	leaq	.LC6(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	movl	$0, %eax
	call	testfunc
	movl	$0, %eax
	call	testfloat
	movl	$0, %eax
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE2:
	.size	hello, .-hello
	.section	.rodata
	.align 4
.LC2:
	.long	1084437299
	.align 8
.LC3:
	.long	1717986918
	.long	1074816614
	.ident	"GCC: (Debian 14.2.0-19) 14.2.0"
	.section	.note.GNU-stack,"",@progbits
