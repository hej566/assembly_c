	.file	"union.c"
	.comm	num,4,4
	.globl	num1
	.data
	.align 4
	.type	num1, @object
	.size	num1, 4
num1:
	.byte	120
	.zero	3
	.section	.rodata
.LC0:
	.string	"num.a:0x%x,num.b:0x%x\n"
.LC1:
	.string	"num1.a:0x%x,num1.b:0x%x\n"
.LC2:
	.string	"size union:%d,%d\n"
.LC3:
	.string	"sizeof demo_type = %u\n"
.LC4:
	.string	"values: u=%u,%u,%u,%u,%u,%u\n"
	.align 8
.LC5:
	.string	"hex dump of u: %x %x %x %x %x %x %x %x \n"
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
	subq	$32, %rsp
	movq	%fs:40, %rax
	movq	%rax, -8(%rbp)
	xorl	%eax, %eax
	movl	$305419896, num(%rip)
	movzbl	num(%rip), %eax
	movsbl	%al, %edx
	movl	num(%rip), %eax
	movl	%eax, %esi
	leaq	.LC0(%rip), %rdi
	movl	$0, %eax
	call	printf@PLT
	movzbl	num1(%rip), %eax
	movsbl	%al, %edx
	movl	num1(%rip), %eax
	movl	%eax, %esi
	leaq	.LC1(%rip), %rdi
	movl	$0, %eax
	call	printf@PLT
	movl	$4, %edx
	movl	$4, %esi
	leaq	.LC2(%rip), %rdi
	movl	$0, %eax
	call	printf@PLT
	movq	$0, -24(%rbp)
	movzbl	-24(%rbp), %eax
	orl	$1, %eax
	movb	%al, -24(%rbp)
	movzbl	-24(%rbp), %eax
	andl	$-15, %eax
	orl	$10, %eax
	movb	%al, -24(%rbp)
	movzwl	-24(%rbp), %eax
	andw	$-16369, %ax
	orw	$8208, %ax
	movw	%ax, -24(%rbp)
	movl	-24(%rbp), %eax
	andl	$-507905, %eax
	orl	$278528, %eax
	movl	%eax, -24(%rbp)
	movzwl	-22(%rbp), %eax
	andw	$-8161, %ax
	orw	$4128, %ax
	movw	%ax, -22(%rbp)
	movb	$-127, -20(%rbp)
	movl	$8, %esi
	leaq	.LC3(%rip), %rdi
	movl	$0, %eax
	call	printf@PLT
	movzbl	-20(%rbp), %eax
	movzbl	%al, %esi
	movzwl	-22(%rbp), %eax
	shrw	$5, %ax
	andb	$255, %ah
	movzbl	%al, %r8d
	movl	-24(%rbp), %eax
	shrl	$14, %eax
	andl	$31, %eax
	movzbl	%al, %edi
	movzwl	-24(%rbp), %eax
	shrw	$4, %ax
	andw	$1023, %ax
	movzwl	%ax, %ecx
	movzbl	-24(%rbp), %eax
	shrb	%al
	andl	$7, %eax
	movzbl	%al, %edx
	movzbl	-24(%rbp), %eax
	andl	$1, %eax
	movzbl	%al, %eax
	subq	$8, %rsp
	pushq	%rsi
	movl	%r8d, %r9d
	movl	%edi, %r8d
	movl	%eax, %esi
	leaq	.LC4(%rip), %rdi
	movl	$0, %eax
	call	printf@PLT
	addq	$16, %rsp
	movzbl	-17(%rbp), %eax
	movzbl	%al, %r8d
	movzbl	-18(%rbp), %eax
	movzbl	%al, %edi
	movzbl	-19(%rbp), %eax
	movzbl	%al, %esi
	movzbl	-20(%rbp), %eax
	movzbl	%al, %r9d
	movzbl	-21(%rbp), %eax
	movzbl	%al, %r10d
	movzbl	-22(%rbp), %eax
	movzbl	%al, %ecx
	movzbl	-23(%rbp), %eax
	movzbl	%al, %edx
	movzbl	-24(%rbp), %eax
	movzbl	%al, %eax
	subq	$8, %rsp
	pushq	%r8
	pushq	%rdi
	pushq	%rsi
	movl	%r10d, %r8d
	movl	%eax, %esi
	leaq	.LC5(%rip), %rdi
	movl	$0, %eax
	call	printf@PLT
	addq	$32, %rsp
	movq	$0, -16(%rbp)
	movl	$0, %eax
	movq	-8(%rbp), %rcx
	xorq	%fs:40, %rcx
	je	.L3
	call	__stack_chk_fail@PLT
.L3:
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE0:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 5.5.0-12ubuntu1) 5.5.0 20171010"
	.section	.note.GNU-stack,"",@progbits
