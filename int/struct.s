	.file	"struct.c"
	.globl	xxx
	.data
	.align 4
	.type	xxx, @object
	.size	xxx, 4
xxx:
	.long	9
	.globl	yyy
	.type	yyy, @object
	.size	yyy, 1
yyy:
	.byte	98
	.globl	zzz
	.align 2
	.type	zzz, @object
	.size	zzz, 2
zzz:
	.value	5
	.comm	z1,20,16
	.comm	z2,20,16
	.comm	z3,8,8
	.comm	zz,8,8
	.globl	z4
	.section	.rodata
.LC0:
	.string	"xxss"
	.section	.data.rel.local,"aw",@progbits
	.align 16
	.type	z4, @object
	.size	z4, 16
z4:
	.long	3
	.long	4
	.quad	.LC0
	.globl	z6
	.data
	.align 16
	.type	z6, @object
	.size	z6, 16
z6:
	.long	3
	.zero	12
	.globl	z7
	.bss
	.align 16
	.type	z7, @object
	.size	z7, 16
z7:
	.zero	16
	.globl	z8
	.data
	.align 16
	.type	z8, @object
	.size	z8, 16
z8:
	.zero	4
	.long	4
	.zero	8
	.globl	z9
	.align 16
	.type	z9, @object
	.size	z9, 16
z9:
	.long	3
	.long	4
	.zero	8
	.globl	st
	.align 8
	.type	st, @object
	.size	st, 12
st:
	.byte	97
	.zero	1
	.value	2
	.long	4
	.byte	98
	.zero	3
	.globl	st1
	.align 8
	.type	st1, @object
	.size	st1, 8
st1:
	.byte	98
	.byte	97
	.value	2
	.long	4
	.globl	st2
	.align 8
	.type	st2, @object
	.size	st2, 8
st2:
	.byte	97
	.value	2
	.long	4
	.byte	98
	.globl	st3
	.align 8
	.type	st3, @object
	.size	st3, 12
st3:
	.byte	97
	.zero	1
	.value	2
	.long	4
	.byte	98
	.zero	3
	.globl	sbit
	.align 8
	.type	sbit, @object
	.size	sbit, 8
sbit:
	.byte	27
	.byte	96
	.byte	12
	.byte	4
	.byte	-127
	.zero	3
	.section	.rodata
.LC1:
	.string	"func_struct:%d,%d,%s\n"
.LC2:
	.string	"xxx"
	.text
	.globl	func_struct
	.type	func_struct, @function
func_struct:
.LFB0:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$16, %rsp
	movq	%rdi, %rax
	movq	%rsi, %rcx
	movq	%rcx, %rdx
	movq	%rax, -16(%rbp)
	movq	%rdx, -8(%rbp)
	movq	-8(%rbp), %rcx
	movl	-12(%rbp), %edx
	movl	-16(%rbp), %eax
	movl	%eax, %esi
	leaq	.LC1(%rip), %rdi
	movl	$0, %eax
	call	printf@PLT
	movl	$6, -16(%rbp)
	movl	$7, -12(%rbp)
	leaq	.LC2(%rip), %rax
	movq	%rax, -8(%rbp)
	movq	-16(%rbp), %rax
	movq	-8(%rbp), %rdx
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE0:
	.size	func_struct, .-func_struct
	.globl	func_struct1
	.type	func_struct1, @function
func_struct1:
.LFB1:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$16, %rsp
	movq	%rdi, -8(%rbp)
	movq	-8(%rbp), %rax
	movq	8(%rax), %rcx
	movq	-8(%rbp), %rax
	movl	4(%rax), %edx
	movq	-8(%rbp), %rax
	movl	(%rax), %eax
	movl	%eax, %esi
	leaq	.LC1(%rip), %rdi
	movl	$0, %eax
	call	printf@PLT
	nop
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE1:
	.size	func_struct1, .-func_struct1
	.section	.rodata
.LC3:
	.string	"st.c:%d,"
.LC4:
	.string	"st2.c:%d,"
.LC5:
	.string	"size st:%d,st1:%d,st2:%d\n"
	.text
	.globl	packed_struct
	.type	packed_struct, @function
packed_struct:
.LFB2:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	movl	4+st(%rip), %eax
	movl	%eax, %esi
	leaq	.LC3(%rip), %rdi
	movl	$0, %eax
	call	printf@PLT
	movl	3+st2(%rip), %eax
	movl	%eax, %esi
	leaq	.LC4(%rip), %rdi
	movl	$0, %eax
	call	printf@PLT
	movl	$8, %ecx
	movl	$8, %edx
	movl	$12, %esi
	leaq	.LC5(%rip), %rdi
	movl	$0, %eax
	call	printf@PLT
	nop
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE2:
	.size	packed_struct, .-packed_struct
	.section	.rodata
.LC6:
	.string	"sizeof sbit = %u\n"
.LC7:
	.string	"values: s=%u,%u,%u,%u,%u,%u\n"
.LC8:
	.string	"sizeof sbit2 = %u\n"
.LC9:
	.string	"values2: s=%u,%u,%u,%u,%u,%u\n"
	.text
	.globl	test_bit_field
	.type	test_bit_field, @function
test_bit_field:
.LFB3:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$16, %rsp
	movl	$8, %esi
	leaq	.LC6(%rip), %rdi
	movl	$0, %eax
	call	printf@PLT
	movzbl	4+sbit(%rip), %eax
	movzbl	%al, %esi
	movzwl	2+sbit(%rip), %eax
	shrw	$3, %ax
	andb	$255, %ah
	movzbl	%al, %r8d
	movl	sbit(%rip), %eax
	shrl	$14, %eax
	andl	$31, %eax
	movzbl	%al, %edi
	movzwl	sbit(%rip), %eax
	shrw	$4, %ax
	andw	$1023, %ax
	movzwl	%ax, %ecx
	movzbl	sbit(%rip), %eax
	shrb	%al
	andl	$7, %eax
	movzbl	%al, %edx
	movzbl	sbit(%rip), %eax
	andl	$1, %eax
	movzbl	%al, %eax
	subq	$8, %rsp
	pushq	%rsi
	movl	%r8d, %r9d
	movl	%edi, %r8d
	movl	%eax, %esi
	leaq	.LC7(%rip), %rdi
	movl	$0, %eax
	call	printf@PLT
	addq	$16, %rsp
	movzbl	-8(%rbp), %eax
	andl	$-2, %eax
	movb	%al, -8(%rbp)
	movzbl	-8(%rbp), %eax
	andl	$-15, %eax
	orl	$10, %eax
	movb	%al, -8(%rbp)
	movzwl	-8(%rbp), %eax
	andw	$-16369, %ax
	orb	$-48, %al
	movw	%ax, -8(%rbp)
	movl	-8(%rbp), %eax
	andl	$-507905, %eax
	orl	$278528, %eax
	movl	%eax, -8(%rbp)
	movzwl	-6(%rbp), %eax
	andw	$-2041, %ax
	orw	$1032, %ax
	movw	%ax, -6(%rbp)
	movb	$-127, -4(%rbp)
	movl	$8, %esi
	leaq	.LC8(%rip), %rdi
	movl	$0, %eax
	call	printf@PLT
	movzbl	-4(%rbp), %eax
	movzbl	%al, %esi
	movzwl	-6(%rbp), %eax
	shrw	$3, %ax
	andb	$255, %ah
	movzbl	%al, %r8d
	movl	-8(%rbp), %eax
	shrl	$14, %eax
	andl	$31, %eax
	movzbl	%al, %edi
	movzwl	-8(%rbp), %eax
	shrw	$4, %ax
	andw	$1023, %ax
	movzwl	%ax, %ecx
	movzbl	-8(%rbp), %eax
	shrb	%al
	andl	$7, %eax
	movzbl	%al, %edx
	movzbl	-8(%rbp), %eax
	andl	$1, %eax
	movzbl	%al, %eax
	subq	$8, %rsp
	pushq	%rsi
	movl	%r8d, %r9d
	movl	%edi, %r8d
	movl	%eax, %esi
	leaq	.LC9(%rip), %rdi
	movl	$0, %eax
	call	printf@PLT
	addq	$16, %rsp
	nop
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE3:
	.size	test_bit_field, .-test_bit_field
	.section	.rodata
.LC10:
	.string	"size struct:%d,%d\n"
	.text
	.globl	main
	.type	main, @function
main:
.LFB4:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$176, %rsp
	movq	%fs:40, %rax
	movq	%rax, -8(%rbp)
	xorl	%eax, %eax
	movl	$3, -172(%rbp)
	movq	$0, -160(%rbp)
	movq	$0, -152(%rbp)
	movl	-172(%rbp), %eax
	movl	%eax, -160(%rbp)
	movl	$4, -156(%rbp)
	movq	z9(%rip), %rax
	movq	8+z9(%rip), %rdx
	movq	%rax, -144(%rbp)
	movq	%rdx, -136(%rbp)
	movq	-144(%rbp), %rax
	movq	-136(%rbp), %rdx
	movq	%rax, -160(%rbp)
	movq	%rdx, -152(%rbp)
	movq	$0, -112(%rbp)
	movq	$0, -104(%rbp)
	movq	$0, -96(%rbp)
	movq	$0, -88(%rbp)
	movl	$1, -112(%rbp)
	movl	$2, -108(%rbp)
	movl	$4, -96(%rbp)
	movl	$6, -92(%rbp)
	movq	$0, -80(%rbp)
	movq	$0, -72(%rbp)
	movq	$0, -64(%rbp)
	movq	$0, -56(%rbp)
	movl	$1, -80(%rbp)
	movl	$2, -76(%rbp)
	movq	$4, -72(%rbp)
	movl	$6, -64(%rbp)
	movq	$0, -48(%rbp)
	movq	$0, -40(%rbp)
	movq	$0, -32(%rbp)
	movq	$0, -24(%rbp)
	movl	$1, -48(%rbp)
	movl	$2, -32(%rbp)
	movl	$1, -48(%rbp)
	movl	$2, -44(%rbp)
	leaq	-128(%rbp), %rax
	movq	%rax, -168(%rbp)
	movq	-168(%rbp), %rax
	movl	$2, (%rax)
	movq	-168(%rbp), %rax
	movl	$4, 4(%rax)
	movq	-128(%rbp), %rdx
	movq	-120(%rbp), %rax
	movq	%rdx, %rdi
	movq	%rax, %rsi
	call	func_struct
	movq	%rax, -128(%rbp)
	movq	%rdx, -120(%rbp)
	movq	-168(%rbp), %rax
	movq	%rax, %rdi
	call	func_struct1
	movl	$16, %edx
	movl	$16, %esi
	leaq	.LC10(%rip), %rdi
	movl	$0, %eax
	call	printf@PLT
	movl	$0, %eax
	call	packed_struct
	movl	$0, %eax
	call	test_bit_field
	movl	$0, %eax
	movq	-8(%rbp), %rcx
	xorq	%fs:40, %rcx
	je	.L8
	call	__stack_chk_fail@PLT
.L8:
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE4:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 5.5.0-12ubuntu1) 5.5.0 20171010"
	.section	.note.GNU-stack,"",@progbits
