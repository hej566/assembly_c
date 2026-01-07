	.file	"array.c"
	.comm	a,4,4
	.comm	b,16,16
	.globl	c
	.data
	.align 8
	.type	c, @object
	.size	c, 8
c:
	.long	2
	.long	5
	.globl	d
	.align 16
	.type	d, @object
	.size	d, 16
d:
	.long	2
	.zero	12
	.globl	e
	.align 16
	.type	e, @object
	.size	e, 24
e:
	.long	2
	.zero	8
	.long	4
	.long	5
	.long	6
	.globl	count
	.align 16
	.type	count, @object
	.size	count, 16
count:
	.zero	8
	.long	3
	.zero	4
	.section	.rodata
.LC0:
	.string	"a:%d,b:%d,i:%d,j:%d\n"
	.text
	.globl	array_f
	.type	array_f, @function
array_f:
.LFB0:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$32, %rsp
	movq	%rdi, -24(%rbp)
	movq	%rsi, -32(%rbp)
	movq	-24(%rbp), %rax
	movl	4(%rax), %eax
	movl	%eax, -8(%rbp)
	movq	-32(%rbp), %rax
	addq	$12, %rax
	movl	8(%rax), %eax
	movl	%eax, -4(%rbp)
	movq	-24(%rbp), %rax
	movl	(%rax), %eax
	movl	%eax, -8(%rbp)
	movq	-32(%rbp), %rax
	movl	(%rax), %eax
	movl	%eax, -4(%rbp)
	addq	$4, -24(%rbp)
	addq	$12, -32(%rbp)
	movq	-32(%rbp), %rax
	movl	(%rax), %esi
	movq	-24(%rbp), %rax
	movl	(%rax), %ecx
	movl	-4(%rbp), %edx
	movl	-8(%rbp), %eax
	movl	%esi, %r8d
	movl	%eax, %esi
	leaq	.LC0(%rip), %rdi
	movl	$0, %eax
	call	printf@PLT
	movl	$0, %eax
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE0:
	.size	array_f, .-array_f
	.section	.rodata
.LC1:
	.string	"a:%d,b:%d\n"
	.text
	.globl	array_f1
	.type	array_f1, @function
array_f1:
.LFB1:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$32, %rsp
	movq	%rdi, -24(%rbp)
	movq	%rsi, -32(%rbp)
	movq	-24(%rbp), %rax
	movl	(%rax), %eax
	movl	%eax, -8(%rbp)
	movq	-32(%rbp), %rax
	movl	%eax, -4(%rbp)
	addq	$4, -24(%rbp)
	addq	$12, -32(%rbp)
	movq	-32(%rbp), %rax
	movl	(%rax), %esi
	movq	-24(%rbp), %rax
	movl	(%rax), %ecx
	movl	-4(%rbp), %edx
	movl	-8(%rbp), %eax
	movl	%esi, %r8d
	movl	%eax, %esi
	leaq	.LC0(%rip), %rdi
	movl	$0, %eax
	call	printf@PLT
	movq	-24(%rbp), %rax
	movl	4(%rax), %eax
	movl	%eax, -8(%rbp)
	movq	-32(%rbp), %rax
	movl	8(%rax), %eax
	movl	%eax, -4(%rbp)
	movl	-4(%rbp), %edx
	movl	-8(%rbp), %eax
	movl	%eax, %esi
	leaq	.LC1(%rip), %rdi
	movl	$0, %eax
	call	printf@PLT
	movl	$0, %eax
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE1:
	.size	array_f1, .-array_f1
	.globl	array_f2
	.type	array_f2, @function
array_f2:
.LFB2:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$32, %rsp
	movq	%rdi, -24(%rbp)
	movq	%rsi, -32(%rbp)
	movq	-24(%rbp), %rax
	movl	(%rax), %eax
	movl	%eax, -8(%rbp)
	movq	-32(%rbp), %rax
	movq	(%rax), %rax
	movl	%eax, -4(%rbp)
	addq	$4, -24(%rbp)
	addq	$8, -32(%rbp)
	movq	-32(%rbp), %rax
	movq	(%rax), %rsi
	movq	-24(%rbp), %rax
	movl	(%rax), %ecx
	movl	-4(%rbp), %edx
	movl	-8(%rbp), %eax
	movq	%rsi, %r8
	movl	%eax, %esi
	leaq	.LC0(%rip), %rdi
	movl	$0, %eax
	call	printf@PLT
	movl	$0, %eax
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE2:
	.size	array_f2, .-array_f2
	.section	.rodata
.LC2:
	.string	"b:%d,c:%d\n"
	.text
	.globl	array_f3
	.type	array_f3, @function
array_f3:
.LFB3:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$64, %rsp
	movq	%fs:40, %rax
	movq	%rax, -8(%rbp)
	xorl	%eax, %eax
	leaq	-48(%rbp), %rax
	movq	%rax, -64(%rbp)
	movq	-64(%rbp), %rax
	movl	$2, (%rax)
	leaq	-32(%rbp), %rax
	movq	%rax, -56(%rbp)
	movq	-56(%rbp), %rax
	movl	$3, (%rax)
	movq	-56(%rbp), %rax
	movl	$4, 4(%rax)
	movl	-32(%rbp), %edx
	movl	-48(%rbp), %eax
	movl	%eax, %esi
	leaq	.LC2(%rip), %rdi
	movl	$0, %eax
	call	printf@PLT
	movl	$0, %eax
	movq	-8(%rbp), %rcx
	xorq	%fs:40, %rcx
	je	.L9
	call	__stack_chk_fail@PLT
.L9:
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE3:
	.size	array_f3, .-array_f3
	.globl	var_ele
	.type	var_ele, @function
var_ele:
.LFB4:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	pushq	%rbx
	.cfi_offset 3, -24
	movq	%rdi, -40(%rbp)
	movq	%rsi, -48(%rbp)
	movq	-40(%rbp), %rax
	leaq	-1(%rax), %rdx
	movq	%rdx, -24(%rbp)
	movq	%rax, %rcx
	movl	$0, %ebx
	movq	-48(%rbp), %rax
	movl	(%rax), %eax
	popq	%rbx
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE4:
	.size	var_ele, .-var_ele
	.section	.rodata
.LC3:
	.string	"a:%d,b:%d,p:%d\n"
	.text
	.globl	array_f4
	.type	array_f4, @function
array_f4:
.LFB5:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$112, %rsp
	.cfi_offset 14, -24
	.cfi_offset 13, -32
	.cfi_offset 12, -40
	.cfi_offset 3, -48
	movq	%fs:40, %r14
	movq	%r14, -40(%rbp)
	xorl	%r14d, %r14d
	movq	%rsp, %r10
	movq	%r10, %r14
	movl	$4, -116(%rbp)
	movl	-116(%rbp), %r10d
	movl	-116(%rbp), %r11d
	movslq	%r10d, %r12
	subq	$1, %r12
	movq	%r12, -112(%rbp)
	movslq	%r10d, %r12
	movq	%r12, -144(%rbp)
	movq	$0, -136(%rbp)
	movslq	%r11d, %r12
	subq	$1, %r12
	movq	%r12, -104(%rbp)
	movslq	%r10d, %r12
	movq	%r12, %r8
	movl	$0, %r9d
	movslq	%r11d, %r12
	movq	%r12, %rax
	movl	$0, %edx
	movq	%r9, %r13
	imulq	%rax, %r13
	movq	%rdx, %r12
	imulq	%r8, %r12
	addq	%r13, %r12
	mulq	%r8
	leaq	(%r12,%rdx), %r8
	movq	%r8, %rdx
	movslq	%r10d, %rax
	movq	%rax, %rsi
	movl	$0, %edi
	movslq	%r11d, %rax
	movq	%rax, %rcx
	movl	$0, %ebx
	movq	%rdi, %rdx
	imulq	%rcx, %rdx
	movq	%rbx, %rax
	imulq	%rsi, %rax
	leaq	(%rdx,%rax), %r8
	movq	%rsi, %rax
	mulq	%rcx
	leaq	(%r8,%rdx), %rcx
	movq	%rcx, %rdx
	movslq	%r10d, %rdx
	movslq	%r11d, %rax
	imulq	%rdx, %rax
	salq	$2, %rax
	leaq	3(%rax), %rdx
	movl	$16, %eax
	subq	$1, %rax
	addq	%rdx, %rax
	movl	$16, %ebx
	movl	$0, %edx
	divq	%rbx
	imulq	$16, %rax, %rax
	subq	%rax, %rsp
	movq	%rsp, %rax
	addq	$3, %rax
	shrq	$2, %rax
	salq	$2, %rax
	movq	%rax, -96(%rbp)
	movq	-96(%rbp), %rax
	movl	$4, (%rax)
	movq	$0, -80(%rbp)
	movq	$0, -72(%rbp)
	movq	$0, -64(%rbp)
	movq	$0, -56(%rbp)
	movl	$0, -48(%rbp)
	movl	$3, -80(%rbp)
	movl	$4, -76(%rbp)
	movl	-116(%rbp), %edx
	movl	-116(%rbp), %eax
	movslq	%edx, %rdx
	cltq
	imulq	%rdx, %rax
	salq	$2, %rax
	movq	%rax, %rdi
	call	malloc@PLT
	movq	%rax, -88(%rbp)
	movq	-88(%rbp), %rax
	movl	$5, (%rax)
	movl	-116(%rbp), %eax
	cltq
	movq	-88(%rbp), %rdx
	movq	%rdx, %rsi
	movq	%rax, %rdi
	call	var_ele
	movl	%eax, %r12d
	leaq	-80(%rbp), %rax
	movq	%rax, %rsi
	movl	$3, %edi
	call	var_ele
	movl	%eax, %ebx
	movq	-96(%rbp), %rdx
	movl	-116(%rbp), %eax
	cltq
	movq	%rdx, %rsi
	movq	%rax, %rdi
	call	var_ele
	movl	%r12d, %ecx
	movl	%ebx, %edx
	movl	%eax, %esi
	leaq	.LC3(%rip), %rdi
	movl	$0, %eax
	call	printf@PLT
	movq	%r14, %rsp
	nop
	movq	-40(%rbp), %rbx
	xorq	%fs:40, %rbx
	je	.L13
	call	__stack_chk_fail@PLT
.L13:
	leaq	-32(%rbp), %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE5:
	.size	array_f4, .-array_f4
	.section	.rodata
.LC4:
	.string	"e:%d,%d,%d\n"
	.text
	.globl	main
	.type	main, @function
main:
.LFB6:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	leaq	e(%rip), %rcx
	leaq	e(%rip), %rdx
	leaq	e(%rip), %rsi
	leaq	.LC4(%rip), %rdi
	movl	$0, %eax
	call	printf@PLT
	leaq	e(%rip), %rsi
	leaq	b(%rip), %rdi
	call	array_f
	leaq	e(%rip), %rsi
	leaq	b(%rip), %rdi
	call	array_f1
	leaq	e(%rip), %rsi
	leaq	b(%rip), %rdi
	call	array_f2
	movl	$0, %eax
	call	array_f3
	movl	$0, %eax
	call	array_f4
	movl	$0, %eax
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE6:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 5.5.0-12ubuntu1) 5.5.0 20171010"
	.section	.note.GNU-stack,"",@progbits
