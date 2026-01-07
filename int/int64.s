	.file	"int.c"
	.section	.rodata
.LC0:
	.string	" %.2x"
	.text
	.globl	show_bytes
	.type	show_bytes, @function
show_bytes:
.LFB5:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$32, %rsp
	movq	%rdi, -24(%rbp)
	movl	%esi, -28(%rbp)
	movl	-28(%rbp), %eax
	subl	$1, %eax
	movl	%eax, -4(%rbp)
	jmp	.L2
.L3:
	movl	-4(%rbp), %eax
	movslq	%eax, %rdx
	movq	-24(%rbp), %rax
	addq	%rdx, %rax
	movzbl	(%rax), %eax
	movzbl	%al, %eax
	movl	%eax, %esi
	leaq	.LC0(%rip), %rdi
	movl	$0, %eax
	call	printf@PLT
	subl	$1, -4(%rbp)
.L2:
	cmpl	$0, -4(%rbp)
	jns	.L3
	movl	$10, %edi
	call	putchar@PLT
	nop
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE5:
	.size	show_bytes, .-show_bytes
	.globl	show_long
	.type	show_long, @function
show_long:
.LFB6:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$16, %rsp
	movq	%rdi, -8(%rbp)
	leaq	-8(%rbp), %rax
	movl	$8, %esi
	movq	%rax, %rdi
	call	show_bytes
	nop
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE6:
	.size	show_long, .-show_long
	.globl	show_int
	.type	show_int, @function
show_int:
.LFB7:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$16, %rsp
	movl	%edi, -4(%rbp)
	leaq	-4(%rbp), %rax
	movl	$4, %esi
	movq	%rax, %rdi
	call	show_bytes
	nop
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE7:
	.size	show_int, .-show_int
	.globl	show_float
	.type	show_float, @function
show_float:
.LFB8:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$16, %rsp
	movss	%xmm0, -4(%rbp)
	leaq	-4(%rbp), %rax
	movl	$4, %esi
	movq	%rax, %rdi
	call	show_bytes
	nop
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE8:
	.size	show_float, .-show_float
	.globl	show_pointer
	.type	show_pointer, @function
show_pointer:
.LFB9:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$16, %rsp
	movq	%rdi, -8(%rbp)
	leaq	-8(%rbp), %rax
	movl	$8, %esi
	movq	%rax, %rdi
	call	show_bytes
	nop
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE9:
	.size	show_pointer, .-show_pointer
	.section	.rodata
.LC1:
	.string	"%p: %.2x\n"
	.text
	.globl	show_address
	.type	show_address, @function
show_address:
.LFB10:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$32, %rsp
	movq	%rdi, -24(%rbp)
	movl	%esi, -28(%rbp)
	movl	-28(%rbp), %eax
	subl	$1, %eax
	movl	%eax, -4(%rbp)
	jmp	.L9
.L10:
	movl	-4(%rbp), %eax
	movslq	%eax, %rdx
	movq	-24(%rbp), %rax
	addq	%rdx, %rax
	movzbl	(%rax), %eax
	movzbl	%al, %eax
	movl	-4(%rbp), %edx
	movslq	%edx, %rcx
	movq	-24(%rbp), %rdx
	addq	%rdx, %rcx
	movl	%eax, %edx
	movq	%rcx, %rsi
	leaq	.LC1(%rip), %rdi
	movl	$0, %eax
	call	printf@PLT
	subl	$1, -4(%rbp)
.L9:
	cmpl	$0, -4(%rbp)
	jns	.L10
	nop
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE10:
	.size	show_address, .-show_address
	.section	.rodata
.LC2:
	.string	"Big Endian"
.LC3:
	.string	"Little Endian"
.LC4:
	.string	"num.b = 0x%x\n"
	.text
	.globl	check_endian
	.type	check_endian, @function
check_endian:
.LFB11:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$16, %rsp
	movq	%fs:40, %rax
	movq	%rax, -8(%rbp)
	xorl	%eax, %eax
	movl	$305419896, -12(%rbp)
	leaq	-12(%rbp), %rax
	movl	$4, %esi
	movq	%rax, %rdi
	call	show_address
	movzbl	-12(%rbp), %eax
	cmpb	$18, %al
	jne	.L12
	leaq	.LC2(%rip), %rdi
	call	puts@PLT
	jmp	.L13
.L12:
	leaq	.LC3(%rip), %rdi
	call	puts@PLT
.L13:
	movzbl	-12(%rbp), %eax
	movsbl	%al, %eax
	movl	%eax, %esi
	leaq	.LC4(%rip), %rdi
	movl	$0, %eax
	call	printf@PLT
	nop
	movq	-8(%rbp), %rax
	xorq	%fs:40, %rax
	je	.L14
	call	__stack_chk_fail@PLT
.L14:
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE11:
	.size	check_endian, .-check_endian
	.globl	signed_int_add_overflow
	.type	signed_int_add_overflow, @function
signed_int_add_overflow:
.LFB12:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	movl	%edi, -4(%rbp)
	movl	%esi, -8(%rbp)
	cmpl	$0, -8(%rbp)
	jle	.L16
	movl	$2147483647, %eax
	subl	-8(%rbp), %eax
	cmpl	-4(%rbp), %eax
	jl	.L17
.L16:
	cmpl	$0, -8(%rbp)
	jns	.L18
	movl	$-2147483648, %eax
	subl	-8(%rbp), %eax
	cmpl	-4(%rbp), %eax
	jle	.L18
.L17:
	movl	$1, %eax
	jmp	.L19
.L18:
	movl	$0, %eax
.L19:
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE12:
	.size	signed_int_add_overflow, .-signed_int_add_overflow
	.globl	unsigned_int_add_overflow
	.type	unsigned_int_add_overflow, @function
unsigned_int_add_overflow:
.LFB13:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	movl	%edi, -20(%rbp)
	movl	%esi, -24(%rbp)
	movl	-20(%rbp), %edx
	movl	-24(%rbp), %eax
	addl	%edx, %eax
	movl	%eax, -4(%rbp)
	movl	-4(%rbp), %eax
	cmpl	-20(%rbp), %eax
	jnb	.L22
	movl	-4(%rbp), %eax
	cmpl	-24(%rbp), %eax
	jnb	.L22
	movl	$1, %eax
	jmp	.L23
.L22:
	movl	$0, %eax
.L23:
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE13:
	.size	unsigned_int_add_overflow, .-unsigned_int_add_overflow
	.globl	unsigned_int_multiply_overflow
	.type	unsigned_int_multiply_overflow, @function
unsigned_int_multiply_overflow:
.LFB14:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	movl	%edi, -20(%rbp)
	movl	%esi, -24(%rbp)
	cmpl	$0, -20(%rbp)
	jne	.L26
	cmpl	$0, -24(%rbp)
	jne	.L26
	movl	$0, %eax
	jmp	.L27
.L26:
	movl	-20(%rbp), %eax
	imull	-24(%rbp), %eax
	movl	%eax, -4(%rbp)
	cmpl	$0, -20(%rbp)
	je	.L28
	movl	-4(%rbp), %eax
	movl	$0, %edx
	divl	-20(%rbp)
	cmpl	-24(%rbp), %eax
	setne	%al
	movzbl	%al, %eax
	jmp	.L30
.L28:
	movl	-4(%rbp), %eax
	movl	$0, %edx
	divl	-24(%rbp)
	cmpl	-20(%rbp), %eax
	setne	%al
	movzbl	%al, %eax
.L30:
	nop
.L27:
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE14:
	.size	unsigned_int_multiply_overflow, .-unsigned_int_multiply_overflow
	.globl	signed_int_multiply_overflow
	.type	signed_int_multiply_overflow, @function
signed_int_multiply_overflow:
.LFB15:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	movl	%edi, -4(%rbp)
	movl	%esi, -8(%rbp)
	cmpl	$0, -4(%rbp)
	jle	.L32
	cmpl	$0, -8(%rbp)
	jle	.L33
	movl	$2147483647, %eax
	cltd
	idivl	-8(%rbp)
	cmpl	-4(%rbp), %eax
	jge	.L34
	movl	$1, %eax
	jmp	.L35
.L33:
	movl	$-2147483648, %eax
	cltd
	idivl	-4(%rbp)
	cmpl	-8(%rbp), %eax
	jle	.L34
	movl	$1, %eax
	jmp	.L35
.L32:
	cmpl	$0, -8(%rbp)
	jle	.L36
	movl	$-2147483648, %eax
	cltd
	idivl	-8(%rbp)
	cmpl	-4(%rbp), %eax
	jle	.L34
	movl	$1, %eax
	jmp	.L35
.L36:
	cmpl	$0, -4(%rbp)
	je	.L34
	movl	$2147483647, %eax
	cltd
	idivl	-4(%rbp)
	cmpl	-8(%rbp), %eax
	jle	.L34
	movl	$1, %eax
	jmp	.L35
.L34:
	movl	$0, %eax
.L35:
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE15:
	.size	signed_int_multiply_overflow, .-signed_int_multiply_overflow
	.globl	temp_u1
	.data
	.align 4
	.type	temp_u1, @object
	.size	temp_u1, 4
temp_u1:
	.long	-128
	.globl	temp_i1
	.align 4
	.type	temp_i1, @object
	.size	temp_i1, 4
temp_i1:
	.long	-128
	.globl	temp_u2
	.align 4
	.type	temp_u2, @object
	.size	temp_u2, 4
temp_u2:
	.long	-128
	.section	.rodata
.LC5:
	.string	"test_int():"
.LC6:
	.string	"%u:"
.LC7:
	.string	"%d:"
	.align 8
.LC8:
	.string	"The max/min int data is %ld,%ld.\n"
	.text
	.globl	test_int
	.type	test_int, @function
test_int:
.LFB16:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$16, %rsp
	leaq	.LC5(%rip), %rdi
	call	puts@PLT
	movl	$-128, -12(%rbp)
	movl	$-128, -8(%rbp)
	movl	$-128, -4(%rbp)
	movl	$-1, %esi
	leaq	.LC6(%rip), %rdi
	movl	$0, %eax
	call	printf@PLT
	movl	$-1, %edi
	call	show_int
	movl	$127, %esi
	leaq	.LC7(%rip), %rdi
	movl	$0, %eax
	call	printf@PLT
	movl	$127, %edi
	call	show_int
	movl	$-128, %esi
	leaq	.LC7(%rip), %rdi
	movl	$0, %eax
	call	printf@PLT
	movl	$-128, %edi
	call	show_int
	movl	-12(%rbp), %eax
	movl	%eax, %esi
	leaq	.LC6(%rip), %rdi
	movl	$0, %eax
	call	printf@PLT
	movl	-12(%rbp), %eax
	movl	%eax, %edi
	call	show_int
	movl	-8(%rbp), %eax
	movl	%eax, %esi
	leaq	.LC7(%rip), %rdi
	movl	$0, %eax
	call	printf@PLT
	movl	-8(%rbp), %eax
	movl	%eax, %edi
	call	show_int
	movl	-4(%rbp), %eax
	movl	%eax, %esi
	leaq	.LC6(%rip), %rdi
	movl	$0, %eax
	call	printf@PLT
	movl	-4(%rbp), %eax
	movl	%eax, %edi
	call	show_int
	movl	$-2147483648, %edx
	movl	$2147483647, %esi
	leaq	.LC8(%rip), %rdi
	movl	$0, %eax
	call	printf@PLT
	nop
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE16:
	.size	test_int, .-test_int
	.section	.rodata
.LC9:
	.string	"test_cmp():"
.LC10:
	.string	"-1 < 0"
.LC11:
	.string	"-1u < 2"
	.text
	.globl	test_cmp
	.type	test_cmp, @function
test_cmp:
.LFB17:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$16, %rsp
	leaq	.LC9(%rip), %rdi
	call	puts@PLT
	movl	$-1, -4(%rbp)
	cmpl	$1, -4(%rbp)
	jg	.L39
	leaq	.LC10(%rip), %rdi
	call	puts@PLT
.L39:
	movl	-4(%rbp), %eax
	cmpl	$1, %eax
	ja	.L41
	leaq	.LC11(%rip), %rdi
	call	puts@PLT
.L41:
	nop
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE17:
	.size	test_cmp, .-test_cmp
	.section	.rodata
.LC12:
	.string	"test_add_sub():"
.LC13:
	.string	"a1:%d,%u"
.LC14:
	.string	"a2:%d,%u"
.LC15:
	.string	"a3:%d,%u"
.LC16:
	.string	"a4:%d,%u"
.LC17:
	.string	"a5:%lld,%llu"
.LC18:
	.string	"a6:%lld,%llu"
.LC19:
	.string	"u1 + 10000u is overflow %d\n"
.LC20:
	.string	"u1 + 1u is overflow %d\n"
.LC21:
	.string	"i1 + 10000 is overflow %d\n"
	.text
	.globl	test_add_sub
	.type	test_add_sub, @function
test_add_sub:
.LFB18:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$48, %rsp
	leaq	.LC12(%rip), %rdi
	call	puts@PLT
	movl	$-128, -44(%rbp)
	movl	$-128, -40(%rbp)
	movl	$-128, -36(%rbp)
	movl	-40(%rbp), %eax
	addl	$1, %eax
	movl	%eax, -32(%rbp)
	movl	-44(%rbp), %eax
	addl	$1, %eax
	movl	%eax, -28(%rbp)
	movl	-32(%rbp), %edx
	movl	-32(%rbp), %eax
	movl	%eax, %esi
	leaq	.LC13(%rip), %rdi
	movl	$0, %eax
	call	printf@PLT
	movl	-32(%rbp), %eax
	movl	%eax, %edi
	call	show_int
	movl	-28(%rbp), %edx
	movl	-28(%rbp), %eax
	movl	%eax, %esi
	leaq	.LC14(%rip), %rdi
	movl	$0, %eax
	call	printf@PLT
	movl	-28(%rbp), %eax
	movl	%eax, %edi
	call	show_int
	movl	-40(%rbp), %eax
	subl	$1, %eax
	movl	%eax, -24(%rbp)
	movl	-44(%rbp), %eax
	subl	$1, %eax
	movl	%eax, -20(%rbp)
	movl	-24(%rbp), %edx
	movl	-24(%rbp), %eax
	movl	%eax, %esi
	leaq	.LC15(%rip), %rdi
	movl	$0, %eax
	call	printf@PLT
	movl	-24(%rbp), %eax
	movl	%eax, %edi
	call	show_int
	movl	-20(%rbp), %edx
	movl	-20(%rbp), %eax
	movl	%eax, %esi
	leaq	.LC16(%rip), %rdi
	movl	$0, %eax
	call	printf@PLT
	movl	-20(%rbp), %eax
	movl	%eax, %edi
	call	show_int
	movabsq	$7294967168, %rax
	movq	%rax, -16(%rbp)
	movq	-16(%rbp), %rax
	addq	$10000, %rax
	movq	%rax, -8(%rbp)
	movq	-16(%rbp), %rdx
	movq	-16(%rbp), %rax
	movq	%rax, %rsi
	leaq	.LC17(%rip), %rdi
	movl	$0, %eax
	call	printf@PLT
	movq	-16(%rbp), %rax
	movq	%rax, %rdi
	call	show_long
	movq	-8(%rbp), %rdx
	movq	-8(%rbp), %rax
	movq	%rax, %rsi
	leaq	.LC18(%rip), %rdi
	movl	$0, %eax
	call	printf@PLT
	movq	-8(%rbp), %rax
	movq	%rax, %rdi
	call	show_long
	movl	-44(%rbp), %eax
	movl	$10000, %esi
	movl	%eax, %edi
	call	unsigned_int_add_overflow
	movl	%eax, %esi
	leaq	.LC19(%rip), %rdi
	movl	$0, %eax
	call	printf@PLT
	movl	-44(%rbp), %eax
	movl	$1, %esi
	movl	%eax, %edi
	call	unsigned_int_add_overflow
	movl	%eax, %esi
	leaq	.LC20(%rip), %rdi
	movl	$0, %eax
	call	printf@PLT
	movl	-40(%rbp), %eax
	movl	$10000, %esi
	movl	%eax, %edi
	call	signed_int_add_overflow
	movl	%eax, %esi
	leaq	.LC21(%rip), %rdi
	movl	$0, %eax
	call	printf@PLT
	nop
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE18:
	.size	test_add_sub, .-test_add_sub
	.section	.rodata
.LC22:
	.string	"test_mul_div():"
.LC23:
	.string	"u3:%d\n"
	.align 8
.LC24:
	.string	"-2147483643 * 2 is overflow %d\n"
.LC25:
	.string	"i3 * u4 is overflow %d\n"
.LC26:
	.string	"u3 * u4 is overflow %d\n"
	.align 8
.LC27:
	.string	"429496716u * 2u is overflow %d\n"
.LC28:
	.string	"a/b:%d\n"
	.text
	.globl	test_mul_div
	.type	test_mul_div, @function
test_mul_div:
.LFB19:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$48, %rsp
	leaq	.LC22(%rip), %rdi
	call	puts@PLT
	movl	$-130, -36(%rbp)
	movl	-36(%rbp), %eax
	movl	%eax, %esi
	leaq	.LC23(%rip), %rdi
	movl	$0, %eax
	call	printf@PLT
	movl	$-130, -32(%rbp)
	movl	$2, -28(%rbp)
	movl	-32(%rbp), %eax
	imull	-28(%rbp), %eax
	movl	%eax, -24(%rbp)
	movl	-28(%rbp), %eax
	movl	-36(%rbp), %edx
	imull	%edx, %eax
	movl	%eax, -20(%rbp)
	movl	-24(%rbp), %edx
	movl	-24(%rbp), %eax
	movl	%eax, %esi
	leaq	.LC13(%rip), %rdi
	movl	$0, %eax
	call	printf@PLT
	movl	-24(%rbp), %eax
	movl	%eax, %edi
	call	show_int
	movl	-20(%rbp), %edx
	movl	-20(%rbp), %eax
	movl	%eax, %esi
	leaq	.LC14(%rip), %rdi
	movl	$0, %eax
	call	printf@PLT
	movl	-20(%rbp), %eax
	movl	%eax, %edi
	call	show_int
	movl	$2, %esi
	movl	$-2147483643, %edi
	call	signed_int_multiply_overflow
	movl	%eax, %esi
	leaq	.LC24(%rip), %rdi
	movl	$0, %eax
	call	printf@PLT
	movl	-28(%rbp), %edx
	movl	-32(%rbp), %eax
	movl	%edx, %esi
	movl	%eax, %edi
	call	signed_int_multiply_overflow
	movl	%eax, %esi
	leaq	.LC25(%rip), %rdi
	movl	$0, %eax
	call	printf@PLT
	movl	-28(%rbp), %edx
	movl	-36(%rbp), %eax
	movl	%edx, %esi
	movl	%eax, %edi
	call	unsigned_int_multiply_overflow
	movl	%eax, %esi
	leaq	.LC26(%rip), %rdi
	movl	$0, %eax
	call	printf@PLT
	movl	$2, %esi
	movl	$429496716, %edi
	call	unsigned_int_multiply_overflow
	movl	%eax, %esi
	leaq	.LC27(%rip), %rdi
	movl	$0, %eax
	call	printf@PLT
	movl	$5, -16(%rbp)
	movl	$3, -12(%rbp)
	movl	-16(%rbp), %eax
	cltd
	idivl	-12(%rbp)
	movl	%eax, %esi
	leaq	.LC28(%rip), %rdi
	movl	$0, %eax
	call	printf@PLT
	movl	-32(%rbp), %eax
	cltd
	idivl	-28(%rbp)
	movl	%eax, -8(%rbp)
	movl	-28(%rbp), %ecx
	movl	-36(%rbp), %eax
	movl	$0, %edx
	divl	%ecx
	movl	%eax, -4(%rbp)
	movl	-8(%rbp), %edx
	movl	-8(%rbp), %eax
	movl	%eax, %esi
	leaq	.LC15(%rip), %rdi
	movl	$0, %eax
	call	printf@PLT
	movl	-8(%rbp), %eax
	movl	%eax, %edi
	call	show_int
	movl	-4(%rbp), %edx
	movl	-4(%rbp), %eax
	movl	%eax, %esi
	leaq	.LC16(%rip), %rdi
	movl	$0, %eax
	call	printf@PLT
	movl	-4(%rbp), %eax
	movl	%eax, %edi
	call	show_int
	nop
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE19:
	.size	test_mul_div, .-test_mul_div
	.section	.rodata
.LC29:
	.string	"test_mul_long():"
.LC30:
	.string	"0x%x\n"
.LC31:
	.string	"a2:%lld,%llu,0x%llx\n"
	.text
	.globl	test_mul_long
	.type	test_mul_long, @function
test_mul_long:
.LFB20:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$32, %rsp
	leaq	.LC29(%rip), %rdi
	call	puts@PLT
	movabsq	$-100147483644, %rax
	movq	%rax, -16(%rbp)
	movl	$-24, %esi
	leaq	.LC30(%rip), %rdi
	movl	$0, %eax
	call	printf@PLT
	movq	-16(%rbp), %rax
	movq	%rax, %rdi
	call	show_long
	movl	$3, -20(%rbp)
	movl	-20(%rbp), %eax
	cltq
	imulq	-16(%rbp), %rax
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rcx
	movq	-8(%rbp), %rdx
	movq	-8(%rbp), %rax
	movq	%rax, %rsi
	leaq	.LC31(%rip), %rdi
	movl	$0, %eax
	call	printf@PLT
	nop
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE20:
	.size	test_mul_long, .-test_mul_long
	.section	.rodata
.LC32:
	.string	"test_mul_div1():"
.LC33:
	.string	"a:%d\n"
.LC34:
	.string	"b:%d,c:%d\n"
	.text
	.globl	test_mul_div1
	.type	test_mul_div1, @function
test_mul_div1:
.LFB21:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$16, %rsp
	leaq	.LC32(%rip), %rdi
	call	puts@PLT
	movl	$3, -16(%rbp)
	movl	-16(%rbp), %edx
	movl	%edx, %eax
	sall	$2, %eax
	addl	%edx, %eax
	movl	%eax, -12(%rbp)
	movl	-12(%rbp), %eax
	movl	%eax, %esi
	leaq	.LC33(%rip), %rdi
	movl	$0, %eax
	call	printf@PLT
	movl	$7, -16(%rbp)
	movl	-16(%rbp), %eax
	leal	3(%rax), %edx
	testl	%eax, %eax
	cmovs	%edx, %eax
	sarl	$2, %eax
	movl	%eax, -8(%rbp)
	movl	$-14, -16(%rbp)
	movl	-16(%rbp), %eax
	leal	3(%rax), %edx
	testl	%eax, %eax
	cmovs	%edx, %eax
	sarl	$2, %eax
	movl	%eax, -4(%rbp)
	movl	-4(%rbp), %edx
	movl	-8(%rbp), %eax
	movl	%eax, %esi
	leaq	.LC34(%rip), %rdi
	movl	$0, %eax
	call	printf@PLT
	nop
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE21:
	.size	test_mul_div1, .-test_mul_div1
	.section	.rodata
.LC35:
	.string	"test_cast():"
.LC36:
	.string	"a:%lld"
.LC37:
	.string	"b:%lld"
.LC38:
	.string	"c:%lld"
.LC39:
	.string	"d:%lld"
	.align 8
.LC40:
	.string	"2147483647 > (int) 2147483648U"
.LC41:
	.string	"%d,%d,%d\n"
.LC42:
	.string	"g:%d"
.LC43:
	.string	"a1 + b1 is larger than 0"
.LC44:
	.string	"a2 + b2 is larger than 0"
.LC45:
	.string	"i1:%d,si:%d,j1:%d\n"
	.text
	.globl	test_cast
	.type	test_cast, @function
test_cast:
.LFB22:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$80, %rsp
	leaq	.LC35(%rip), %rdi
	call	puts@PLT
	movl	$-1, -64(%rbp)
	movl	$4, -60(%rbp)
	movl	-60(%rbp), %eax
	imull	-64(%rbp), %eax
	movl	%eax, %eax
	movq	%rax, -32(%rbp)
	movl	-64(%rbp), %edx
	movl	-60(%rbp), %eax
	cltq
	imulq	%rdx, %rax
	movq	%rax, -24(%rbp)
	movl	$4294967292, %eax
	movq	%rax, -16(%rbp)
	movabsq	$17179869180, %rax
	movq	%rax, -8(%rbp)
	movq	-32(%rbp), %rax
	movq	%rax, %rsi
	leaq	.LC36(%rip), %rdi
	movl	$0, %eax
	call	printf@PLT
	movq	-32(%rbp), %rax
	movq	%rax, %rdi
	call	show_long
	movq	-24(%rbp), %rax
	movq	%rax, %rsi
	leaq	.LC37(%rip), %rdi
	movl	$0, %eax
	call	printf@PLT
	movq	-24(%rbp), %rax
	movq	%rax, %rdi
	call	show_long
	movq	-16(%rbp), %rax
	movq	%rax, %rsi
	leaq	.LC38(%rip), %rdi
	movl	$0, %eax
	call	printf@PLT
	movq	-16(%rbp), %rax
	movq	%rax, %rdi
	call	show_long
	movq	-8(%rbp), %rax
	movq	%rax, %rsi
	leaq	.LC39(%rip), %rdi
	movl	$0, %eax
	call	printf@PLT
	movq	-8(%rbp), %rax
	movq	%rax, %rdi
	call	show_long
	leaq	.LC10(%rip), %rdi
	call	puts@PLT
	leaq	.LC40(%rip), %rdi
	call	puts@PLT
	movl	$-2147483648, -56(%rbp)
	movl	-56(%rbp), %edx
	movl	-56(%rbp), %eax
	movl	%edx, %ecx
	movq	$-2147483648, %rdx
	movl	%eax, %esi
	leaq	.LC41(%rip), %rdi
	movl	$0, %eax
	call	printf@PLT
	movl	-56(%rbp), %edx
	movl	-56(%rbp), %eax
	movl	%edx, %ecx
	movl	$-2147483648, %edx
	movl	%eax, %esi
	leaq	.LC41(%rip), %rdi
	movl	$0, %eax
	call	printf@PLT
	movb	$-1, -72(%rbp)
	movb	$5, -71(%rbp)
	movzbl	-72(%rbp), %edx
	movzbl	-71(%rbp), %eax
	addl	%edx, %eax
	movl	%eax, -52(%rbp)
	movl	-52(%rbp), %eax
	movl	%eax, %esi
	leaq	.LC42(%rip), %rdi
	movl	$0, %eax
	call	printf@PLT
	movl	-52(%rbp), %eax
	movl	%eax, %edi
	call	show_int
	movl	$1, -48(%rbp)
	movl	$-2, -44(%rbp)
	movl	-44(%rbp), %edx
	movl	-48(%rbp), %eax
	addl	%edx, %eax
	testl	%eax, %eax
	je	.L47
	leaq	.LC43(%rip), %rdi
	call	puts@PLT
.L47:
	movw	$1, -70(%rbp)
	movw	$-2, -68(%rbp)
	movzwl	-70(%rbp), %edx
	movswl	-68(%rbp), %eax
	addl	%edx, %eax
	testl	%eax, %eax
	jle	.L48
	leaq	.LC44(%rip), %rdi
	call	puts@PLT
.L48:
	movl	$32768, -40(%rbp)
	movl	-40(%rbp), %eax
	movw	%ax, -66(%rbp)
	movswl	-66(%rbp), %eax
	movl	%eax, -36(%rbp)
	movswl	-66(%rbp), %edx
	movl	-36(%rbp), %ecx
	movl	-40(%rbp), %eax
	movl	%eax, %esi
	leaq	.LC45(%rip), %rdi
	movl	$0, %eax
	call	printf@PLT
	nop
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE22:
	.size	test_cast, .-test_cast
	.globl	main
	.type	main, @function
main:
.LFB23:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$16, %rsp
	movl	%edi, -4(%rbp)
	movq	%rsi, -16(%rbp)
	movl	$0, %eax
	call	check_endian
	movl	$0, %eax
	call	test_int
	movl	$0, %eax
	call	test_cmp
	movl	$0, %eax
	call	test_add_sub
	movl	$0, %eax
	call	test_mul_div
	movl	$0, %eax
	call	test_mul_long
	movl	$0, %eax
	call	test_mul_div1
	movl	$0, %eax
	call	test_cast
	movl	$0, %eax
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE23:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 5.5.0-12ubuntu1) 5.5.0 20171010"
	.section	.note.GNU-stack,"",@progbits
