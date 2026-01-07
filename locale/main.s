	.text
	.file	"main.c"
	.globl	enc_get_utf8_size       # -- Begin function enc_get_utf8_size
	.p2align	4, 0x90
	.type	enc_get_utf8_size,@function
enc_get_utf8_size:                      # @enc_get_utf8_size
	.cfi_startproc
# %bb.0:
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset %rbp, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register %rbp
	movb	%dil, %al
	movb	%al, -5(%rbp)
	movb	-5(%rbp), %al
	movb	%al, -6(%rbp)
	movzbl	-6(%rbp), %edi
	cmpl	$128, %edi
	jge	.LBB0_2
# %bb.1:
	movl	$0, -4(%rbp)
	jmp	.LBB0_19
.LBB0_2:
	movzbl	-6(%rbp), %eax
	cmpl	$128, %eax
	jl	.LBB0_5
# %bb.3:
	movzbl	-6(%rbp), %eax
	cmpl	$192, %eax
	jge	.LBB0_5
# %bb.4:
	movl	$-1, -4(%rbp)
	jmp	.LBB0_19
.LBB0_5:
	movzbl	-6(%rbp), %eax
	cmpl	$192, %eax
	jl	.LBB0_8
# %bb.6:
	movzbl	-6(%rbp), %eax
	cmpl	$224, %eax
	jge	.LBB0_8
# %bb.7:
	movl	$2, -4(%rbp)
	jmp	.LBB0_19
.LBB0_8:
	movzbl	-6(%rbp), %eax
	cmpl	$224, %eax
	jl	.LBB0_11
# %bb.9:
	movzbl	-6(%rbp), %eax
	cmpl	$240, %eax
	jge	.LBB0_11
# %bb.10:
	movl	$3, -4(%rbp)
	jmp	.LBB0_19
.LBB0_11:
	movzbl	-6(%rbp), %eax
	cmpl	$240, %eax
	jl	.LBB0_14
# %bb.12:
	movzbl	-6(%rbp), %eax
	cmpl	$248, %eax
	jge	.LBB0_14
# %bb.13:
	movl	$4, -4(%rbp)
	jmp	.LBB0_19
.LBB0_14:
	movzbl	-6(%rbp), %eax
	cmpl	$248, %eax
	jl	.LBB0_17
# %bb.15:
	movzbl	-6(%rbp), %eax
	cmpl	$252, %eax
	jge	.LBB0_17
# %bb.16:
	movl	$5, -4(%rbp)
	jmp	.LBB0_19
.LBB0_17:
	movzbl	-6(%rbp), %eax
	cmpl	$252, %eax
	jl	.LBB0_19
# %bb.18:
	movl	$6, -4(%rbp)
.LBB0_19:
	movl	-4(%rbp), %eax
	popq	%rbp
	retq
.Lfunc_end0:
	.size	enc_get_utf8_size, .Lfunc_end0-enc_get_utf8_size
	.cfi_endproc
                                        # -- End function
	.globl	enc_unicode_to_utf8_one # -- Begin function enc_unicode_to_utf8_one
	.p2align	4, 0x90
	.type	enc_unicode_to_utf8_one,@function
enc_unicode_to_utf8_one:                # @enc_unicode_to_utf8_one
	.cfi_startproc
# %bb.0:
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset %rbp, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register %rbp
	subq	$32, %rsp
	movq	%rdi, -16(%rbp)
	movq	%rsi, -24(%rbp)
	cmpq	$0, -24(%rbp)
	je	.LBB1_2
# %bb.1:
	jmp	.LBB1_3
.LBB1_2:
	movabsq	$.L.str.1, %rdi
	movabsq	$.L.str.2, %rsi
	movl	$47, %edx
	movabsq	$.L__PRETTY_FUNCTION__.enc_unicode_to_utf8_one, %rcx
	callq	__assert_fail
.LBB1_3:
	cmpq	$127, -16(%rbp)
	ja	.LBB1_5
# %bb.4:
	movq	-16(%rbp), %rax
	andq	$127, %rax
	movb	%al, %cl
	movq	-24(%rbp), %rax
	movb	%cl, (%rax)
	movl	$1, -4(%rbp)
	jmp	.LBB1_26
.LBB1_5:
	cmpq	$128, -16(%rbp)
	jb	.LBB1_8
# %bb.6:
	cmpq	$2047, -16(%rbp)        # imm = 0x7FF
	ja	.LBB1_8
# %bb.7:
	movq	-16(%rbp), %rax
	andq	$63, %rax
	orq	$128, %rax
	movb	%al, %cl
	movq	-24(%rbp), %rax
	movb	%cl, 1(%rax)
	movq	-16(%rbp), %rax
	shrq	$6, %rax
	andq	$31, %rax
	orq	$192, %rax
	movb	%al, %cl
	movq	-24(%rbp), %rax
	movb	%cl, (%rax)
	movl	$2, -4(%rbp)
	jmp	.LBB1_26
.LBB1_8:
	cmpq	$2048, -16(%rbp)        # imm = 0x800
	jb	.LBB1_11
# %bb.9:
	cmpq	$65535, -16(%rbp)       # imm = 0xFFFF
	ja	.LBB1_11
# %bb.10:
	movq	-16(%rbp), %rax
	andq	$63, %rax
	orq	$128, %rax
	movb	%al, %cl
	movq	-24(%rbp), %rax
	movb	%cl, 2(%rax)
	movq	-16(%rbp), %rax
	shrq	$6, %rax
	andq	$63, %rax
	orq	$128, %rax
	movb	%al, %cl
	movq	-24(%rbp), %rax
	movb	%cl, 1(%rax)
	movq	-16(%rbp), %rax
	shrq	$12, %rax
	andq	$15, %rax
	orq	$224, %rax
	movb	%al, %cl
	movq	-24(%rbp), %rax
	movb	%cl, (%rax)
	movl	$3, -4(%rbp)
	jmp	.LBB1_26
.LBB1_11:
	cmpq	$65536, -16(%rbp)       # imm = 0x10000
	jb	.LBB1_14
# %bb.12:
	cmpq	$2097151, -16(%rbp)     # imm = 0x1FFFFF
	ja	.LBB1_14
# %bb.13:
	movq	-16(%rbp), %rax
	andq	$63, %rax
	orq	$128, %rax
	movb	%al, %cl
	movq	-24(%rbp), %rax
	movb	%cl, 3(%rax)
	movq	-16(%rbp), %rax
	shrq	$6, %rax
	andq	$63, %rax
	orq	$128, %rax
	movb	%al, %cl
	movq	-24(%rbp), %rax
	movb	%cl, 2(%rax)
	movq	-16(%rbp), %rax
	shrq	$12, %rax
	andq	$63, %rax
	orq	$128, %rax
	movb	%al, %cl
	movq	-24(%rbp), %rax
	movb	%cl, 1(%rax)
	movq	-16(%rbp), %rax
	shrq	$18, %rax
	andq	$7, %rax
	orq	$240, %rax
	movb	%al, %cl
	movq	-24(%rbp), %rax
	movb	%cl, (%rax)
	movl	$4, -4(%rbp)
	jmp	.LBB1_26
.LBB1_14:
	cmpq	$2097152, -16(%rbp)     # imm = 0x200000
	jb	.LBB1_17
# %bb.15:
	cmpq	$67108863, -16(%rbp)    # imm = 0x3FFFFFF
	ja	.LBB1_17
# %bb.16:
	movq	-16(%rbp), %rax
	andq	$63, %rax
	orq	$128, %rax
	movb	%al, %cl
	movq	-24(%rbp), %rax
	movb	%cl, 4(%rax)
	movq	-16(%rbp), %rax
	shrq	$6, %rax
	andq	$63, %rax
	orq	$128, %rax
	movb	%al, %cl
	movq	-24(%rbp), %rax
	movb	%cl, 3(%rax)
	movq	-16(%rbp), %rax
	shrq	$12, %rax
	andq	$63, %rax
	orq	$128, %rax
	movb	%al, %cl
	movq	-24(%rbp), %rax
	movb	%cl, 2(%rax)
	movq	-16(%rbp), %rax
	shrq	$18, %rax
	andq	$63, %rax
	orq	$128, %rax
	movb	%al, %cl
	movq	-24(%rbp), %rax
	movb	%cl, 1(%rax)
	movq	-16(%rbp), %rax
	shrq	$24, %rax
	andq	$3, %rax
	orq	$248, %rax
	movb	%al, %cl
	movq	-24(%rbp), %rax
	movb	%cl, (%rax)
	movl	$5, -4(%rbp)
	jmp	.LBB1_26
.LBB1_17:
	cmpq	$67108864, -16(%rbp)    # imm = 0x4000000
	jb	.LBB1_20
# %bb.18:
	cmpq	$2147483647, -16(%rbp)  # imm = 0x7FFFFFFF
	ja	.LBB1_20
# %bb.19:
	movq	-16(%rbp), %rax
	andq	$63, %rax
	orq	$128, %rax
	movb	%al, %cl
	movq	-24(%rbp), %rax
	movb	%cl, 5(%rax)
	movq	-16(%rbp), %rax
	shrq	$6, %rax
	andq	$63, %rax
	orq	$128, %rax
	movb	%al, %cl
	movq	-24(%rbp), %rax
	movb	%cl, 4(%rax)
	movq	-16(%rbp), %rax
	shrq	$12, %rax
	andq	$63, %rax
	orq	$128, %rax
	movb	%al, %cl
	movq	-24(%rbp), %rax
	movb	%cl, 3(%rax)
	movq	-16(%rbp), %rax
	shrq	$18, %rax
	andq	$63, %rax
	orq	$128, %rax
	movb	%al, %cl
	movq	-24(%rbp), %rax
	movb	%cl, 2(%rax)
	movq	-16(%rbp), %rax
	shrq	$24, %rax
	andq	$63, %rax
	orq	$128, %rax
	movb	%al, %cl
	movq	-24(%rbp), %rax
	movb	%cl, 1(%rax)
	movq	-16(%rbp), %rax
	shrq	$30, %rax
	andq	$1, %rax
	orq	$252, %rax
	movb	%al, %cl
	movq	-24(%rbp), %rax
	movb	%cl, (%rax)
	movl	$6, -4(%rbp)
	jmp	.LBB1_26
.LBB1_20:
	jmp	.LBB1_21
.LBB1_21:
	jmp	.LBB1_22
.LBB1_22:
	jmp	.LBB1_23
.LBB1_23:
	jmp	.LBB1_24
.LBB1_24:
	jmp	.LBB1_25
.LBB1_25:
	movl	$0, -4(%rbp)
.LBB1_26:
	movl	-4(%rbp), %eax
	addq	$32, %rsp
	popq	%rbp
	retq
.Lfunc_end1:
	.size	enc_unicode_to_utf8_one, .Lfunc_end1-enc_unicode_to_utf8_one
	.cfi_endproc
                                        # -- End function
	.globl	enc_utf8_to_unicode_one # -- Begin function enc_utf8_to_unicode_one
	.p2align	4, 0x90
	.type	enc_utf8_to_unicode_one,@function
enc_utf8_to_unicode_one:                # @enc_utf8_to_unicode_one
	.cfi_startproc
# %bb.0:
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset %rbp, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register %rbp
	subq	$64, %rsp
	movq	%rdi, -16(%rbp)
	movq	%rsi, -24(%rbp)
	cmpq	$0, -16(%rbp)
	je	.LBB2_3
# %bb.1:
	cmpq	$0, -24(%rbp)
	je	.LBB2_3
# %bb.2:
	jmp	.LBB2_4
.LBB2_3:
	movabsq	$.L.str.3, %rdi
	movabsq	$.L.str.2, %rsi
	movl	$109, %edx
	movabsq	$.L__PRETTY_FUNCTION__.enc_utf8_to_unicode_one, %rcx
	callq	__assert_fail
.LBB2_4:
	movq	-24(%rbp), %rax
	movq	$0, (%rax)
	movq	-16(%rbp), %rax
	movzbl	(%rax), %edi
	callq	enc_get_utf8_size
	movl	%eax, -36(%rbp)
	movq	-24(%rbp), %rcx
	movq	%rcx, -48(%rbp)
	movl	-36(%rbp), %eax
	addl	$-1, %eax
	movl	%eax, %ecx
	subl	$5, %eax
	movq	%rcx, -56(%rbp)         # 8-byte Spill
	movl	%eax, -60(%rbp)         # 4-byte Spill
	ja	.LBB2_31
# %bb.34:
	movq	-56(%rbp), %rax         # 8-byte Reload
	movq	.LJTI2_0(,%rax,8), %rcx
	jmpq	*%rcx
.LBB2_5:
	movq	-16(%rbp), %rax
	movb	(%rax), %cl
	movq	-48(%rbp), %rax
	movb	%cl, (%rax)
	movl	-36(%rbp), %edx
	addl	$1, %edx
	movl	%edx, -36(%rbp)
	jmp	.LBB2_32
.LBB2_6:
	movq	-16(%rbp), %rax
	movb	(%rax), %cl
	movb	%cl, -25(%rbp)
	movq	-16(%rbp), %rax
	movb	1(%rax), %cl
	movb	%cl, -26(%rbp)
	movsbl	-26(%rbp), %edx
	andl	$224, %edx
	cmpl	$128, %edx
	je	.LBB2_8
# %bb.7:
	movl	$0, -4(%rbp)
	jmp	.LBB2_33
.LBB2_8:
	movsbl	-25(%rbp), %eax
	shll	$6, %eax
	movsbl	-26(%rbp), %ecx
	andl	$63, %ecx
	addl	%ecx, %eax
	movb	%al, %dl
	movq	-48(%rbp), %rsi
	movb	%dl, (%rsi)
	movsbl	-25(%rbp), %eax
	sarl	$2, %eax
	andl	$7, %eax
	movb	%al, %dl
	movq	-48(%rbp), %rsi
	movb	%dl, 1(%rsi)
	jmp	.LBB2_32
.LBB2_9:
	movq	-16(%rbp), %rax
	movb	(%rax), %cl
	movb	%cl, -25(%rbp)
	movq	-16(%rbp), %rax
	movb	1(%rax), %cl
	movb	%cl, -26(%rbp)
	movq	-16(%rbp), %rax
	movb	2(%rax), %cl
	movb	%cl, -27(%rbp)
	movsbl	-26(%rbp), %edx
	andl	$192, %edx
	cmpl	$128, %edx
	jne	.LBB2_11
# %bb.10:
	movsbl	-27(%rbp), %eax
	andl	$192, %eax
	cmpl	$128, %eax
	je	.LBB2_12
.LBB2_11:
	movl	$0, -4(%rbp)
	jmp	.LBB2_33
.LBB2_12:
	movsbl	-26(%rbp), %eax
	shll	$6, %eax
	movsbl	-27(%rbp), %ecx
	andl	$63, %ecx
	addl	%ecx, %eax
	movb	%al, %dl
	movq	-48(%rbp), %rsi
	movb	%dl, (%rsi)
	movsbl	-25(%rbp), %eax
	shll	$4, %eax
	movsbl	-26(%rbp), %ecx
	sarl	$2, %ecx
	andl	$15, %ecx
	addl	%ecx, %eax
	movb	%al, %dl
	movq	-48(%rbp), %rsi
	movb	%dl, 1(%rsi)
	jmp	.LBB2_32
.LBB2_13:
	movq	-16(%rbp), %rax
	movb	(%rax), %cl
	movb	%cl, -25(%rbp)
	movq	-16(%rbp), %rax
	movb	1(%rax), %cl
	movb	%cl, -26(%rbp)
	movq	-16(%rbp), %rax
	movb	2(%rax), %cl
	movb	%cl, -27(%rbp)
	movq	-16(%rbp), %rax
	movb	3(%rax), %cl
	movb	%cl, -28(%rbp)
	movsbl	-26(%rbp), %edx
	andl	$192, %edx
	cmpl	$128, %edx
	jne	.LBB2_16
# %bb.14:
	movsbl	-27(%rbp), %eax
	andl	$192, %eax
	cmpl	$128, %eax
	jne	.LBB2_16
# %bb.15:
	movsbl	-28(%rbp), %eax
	andl	$192, %eax
	cmpl	$128, %eax
	je	.LBB2_17
.LBB2_16:
	movl	$0, -4(%rbp)
	jmp	.LBB2_33
.LBB2_17:
	movsbl	-27(%rbp), %eax
	shll	$6, %eax
	movsbl	-28(%rbp), %ecx
	andl	$63, %ecx
	addl	%ecx, %eax
	movb	%al, %dl
	movq	-48(%rbp), %rsi
	movb	%dl, (%rsi)
	movsbl	-26(%rbp), %eax
	shll	$4, %eax
	movsbl	-27(%rbp), %ecx
	sarl	$2, %ecx
	andl	$15, %ecx
	addl	%ecx, %eax
	movb	%al, %dl
	movq	-48(%rbp), %rsi
	movb	%dl, 1(%rsi)
	movsbl	-25(%rbp), %eax
	shll	$2, %eax
	andl	$28, %eax
	movsbl	-26(%rbp), %ecx
	sarl	$4, %ecx
	andl	$3, %ecx
	addl	%ecx, %eax
	movb	%al, %dl
	movq	-48(%rbp), %rsi
	movb	%dl, 2(%rsi)
	jmp	.LBB2_32
.LBB2_18:
	movq	-16(%rbp), %rax
	movb	(%rax), %cl
	movb	%cl, -25(%rbp)
	movq	-16(%rbp), %rax
	movb	1(%rax), %cl
	movb	%cl, -26(%rbp)
	movq	-16(%rbp), %rax
	movb	2(%rax), %cl
	movb	%cl, -27(%rbp)
	movq	-16(%rbp), %rax
	movb	3(%rax), %cl
	movb	%cl, -28(%rbp)
	movq	-16(%rbp), %rax
	movb	3(%rax), %cl
	movb	%cl, -28(%rbp)
	movq	-16(%rbp), %rax
	movb	4(%rax), %cl
	movb	%cl, -29(%rbp)
	movsbl	-26(%rbp), %edx
	andl	$192, %edx
	cmpl	$128, %edx
	jne	.LBB2_22
# %bb.19:
	movsbl	-27(%rbp), %eax
	andl	$192, %eax
	cmpl	$128, %eax
	jne	.LBB2_22
# %bb.20:
	movsbl	-28(%rbp), %eax
	andl	$192, %eax
	cmpl	$128, %eax
	jne	.LBB2_22
# %bb.21:
	movsbl	-29(%rbp), %eax
	andl	$192, %eax
	cmpl	$128, %eax
	je	.LBB2_23
.LBB2_22:
	movl	$0, -4(%rbp)
	jmp	.LBB2_33
.LBB2_23:
	movsbl	-28(%rbp), %eax
	shll	$6, %eax
	movsbl	-29(%rbp), %ecx
	andl	$63, %ecx
	addl	%ecx, %eax
	movb	%al, %dl
	movq	-48(%rbp), %rsi
	movb	%dl, (%rsi)
	movsbl	-27(%rbp), %eax
	shll	$4, %eax
	movsbl	-28(%rbp), %ecx
	sarl	$2, %ecx
	andl	$15, %ecx
	addl	%ecx, %eax
	movb	%al, %dl
	movq	-48(%rbp), %rsi
	movb	%dl, 1(%rsi)
	movsbl	-26(%rbp), %eax
	shll	$2, %eax
	movsbl	-27(%rbp), %ecx
	sarl	$4, %ecx
	andl	$3, %ecx
	addl	%ecx, %eax
	movb	%al, %dl
	movq	-48(%rbp), %rsi
	movb	%dl, 2(%rsi)
	movsbl	-25(%rbp), %eax
	shll	$6, %eax
	movb	%al, %dl
	movq	-48(%rbp), %rsi
	movb	%dl, 3(%rsi)
	jmp	.LBB2_32
.LBB2_24:
	movq	-16(%rbp), %rax
	movb	(%rax), %cl
	movb	%cl, -25(%rbp)
	movq	-16(%rbp), %rax
	movb	1(%rax), %cl
	movb	%cl, -26(%rbp)
	movq	-16(%rbp), %rax
	movb	2(%rax), %cl
	movb	%cl, -27(%rbp)
	movq	-16(%rbp), %rax
	movb	3(%rax), %cl
	movb	%cl, -28(%rbp)
	movq	-16(%rbp), %rax
	movb	4(%rax), %cl
	movb	%cl, -29(%rbp)
	movq	-16(%rbp), %rax
	movb	5(%rax), %cl
	movb	%cl, -30(%rbp)
	movsbl	-26(%rbp), %edx
	andl	$192, %edx
	cmpl	$128, %edx
	jne	.LBB2_29
# %bb.25:
	movsbl	-27(%rbp), %eax
	andl	$192, %eax
	cmpl	$128, %eax
	jne	.LBB2_29
# %bb.26:
	movsbl	-28(%rbp), %eax
	andl	$192, %eax
	cmpl	$128, %eax
	jne	.LBB2_29
# %bb.27:
	movsbl	-29(%rbp), %eax
	andl	$192, %eax
	cmpl	$128, %eax
	jne	.LBB2_29
# %bb.28:
	movsbl	-30(%rbp), %eax
	andl	$192, %eax
	cmpl	$128, %eax
	je	.LBB2_30
.LBB2_29:
	movl	$0, -4(%rbp)
	jmp	.LBB2_33
.LBB2_30:
	movsbl	-29(%rbp), %eax
	shll	$6, %eax
	movsbl	-30(%rbp), %ecx
	andl	$63, %ecx
	addl	%ecx, %eax
	movb	%al, %dl
	movq	-48(%rbp), %rsi
	movb	%dl, (%rsi)
	movsbl	-29(%rbp), %eax
	shll	$4, %eax
	movsbl	-30(%rbp), %ecx
	sarl	$2, %ecx
	andl	$15, %ecx
	addl	%ecx, %eax
	movb	%al, %dl
	movq	-48(%rbp), %rsi
	movb	%dl, 1(%rsi)
	movsbl	-27(%rbp), %eax
	shll	$2, %eax
	movsbl	-28(%rbp), %ecx
	sarl	$4, %ecx
	andl	$3, %ecx
	addl	%ecx, %eax
	movb	%al, %dl
	movq	-48(%rbp), %rsi
	movb	%dl, 2(%rsi)
	movsbl	-25(%rbp), %eax
	shll	$6, %eax
	andl	$64, %eax
	movsbl	-26(%rbp), %ecx
	andl	$63, %ecx
	addl	%ecx, %eax
	movb	%al, %dl
	movq	-48(%rbp), %rsi
	movb	%dl, 3(%rsi)
	jmp	.LBB2_32
.LBB2_31:
	movl	$0, -4(%rbp)
	jmp	.LBB2_33
.LBB2_32:
	movl	-36(%rbp), %eax
	movl	%eax, -4(%rbp)
.LBB2_33:
	movl	-4(%rbp), %eax
	addq	$64, %rsp
	popq	%rbp
	retq
.Lfunc_end2:
	.size	enc_utf8_to_unicode_one, .Lfunc_end2-enc_utf8_to_unicode_one
	.cfi_endproc
	.section	.rodata,"a",@progbits
	.p2align	3
.LJTI2_0:
	.quad	.LBB2_5
	.quad	.LBB2_6
	.quad	.LBB2_9
	.quad	.LBB2_13
	.quad	.LBB2_18
	.quad	.LBB2_24
                                        # -- End function
	.text
	.globl	test_acsii              # -- Begin function test_acsii
	.p2align	4, 0x90
	.type	test_acsii,@function
test_acsii:                             # @test_acsii
	.cfi_startproc
# %bb.0:
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset %rbp, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register %rbp
	subq	$32, %rsp
	movabsq	$.L.str.4, %rdi
	movl	$121, %esi
	movl	$43, %eax
	movabsq	$.L.str.5, %rcx
	movl	%eax, %edx
	movq	%rcx, -8(%rbp)          # 8-byte Spill
	movl	%eax, %ecx
	movl	%eax, %r8d
	movq	-8(%rbp), %r9           # 8-byte Reload
	movq	-8(%rbp), %r10          # 8-byte Reload
	movq	%r10, (%rsp)
	movb	$0, %al
	callq	printf
	movl	%eax, -12(%rbp)         # 4-byte Spill
	addq	$32, %rsp
	popq	%rbp
	retq
.Lfunc_end3:
	.size	test_acsii, .Lfunc_end3-test_acsii
	.cfi_endproc
                                        # -- End function
	.globl	test_utf8               # -- Begin function test_utf8
	.p2align	4, 0x90
	.type	test_utf8,@function
test_utf8:                              # @test_utf8
	.cfi_startproc
# %bb.0:
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset %rbp, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register %rbp
	subq	$16, %rsp
	movabsq	$.L.str.6, %rdi
	movabsq	$.L.str, %rax
	movl	$6, %ecx
	movl	%ecx, %r8d
	movq	%rax, %rsi
	movq	%rax, %rdx
	movq	%rax, %rcx
	movb	$0, %al
	callq	printf
	movl	%eax, -4(%rbp)          # 4-byte Spill
	addq	$16, %rsp
	popq	%rbp
	retq
.Lfunc_end4:
	.size	test_utf8, .Lfunc_end4-test_utf8
	.cfi_endproc
                                        # -- End function
	.globl	test_wchar              # -- Begin function test_wchar
	.p2align	4, 0x90
	.type	test_wchar,@function
test_wchar:                             # @test_wchar
	.cfi_startproc
# %bb.0:
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset %rbp, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register %rbp
	subq	$48, %rsp
	xorl	%edi, %edi
	movabsq	$.L.str.8, %rsi
	callq	setlocale
	cmpq	$0, %rax
	jne	.LBB5_2
# %bb.1:
	movabsq	$.L.str.9, %rsi
	movq	stderr, %rdi
	movb	$0, %al
	callq	fprintf
	movl	%eax, -4(%rbp)          # 4-byte Spill
	jmp	.LBB5_3
.LBB5_2:
	xorl	%edi, %edi
	xorl	%eax, %eax
	movl	%eax, %esi
	callq	setlocale
	movabsq	$.L.str.10, %rdi
	movq	%rax, %rsi
	movb	$0, %al
	callq	printf
	movl	h, %esi
	movq	hello, %rcx
	movq	hello, %rdi
	movl	%eax, -8(%rbp)          # 4-byte Spill
	movl	%esi, -12(%rbp)         # 4-byte Spill
	movq	%rcx, -24(%rbp)         # 8-byte Spill
	callq	wcslen
	movabsq	$.L.str.11, %rdi
	movabsq	$.L.str.12, %rdx
	movabsq	$hello1, %r8
	movl	$4, %esi
	movl	%esi, %ecx
	movl	-12(%rbp), %esi         # 4-byte Reload
	movq	-24(%rbp), %r9          # 8-byte Reload
	movq	%rcx, -32(%rbp)         # 8-byte Spill
	movq	%r9, %rcx
	movq	%rax, %r9
	movq	$4, (%rsp)
	movb	$0, %al
	callq	printf
	movl	%eax, -36(%rbp)         # 4-byte Spill
.LBB5_3:
	addq	$48, %rsp
	popq	%rbp
	retq
.Lfunc_end5:
	.size	test_wchar, .Lfunc_end5-test_wchar
	.cfi_endproc
                                        # -- End function
	.globl	test_locale             # -- Begin function test_locale
	.p2align	4, 0x90
	.type	test_locale,@function
test_locale:                            # @test_locale
	.cfi_startproc
# %bb.0:
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset %rbp, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register %rbp
	subq	$32, %rsp
	movl	$6, %edi
	xorl	%eax, %eax
	movl	%eax, %esi
	callq	setlocale
	movabsq	$.L.str.13, %rdi
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rsi
	movb	$0, %al
	callq	printf
	xorl	%edi, %edi
	xorl	%ecx, %ecx
	movl	%ecx, %esi
	movl	%eax, -12(%rbp)         # 4-byte Spill
	callq	setlocale
	movabsq	$.L.str.14, %rdi
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rsi
	movb	$0, %al
	callq	printf
	movl	$2, %edi
	xorl	%ecx, %ecx
	movl	%ecx, %esi
	movl	%eax, -16(%rbp)         # 4-byte Spill
	callq	setlocale
	movabsq	$.L.str.15, %rdi
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rsi
	movb	$0, %al
	callq	printf
	movl	%eax, -20(%rbp)         # 4-byte Spill
	addq	$32, %rsp
	popq	%rbp
	retq
.Lfunc_end6:
	.size	test_locale, .Lfunc_end6-test_locale
	.cfi_endproc
                                        # -- End function
	.globl	unicode_to_utf8         # -- Begin function unicode_to_utf8
	.p2align	4, 0x90
	.type	unicode_to_utf8,@function
unicode_to_utf8:                        # @unicode_to_utf8
	.cfi_startproc
# %bb.0:
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset %rbp, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register %rbp
	subq	$48, %rsp
	movq	%rdi, -16(%rbp)
	movq	%rsi, -24(%rbp)
	movq	-16(%rbp), %rdi
	callq	wcslen
	movq	%rax, -32(%rbp)
	movq	$0, -40(%rbp)
.LBB7_1:                                # =>This Inner Loop Header: Depth=1
	movq	-40(%rbp), %rax
	cmpq	-32(%rbp), %rax
	jae	.LBB7_4
# %bb.2:                                #   in Loop: Header=BB7_1 Depth=1
	movq	-16(%rbp), %rax
	movq	%rax, %rcx
	addq	$4, %rcx
	movq	%rcx, -16(%rbp)
	movslq	(%rax), %rdi
	movq	-24(%rbp), %rsi
	callq	enc_unicode_to_utf8_one
	movq	-24(%rbp), %rcx
	movslq	%eax, %rsi
	addq	%rsi, %rcx
	movq	%rcx, -24(%rbp)
# %bb.3:                                #   in Loop: Header=BB7_1 Depth=1
	movq	-40(%rbp), %rax
	addq	$1, %rax
	movq	%rax, -40(%rbp)
	jmp	.LBB7_1
.LBB7_4:
	movl	-4(%rbp), %eax
	addq	$48, %rsp
	popq	%rbp
	retq
.Lfunc_end7:
	.size	unicode_to_utf8, .Lfunc_end7-unicode_to_utf8
	.cfi_endproc
                                        # -- End function
	.globl	test_unicodetoutf8      # -- Begin function test_unicodetoutf8
	.p2align	4, 0x90
	.type	test_unicodetoutf8,@function
test_unicodetoutf8:                     # @test_unicodetoutf8
	.cfi_startproc
# %bb.0:
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset %rbp, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register %rbp
	subq	$224, %rsp
	leaq	-32(%rbp), %rax
	xorl	%ecx, %ecx
	movl	$16, %edx
	movl	%edx, %esi
	leaq	-48(%rbp), %rdi
	movabsq	$.L.str.12, %r8
	movq	%r8, -8(%rbp)
	movq	%rax, %r8
	movq	%rdi, -136(%rbp)        # 8-byte Spill
	movq	%r8, %rdi
	movq	%rsi, -144(%rbp)        # 8-byte Spill
	movl	%ecx, %esi
	movq	-144(%rbp), %rdx        # 8-byte Reload
	movq	%rax, -152(%rbp)        # 8-byte Spill
	movl	%ecx, -156(%rbp)        # 4-byte Spill
	callq	memset
	movq	-136(%rbp), %rax        # 8-byte Reload
	movq	%rax, %rdi
	movl	-156(%rbp), %esi        # 4-byte Reload
	movq	-144(%rbp), %rdx        # 8-byte Reload
	callq	memset
	movq	-8(%rbp), %rdi
	movq	-152(%rbp), %rsi        # 8-byte Reload
	callq	unicode_to_utf8
	movl	$16, %ecx
	movl	%ecx, %edx
	leaq	-48(%rbp), %rdi
	movq	-8(%rbp), %rsi
	movl	%eax, -160(%rbp)        # 4-byte Spill
	callq	wcstombs
	movabsq	$.L.str.16, %rdi
	leaq	-48(%rbp), %rdx
	leaq	-32(%rbp), %rsi
	movq	%rax, -168(%rbp)        # 8-byte Spill
	movb	$0, %al
	callq	printf
	movl	$16, %ecx
	movl	%ecx, %edx
	leaq	-128(%rbp), %rsi
	xorl	%ecx, %ecx
	movl	$64, %r9d
	movl	%r9d, %edi
	movabsq	$.L.str, %r8
	movq	%r8, -56(%rbp)
	movq	%rsi, %r8
	movq	%rdi, -176(%rbp)        # 8-byte Spill
	movq	%r8, %rdi
	movq	%rsi, -184(%rbp)        # 8-byte Spill
	movl	%ecx, %esi
	movq	-176(%rbp), %r8         # 8-byte Reload
	movq	%rdx, -192(%rbp)        # 8-byte Spill
	movq	%r8, %rdx
	movl	%eax, -196(%rbp)        # 4-byte Spill
	callq	memset
	movq	-56(%rbp), %rsi
	movq	-184(%rbp), %rdi        # 8-byte Reload
	movq	-192(%rbp), %rdx        # 8-byte Reload
	callq	mbstowcs
	leaq	-128(%rbp), %rdx
	movq	%rdx, %rdi
	movq	%rax, -208(%rbp)        # 8-byte Spill
	movq	%rdx, -216(%rbp)        # 8-byte Spill
	callq	wcslen
	movabsq	$.L.str.17, %rdi
	movq	-216(%rbp), %rsi        # 8-byte Reload
	movq	%rax, %rdx
	movb	$0, %al
	callq	printf
	movl	%eax, -220(%rbp)        # 4-byte Spill
	addq	$224, %rsp
	popq	%rbp
	retq
.Lfunc_end8:
	.size	test_unicodetoutf8, .Lfunc_end8-test_unicodetoutf8
	.cfi_endproc
                                        # -- End function
	.globl	main                    # -- Begin function main
	.p2align	4, 0x90
	.type	main,@function
main:                                   # @main
	.cfi_startproc
# %bb.0:
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset %rbp, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register %rbp
	subq	$16, %rsp
	movl	$0, -4(%rbp)
	movl	%edi, -8(%rbp)
	movq	%rsi, -16(%rbp)
	callq	test_acsii
	callq	test_utf8
	callq	test_locale
	callq	test_wchar
	callq	test_unicodetoutf8
	xorl	%eax, %eax
	addq	$16, %rsp
	popq	%rbp
	retq
.Lfunc_end9:
	.size	main, .Lfunc_end9-main
	.cfi_endproc
                                        # -- End function
	.type	.L.str,@object          # @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"\344\275\240\345\245\275"
	.size	.L.str, 7

	.type	hellox,@object          # @hellox
	.data
	.globl	hellox
	.p2align	3
hellox:
	.quad	.L.str
	.size	hellox, 8

	.type	.L.str.1,@object        # @.str.1
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.1:
	.asciz	"pOutput != NULL"
	.size	.L.str.1, 16

	.type	.L.str.2,@object        # @.str.2
.L.str.2:
	.asciz	"main.c"
	.size	.L.str.2, 7

	.type	.L__PRETTY_FUNCTION__.enc_unicode_to_utf8_one,@object # @__PRETTY_FUNCTION__.enc_unicode_to_utf8_one
.L__PRETTY_FUNCTION__.enc_unicode_to_utf8_one:
	.asciz	"int enc_unicode_to_utf8_one(unsigned long, unsigned char *)"
	.size	.L__PRETTY_FUNCTION__.enc_unicode_to_utf8_one, 60

	.type	.L.str.3,@object        # @.str.3
.L.str.3:
	.asciz	"pInput != NULL && Unic != NULL"
	.size	.L.str.3, 31

	.type	.L__PRETTY_FUNCTION__.enc_utf8_to_unicode_one,@object # @__PRETTY_FUNCTION__.enc_utf8_to_unicode_one
.L__PRETTY_FUNCTION__.enc_utf8_to_unicode_one:
	.asciz	"int enc_utf8_to_unicode_one(const unsigned char *, unsigned long *)"
	.size	.L__PRETTY_FUNCTION__.enc_utf8_to_unicode_one, 68

	.type	.L.str.4,@object        # @.str.4
.L.str.4:
	.asciz	"test_acsii():%c,%c,%c,%c,%s,\t%s\n"
	.size	.L.str.4, 33

	.type	.L.str.5,@object        # @.str.5
.L.str.5:
	.asciz	"abc"
	.size	.L.str.5, 4

	.type	.L.str.6,@object        # @.str.6
.L.str.6:
	.asciz	"test_utf8():%s, %s, %s,%lu\n"
	.size	.L.str.6, 28

	.type	helloxx,@object         # @helloxx
	.data
	.globl	helloxx
	.p2align	3
helloxx:
	.quad	.L.str
	.size	helloxx, 8

	.type	h,@object               # @h
	.globl	h
	.p2align	2
h:
	.long	20320                   # 0x4f60
	.size	h, 4

	.type	.L.str.7,@object        # @.str.7
	.section	.rodata.str4.4,"aMS",@progbits,4
	.p2align	2
.L.str.7:
	.long	22909                   # 0x597d
	.long	30340                   # 0x7684
	.long	0                       # 0x0
	.size	.L.str.7, 12

	.type	hello,@object           # @hello
	.data
	.globl	hello
	.p2align	3
hello:
	.quad	.L.str.7
	.size	hello, 8

	.type	hello1,@object          # @hello1
	.globl	hello1
	.p2align	4
hello1:
	.long	20320                   # 0x4f60
	.long	22909                   # 0x597d
	.long	10                      # 0xa
	.long	0                       # 0x0
	.size	hello1, 16

	.type	.L.str.8,@object        # @.str.8
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.8:
	.zero	1
	.size	.L.str.8, 1

	.type	.L.str.9,@object        # @.str.9
.L.str.9:
	.asciz	"Can't set the specified locale! Check LANG, LC_CTYPE, LC_ALL.\n"
	.size	.L.str.9, 63

	.type	.L.str.10,@object       # @.str.10
.L.str.10:
	.asciz	"test_wchar LC_CTYPE:%s\n"
	.size	.L.str.10, 24

	.type	.L.str.11,@object       # @.str.11
.L.str.11:
	.asciz	"test_wchar:%lc,%ls,%ls,%ls,%lu,%u\n"
	.size	.L.str.11, 35

	.type	.L.str.12,@object       # @.str.12
	.section	.rodata.str4.4,"aMS",@progbits,4
	.p2align	2
.L.str.12:
	.long	20320                   # 0x4f60
	.long	22909                   # 0x597d
	.long	10                      # 0xa
	.long	0                       # 0x0
	.size	.L.str.12, 16

	.type	.L.str.13,@object       # @.str.13
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.13:
	.asciz	"test_locale LC_ALL:%s\n"
	.size	.L.str.13, 23

	.type	.L.str.14,@object       # @.str.14
.L.str.14:
	.asciz	"test_locale LC_CTYPE:%s\n"
	.size	.L.str.14, 25

	.type	.L.str.15,@object       # @.str.15
.L.str.15:
	.asciz	"test_locale LC_TIME:%s\n"
	.size	.L.str.15, 24

	.type	.L.str.16,@object       # @.str.16
.L.str.16:
	.asciz	"test_unicodetoutf8:%s,%s\n"
	.size	.L.str.16, 26

	.type	.L.str.17,@object       # @.str.17
.L.str.17:
	.asciz	"test_utf8tounicode:%ls,%u\n"
	.size	.L.str.17, 27


	.ident	"clang version 6.0.0-1ubuntu2 (tags/RELEASE_600/final)"
	.section	".note.GNU-stack","",@progbits
