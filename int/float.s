	.file	"float.c"
	.text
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
	.globl	show_float
	.type	show_float, @function
show_float:
.LFB6:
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
.LFE6:
	.size	show_float, .-show_float
	.globl	show_double
	.type	show_double, @function
show_double:
.LFB7:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$16, %rsp
	movsd	%xmm0, -8(%rbp)
	leaq	-8(%rbp), %rax
	movl	$8, %esi
	movq	%rax, %rdi
	call	show_bytes
	nop
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE7:
	.size	show_double, .-show_double
	.section	.rodata
.LC1:
	.string	"test_float():"
	.align 8
.LC4:
	.string	"The max/min float data is %f,%e.\n"
.LC5:
	.string	"-11.75f:"
.LC8:
	.string	"3.2f:%.12f,"
.LC11:
	.string	"2147483616.0f:%f,"
.LC14:
	.string	"2147483392.0f:%f,"
.LC16:
	.string	"2147483424.0f:%f,"
.LC17:
	.string	"2147483456.0f:%f,"
.LC18:
	.string	"2147483584.0f:%f,"
.LC21:
	.string	"finf:"
.LC22:
	.string	"-finf:"
.LC25:
	.string	"-0.0f:"
.LC27:
	.string	"0.0f:"
.LC32:
	.string	"fdenorms:"
.LC33:
	.string	"-fdenorms:"
.LC35:
	.string	"fnan:"
.LC36:
	.string	"-fnan:"
	.align 8
.LC37:
	.string	"finf:%f,fninf:%f\nfzero:%f,fnzero:%f\nfnormal:%f,fnormal1:%.20f\nfdenorms:%.50f\nfndenorms:%.50f\nfnan:%f,fana1:%f,fana2:%f,finf0:%f\n"
.LC39:
	.string	"1.123E5 + 2.560E2 = %.3e, %e\n"
.LC41:
	.string	"1.123E5 + 2.500E2 = %.3e, %e\n"
.LC43:
	.string	"1.123E5 + 2.450E2 = %.3e, %e\n"
.LC45:
	.string	"4000000.0f +0.1f = %.20f\n"
.LC47:
	.string	"sum:%f\n"
.LC48:
	.string	"kana sum:%f\n"
.LC52:
	.string	"c == 0.75"
.LC53:
	.string	"0.5 + 0.25  != 0.75"
.LC56:
	.string	"c == 0.3"
.LC57:
	.string	"0.1 + 0.2  != 0.3"
.LC59:
	.string	"d == 0.0"
.LC60:
	.string	"0.3-0.2-0.1 != 0.0"
	.align 8
.LC63:
	.string	"0.1:%.20f\n0.2:%.20f\n0.3:%.20f\nc1:%.20f\nd:%.20f\n"
.LC66:
	.string	"fabs c1 == 0.3"
.LC68:
	.string	"fabs d == 0.0"
	.align 8
.LC72:
	.string	"big_float: %e, %e, %e, %e, %e\n"
	.align 8
.LC75:
	.string	"ii:%d,i2:%d,i3:%f,i4:%f,i5:%d,i6:%f,i7:%d,i8:%lld,i9:%d,i10:%f\n"
	.text
	.globl	test_float
	.type	test_float, @function
test_float:
.LFB8:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$192, %rsp
	leaq	.LC1(%rip), %rdi
	call	puts@PLT
	movsd	.LC2(%rip), %xmm0
	movq	.LC3(%rip), %rax
	movapd	%xmm0, %xmm1
	movq	%rax, -184(%rbp)
	movsd	-184(%rbp), %xmm0
	leaq	.LC4(%rip), %rdi
	movl	$2, %eax
	call	printf@PLT
	leaq	.LC5(%rip), %rdi
	movl	$0, %eax
	call	printf@PLT
	movss	.LC6(%rip), %xmm0
	call	show_float
	movq	.LC7(%rip), %rax
	movq	%rax, -184(%rbp)
	movsd	-184(%rbp), %xmm0
	leaq	.LC8(%rip), %rdi
	movl	$1, %eax
	call	printf@PLT
	movss	.LC9(%rip), %xmm0
	call	show_float
	movq	.LC10(%rip), %rax
	movq	%rax, -184(%rbp)
	movsd	-184(%rbp), %xmm0
	leaq	.LC11(%rip), %rdi
	movl	$1, %eax
	call	printf@PLT
	movss	.LC12(%rip), %xmm0
	call	show_float
	movq	.LC13(%rip), %rax
	movq	%rax, -184(%rbp)
	movsd	-184(%rbp), %xmm0
	leaq	.LC14(%rip), %rdi
	movl	$1, %eax
	call	printf@PLT
	movss	.LC15(%rip), %xmm0
	call	show_float
	movq	.LC13(%rip), %rax
	movq	%rax, -184(%rbp)
	movsd	-184(%rbp), %xmm0
	leaq	.LC16(%rip), %rdi
	movl	$1, %eax
	call	printf@PLT
	movss	.LC15(%rip), %xmm0
	call	show_float
	movq	.LC13(%rip), %rax
	movq	%rax, -184(%rbp)
	movsd	-184(%rbp), %xmm0
	leaq	.LC17(%rip), %rdi
	movl	$1, %eax
	call	printf@PLT
	movss	.LC15(%rip), %xmm0
	call	show_float
	movq	.LC10(%rip), %rax
	movq	%rax, -184(%rbp)
	movsd	-184(%rbp), %xmm0
	leaq	.LC18(%rip), %rdi
	movl	$1, %eax
	call	printf@PLT
	movss	.LC12(%rip), %xmm0
	call	show_float
	movss	.LC19(%rip), %xmm0
	movss	%xmm0, -152(%rbp)
	movss	.LC20(%rip), %xmm0
	movss	%xmm0, -148(%rbp)
	leaq	.LC21(%rip), %rdi
	movl	$0, %eax
	call	printf@PLT
	movl	-152(%rbp), %eax
	movl	%eax, -184(%rbp)
	movss	-184(%rbp), %xmm0
	call	show_float
	leaq	.LC22(%rip), %rdi
	movl	$0, %eax
	call	printf@PLT
	movl	-148(%rbp), %eax
	movl	%eax, -184(%rbp)
	movss	-184(%rbp), %xmm0
	call	show_float
	pxor	%xmm0, %xmm0
	movss	%xmm0, -144(%rbp)
	movss	-144(%rbp), %xmm1
	movss	.LC24(%rip), %xmm0
	xorps	%xmm1, %xmm0
	movss	%xmm0, -140(%rbp)
	leaq	.LC25(%rip), %rdi
	movl	$0, %eax
	call	printf@PLT
	movss	.LC26(%rip), %xmm0
	call	show_float
	leaq	.LC27(%rip), %rdi
	movl	$0, %eax
	call	printf@PLT
	pxor	%xmm0, %xmm0
	call	show_float
	movss	.LC28(%rip), %xmm0
	movss	%xmm0, -136(%rbp)
	movss	.LC29(%rip), %xmm0
	movss	%xmm0, -132(%rbp)
	movss	.LC30(%rip), %xmm0
	movss	%xmm0, -128(%rbp)
	movss	.LC31(%rip), %xmm0
	movss	%xmm0, -124(%rbp)
	leaq	.LC32(%rip), %rdi
	movl	$0, %eax
	call	printf@PLT
	movl	-128(%rbp), %eax
	movl	%eax, -184(%rbp)
	movss	-184(%rbp), %xmm0
	call	show_float
	leaq	.LC33(%rip), %rdi
	movl	$0, %eax
	call	printf@PLT
	movl	-124(%rbp), %eax
	movl	%eax, -184(%rbp)
	movss	-184(%rbp), %xmm0
	call	show_float
	movss	-144(%rbp), %xmm0
	divss	-144(%rbp), %xmm0
	movss	%xmm0, -120(%rbp)
	movss	-120(%rbp), %xmm1
	movss	.LC24(%rip), %xmm0
	xorps	%xmm1, %xmm0
	movss	%xmm0, -116(%rbp)
	movss	-120(%rbp), %xmm1
	movss	.LC34(%rip), %xmm0
	addss	%xmm1, %xmm0
	movss	%xmm0, -112(%rbp)
	leaq	.LC35(%rip), %rdi
	movl	$0, %eax
	call	printf@PLT
	movl	-120(%rbp), %eax
	movl	%eax, -184(%rbp)
	movss	-184(%rbp), %xmm0
	call	show_float
	leaq	.LC36(%rip), %rdi
	movl	$0, %eax
	call	printf@PLT
	movl	-116(%rbp), %eax
	movl	%eax, -184(%rbp)
	movss	-184(%rbp), %xmm0
	call	show_float
	movss	-136(%rbp), %xmm0
	divss	-144(%rbp), %xmm0
	movss	%xmm0, -108(%rbp)
	cvtss2sd	-108(%rbp), %xmm3
	cvtss2sd	-112(%rbp), %xmm2
	cvtss2sd	-116(%rbp), %xmm1
	cvtss2sd	-120(%rbp), %xmm0
	cvtss2sd	-124(%rbp), %xmm7
	cvtss2sd	-128(%rbp), %xmm6
	cvtss2sd	-132(%rbp), %xmm5
	cvtss2sd	-136(%rbp), %xmm4
	cvtss2sd	-140(%rbp), %xmm11
	cvtss2sd	-144(%rbp), %xmm10
	cvtss2sd	-148(%rbp), %xmm9
	cvtss2sd	-152(%rbp), %xmm8
	leaq	-8(%rsp), %rsp
	movsd	%xmm3, (%rsp)
	leaq	-8(%rsp), %rsp
	movsd	%xmm2, (%rsp)
	leaq	-8(%rsp), %rsp
	movsd	%xmm1, (%rsp)
	leaq	-8(%rsp), %rsp
	movsd	%xmm0, (%rsp)
	movapd	%xmm11, %xmm3
	movapd	%xmm10, %xmm2
	movapd	%xmm9, %xmm1
	movapd	%xmm8, %xmm0
	leaq	.LC37(%rip), %rdi
	movl	$8, %eax
	call	printf@PLT
	addq	$32, %rsp
	movsd	.LC38(%rip), %xmm0
	movq	.LC38(%rip), %rax
	movapd	%xmm0, %xmm1
	movq	%rax, -184(%rbp)
	movsd	-184(%rbp), %xmm0
	leaq	.LC39(%rip), %rdi
	movl	$2, %eax
	call	printf@PLT
	movsd	.LC40(%rip), %xmm0
	movq	.LC40(%rip), %rax
	movapd	%xmm0, %xmm1
	movq	%rax, -184(%rbp)
	movsd	-184(%rbp), %xmm0
	leaq	.LC41(%rip), %rdi
	movl	$2, %eax
	call	printf@PLT
	movsd	.LC42(%rip), %xmm0
	movq	.LC42(%rip), %rax
	movapd	%xmm0, %xmm1
	movq	%rax, -184(%rbp)
	movsd	-184(%rbp), %xmm0
	leaq	.LC43(%rip), %rdi
	movl	$2, %eax
	call	printf@PLT
	movq	.LC44(%rip), %rax
	movq	%rax, -184(%rbp)
	movsd	-184(%rbp), %xmm0
	leaq	.LC45(%rip), %rdi
	movl	$1, %eax
	call	printf@PLT
	pxor	%xmm0, %xmm0
	movss	%xmm0, -168(%rbp)
	movl	$0, -164(%rbp)
	jmp	.L7
.L8:
	movss	-168(%rbp), %xmm1
	movss	.LC46(%rip), %xmm0
	addss	%xmm1, %xmm0
	movss	%xmm0, -168(%rbp)
	addl	$1, -164(%rbp)
.L7:
	cmpl	$4999999, -164(%rbp)
	jle	.L8
	cvtss2sd	-168(%rbp), %xmm0
	leaq	.LC47(%rip), %rdi
	movl	$1, %eax
	call	printf@PLT
	pxor	%xmm0, %xmm0
	movss	%xmm0, -168(%rbp)
	pxor	%xmm0, %xmm0
	movss	%xmm0, -160(%rbp)
	movl	$0, -156(%rbp)
	jmp	.L9
.L10:
	movss	.LC46(%rip), %xmm0
	subss	-160(%rbp), %xmm0
	movss	%xmm0, -56(%rbp)
	movss	-168(%rbp), %xmm0
	addss	-56(%rbp), %xmm0
	movss	%xmm0, -52(%rbp)
	movss	-52(%rbp), %xmm0
	subss	-168(%rbp), %xmm0
	subss	-56(%rbp), %xmm0
	movss	%xmm0, -160(%rbp)
	movss	-52(%rbp), %xmm0
	movss	%xmm0, -168(%rbp)
	addl	$1, -156(%rbp)
.L9:
	cmpl	$4999999, -156(%rbp)
	jle	.L10
	cvtss2sd	-168(%rbp), %xmm0
	leaq	.LC48(%rip), %rdi
	movl	$1, %eax
	call	printf@PLT
	movss	.LC49(%rip), %xmm0
	movss	%xmm0, -104(%rbp)
	movss	.LC50(%rip), %xmm0
	movss	%xmm0, -100(%rbp)
	movss	-104(%rbp), %xmm0
	addss	-100(%rbp), %xmm0
	movss	%xmm0, -96(%rbp)
	movss	-96(%rbp), %xmm0
	ucomiss	.LC51(%rip), %xmm0
	jp	.L11
	movss	-96(%rbp), %xmm0
	ucomiss	.LC51(%rip), %xmm0
	jne	.L11
	leaq	.LC52(%rip), %rdi
	call	puts@PLT
	jmp	.L13
.L11:
	leaq	.LC53(%rip), %rdi
	call	puts@PLT
.L13:
	movss	.LC46(%rip), %xmm0
	movss	%xmm0, -104(%rbp)
	movss	.LC54(%rip), %xmm0
	movss	%xmm0, -100(%rbp)
	movss	-104(%rbp), %xmm0
	addss	-100(%rbp), %xmm0
	movss	%xmm0, -96(%rbp)
	cvtss2sd	-96(%rbp), %xmm0
	ucomisd	.LC55(%rip), %xmm0
	jp	.L14
	ucomisd	.LC55(%rip), %xmm0
	jne	.L14
	leaq	.LC56(%rip), %rdi
	call	puts@PLT
	jmp	.L16
.L14:
	leaq	.LC57(%rip), %rdi
	call	puts@PLT
.L16:
	movss	.LC58(%rip), %xmm0
	movss	%xmm0, -92(%rbp)
	pxor	%xmm0, %xmm0
	ucomiss	-92(%rbp), %xmm0
	jp	.L17
	pxor	%xmm0, %xmm0
	ucomiss	-92(%rbp), %xmm0
	jne	.L17
	leaq	.LC59(%rip), %rdi
	call	puts@PLT
	jmp	.L19
.L17:
	leaq	.LC60(%rip), %rdi
	call	puts@PLT
.L19:
	cvtss2sd	-92(%rbp), %xmm1
	cvtss2sd	-96(%rbp), %xmm0
	movsd	.LC55(%rip), %xmm2
	movsd	.LC61(%rip), %xmm5
	movq	.LC62(%rip), %rax
	movapd	%xmm1, %xmm4
	movapd	%xmm0, %xmm3
	movapd	%xmm5, %xmm1
	movq	%rax, -184(%rbp)
	movsd	-184(%rbp), %xmm0
	leaq	.LC63(%rip), %rdi
	movl	$5, %eax
	call	printf@PLT
	cvtss2sd	-96(%rbp), %xmm0
	movsd	.LC55(%rip), %xmm1
	subsd	%xmm1, %xmm0
	movq	.LC64(%rip), %xmm1
	andpd	%xmm1, %xmm0
	movsd	.LC65(%rip), %xmm1
	ucomisd	%xmm0, %xmm1
	jbe	.L20
	leaq	.LC66(%rip), %rdi
	call	puts@PLT
.L20:
	movss	-92(%rbp), %xmm1
	movss	.LC67(%rip), %xmm0
	andps	%xmm1, %xmm0
	cvtss2sd	%xmm0, %xmm0
	movsd	.LC65(%rip), %xmm1
	ucomisd	%xmm0, %xmm1
	jbe	.L22
	leaq	.LC68(%rip), %rdi
	call	puts@PLT
.L22:
	movss	.LC69(%rip), %xmm0
	movss	%xmm0, -88(%rbp)
	movss	-88(%rbp), %xmm1
	movss	.LC70(%rip), %xmm0
	mulss	%xmm1, %xmm0
	movss	%xmm0, -84(%rbp)
	movss	-88(%rbp), %xmm1
	movss	.LC70(%rip), %xmm0
	mulss	%xmm1, %xmm0
	cvtss2sd	%xmm0, %xmm0
	movsd	%xmm0, -48(%rbp)
	cvtss2sd	-88(%rbp), %xmm0
	movsd	.LC71(%rip), %xmm1
	mulsd	%xmm1, %xmm0
	movsd	%xmm0, -40(%rbp)
	cvtsd2ss	-40(%rbp), %xmm6
	movss	%xmm6, -80(%rbp)
	cvtss2sd	-80(%rbp), %xmm2
	cvtss2sd	-84(%rbp), %xmm5
	movss	-88(%rbp), %xmm1
	movss	.LC70(%rip), %xmm0
	mulss	%xmm1, %xmm0
	cvtss2sd	%xmm0, %xmm0
	movsd	-40(%rbp), %xmm3
	movsd	-48(%rbp), %xmm1
	movapd	%xmm2, %xmm4
	movapd	%xmm1, %xmm2
	movapd	%xmm5, %xmm1
	leaq	.LC72(%rip), %rdi
	movl	$5, %eax
	call	printf@PLT
	movw	$-1, -170(%rbp)
	movzwl	-170(%rbp), %eax
	movb	%al, -171(%rbp)
	movzwl	-170(%rbp), %eax
	movl	%eax, -76(%rbp)
	cvtsi2sd	-76(%rbp), %xmm0
	movsd	%xmm0, -32(%rbp)
	movsd	.LC73(%rip), %xmm0
	movsd	%xmm0, -24(%rbp)
	movsd	-24(%rbp), %xmm0
	cvttsd2si	%xmm0, %eax
	movl	%eax, -72(%rbp)
	movsd	.LC74(%rip), %xmm0
	movsd	%xmm0, -16(%rbp)
	movsd	-16(%rbp), %xmm0
	cvttsd2si	%xmm0, %eax
	movl	%eax, -68(%rbp)
	movsd	-16(%rbp), %xmm0
	cvttsd2siq	%xmm0, %rax
	movq	%rax, -8(%rbp)
	movl	$2147483616, -64(%rbp)
	cvtsi2ss	-64(%rbp), %xmm0
	movss	%xmm0, -60(%rbp)
	movl	-60(%rbp), %eax
	movl	%eax, -184(%rbp)
	movss	-184(%rbp), %xmm0
	call	show_float
	cvtss2sd	-60(%rbp), %xmm0
	movzbl	-171(%rbp), %eax
	movq	-8(%rbp), %r9
	movl	-68(%rbp), %r8d
	movsd	-16(%rbp), %xmm2
	movl	-72(%rbp), %ecx
	movsd	-24(%rbp), %xmm1
	movq	-32(%rbp), %rsi
	movl	-76(%rbp), %edx
	subq	$8, %rsp
	movl	-64(%rbp), %edi
	pushq	%rdi
	movapd	%xmm0, %xmm3
	movq	%rsi, -184(%rbp)
	movsd	-184(%rbp), %xmm0
	movl	%eax, %esi
	leaq	.LC75(%rip), %rdi
	movl	$4, %eax
	call	printf@PLT
	addq	$16, %rsp
	nop
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE8:
	.size	test_float, .-test_float
	.globl	float2
	.type	float2, @function
float2:
.LFB9:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	movl	%edi, -4(%rbp)
	cvtsi2sd	-4(%rbp), %xmm0
	movsd	.LC76(%rip), %xmm1
	divsd	%xmm0, %xmm1
	movapd	%xmm1, %xmm0
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE9:
	.size	float2, .-float2
	.section	.rodata
.LC77:
	.string	"a:%.50f,b:%.50f\n"
.LC78:
	.string	"%f,%f\n"
	.text
	.globl	test_float1
	.type	test_float1, @function
test_float1:
.LFB10:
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
	movl	$10, %edi
	call	float2
	movq	%xmm0, %rax
	movq	%rax, -32(%rbp)
	movl	$10, %edi
	call	float2
	movq	%xmm0, %rax
	movq	%rax, -24(%rbp)
	movsd	-24(%rbp), %xmm0
	movq	-32(%rbp), %rax
	movapd	%xmm0, %xmm1
	movq	%rax, -56(%rbp)
	movsd	-56(%rbp), %xmm0
	leaq	.LC77(%rip), %rdi
	movl	$2, %eax
	call	printf@PLT
	movl	$10, -36(%rbp)
	leaq	-36(%rbp), %rax
	movq	%rax, -16(%rbp)
	movl	-36(%rbp), %eax
	cvtsi2sd	%eax, %xmm0
	movq	-16(%rbp), %rax
	movq	(%rax), %rax
	movapd	%xmm0, %xmm1
	movq	%rax, -56(%rbp)
	movsd	-56(%rbp), %xmm0
	leaq	.LC78(%rip), %rdi
	movl	$2, %eax
	call	printf@PLT
	nop
	movq	-8(%rbp), %rax
	xorq	%fs:40, %rax
	je	.L32
	call	__stack_chk_fail@PLT
.L32:
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE10:
	.size	test_float1, .-test_float1
	.section	.rodata
	.align 8
.LC81:
	.string	"1.0 / 3.0 display 6 decimal places\357\274\232"
	.align 8
.LC82:
	.string	"f_value = %.6f\nd_value = %.6lf\n"
	.align 8
.LC83:
	.string	"\n1.0 / 3.0 display 12 decimal places\357\274\232"
	.align 8
.LC84:
	.string	"f_value = %.12f\nd_value = %.12lf\n"
	.align 8
.LC85:
	.string	"\n1.0 / 3.0 display 16 decimal places\357\274\232"
	.align 8
.LC86:
	.string	"f_value = %.16f\nd_value = %.16lf\n"
	.align 8
.LC87:
	.string	"\nfloat and double maximum significant digits:"
.LC88:
	.string	"FLT_DIG = %d, DBL_DIG = %d\n"
	.text
	.globl	test_float2
	.type	test_float2, @function
test_float2:
.LFB11:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$16, %rsp
	movss	.LC79(%rip), %xmm0
	movss	%xmm0, -12(%rbp)
	movsd	.LC80(%rip), %xmm0
	movsd	%xmm0, -8(%rbp)
	leaq	.LC81(%rip), %rdi
	call	puts@PLT
	cvtss2sd	-12(%rbp), %xmm0
	movsd	-8(%rbp), %xmm1
	leaq	.LC82(%rip), %rdi
	movl	$2, %eax
	call	printf@PLT
	leaq	.LC83(%rip), %rdi
	call	puts@PLT
	cvtss2sd	-12(%rbp), %xmm0
	movsd	-8(%rbp), %xmm1
	leaq	.LC84(%rip), %rdi
	movl	$2, %eax
	call	printf@PLT
	leaq	.LC85(%rip), %rdi
	call	puts@PLT
	cvtss2sd	-12(%rbp), %xmm0
	movsd	-8(%rbp), %xmm1
	leaq	.LC86(%rip), %rdi
	movl	$2, %eax
	call	printf@PLT
	leaq	.LC87(%rip), %rdi
	call	puts@PLT
	movl	$15, %edx
	movl	$6, %esi
	leaq	.LC88(%rip), %rdi
	movl	$0, %eax
	call	printf@PLT
	movl	$0, %eax
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE11:
	.size	test_float2, .-test_float2
	.globl	test_float3
	.type	test_float3, @function
test_float3:
.LFB12:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$32, %rsp
	movss	.LC69(%rip), %xmm0
	movss	%xmm0, -28(%rbp)
	movss	-28(%rbp), %xmm1
	movss	.LC70(%rip), %xmm0
	mulss	%xmm1, %xmm0
	movss	%xmm0, -24(%rbp)
	movss	-28(%rbp), %xmm1
	movss	.LC70(%rip), %xmm0
	mulss	%xmm1, %xmm0
	cvtss2sd	%xmm0, %xmm0
	movsd	%xmm0, -16(%rbp)
	cvtss2sd	-28(%rbp), %xmm0
	movsd	.LC71(%rip), %xmm1
	mulsd	%xmm1, %xmm0
	movsd	%xmm0, -8(%rbp)
	cvtsd2ss	-8(%rbp), %xmm6
	movss	%xmm6, -20(%rbp)
	cvtss2sd	-20(%rbp), %xmm2
	cvtss2sd	-24(%rbp), %xmm5
	movss	-28(%rbp), %xmm1
	movss	.LC70(%rip), %xmm0
	mulss	%xmm1, %xmm0
	cvtss2sd	%xmm0, %xmm0
	movsd	-8(%rbp), %xmm3
	movsd	-16(%rbp), %xmm1
	movapd	%xmm2, %xmm4
	movapd	%xmm1, %xmm2
	movapd	%xmm5, %xmm1
	leaq	.LC72(%rip), %rdi
	movl	$5, %eax
	call	printf@PLT
	nop
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE12:
	.size	test_float3, .-test_float3
	.globl	float_mov
	.type	float_mov, @function
float_mov:
.LFB13:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	movss	%xmm0, -20(%rbp)
	movq	%rdi, -32(%rbp)
	movq	%rsi, -40(%rbp)
	movq	-32(%rbp), %rax
	movss	(%rax), %xmm0
	movss	%xmm0, -4(%rbp)
	movq	-40(%rbp), %rax
	movss	-20(%rbp), %xmm0
	movss	%xmm0, (%rax)
	movss	-4(%rbp), %xmm0
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE13:
	.size	float_mov, .-float_mov
	.globl	float_cvt
	.type	float_cvt, @function
float_cvt:
.LFB14:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	movl	%edi, -36(%rbp)
	movq	%rsi, -48(%rbp)
	movq	%rdx, -56(%rbp)
	movq	%rcx, -64(%rbp)
	movq	-48(%rbp), %rax
	movss	(%rax), %xmm0
	movss	%xmm0, -24(%rbp)
	movq	-56(%rbp), %rax
	movsd	(%rax), %xmm0
	movsd	%xmm0, -16(%rbp)
	movq	-64(%rbp), %rax
	movq	(%rax), %rax
	movq	%rax, -8(%rbp)
	cvtsd2ss	-16(%rbp), %xmm1
	movss	%xmm1, -20(%rbp)
	movsd	-16(%rbp), %xmm0
	cvttsd2siq	%xmm0, %rdx
	movq	-64(%rbp), %rax
	movq	%rdx, (%rax)
	cvtsi2ss	-36(%rbp), %xmm0
	movq	-48(%rbp), %rax
	movss	%xmm0, (%rax)
	cvtsi2sdq	-8(%rbp), %xmm0
	movq	-56(%rbp), %rax
	movsd	%xmm0, (%rax)
	cvtss2sd	-24(%rbp), %xmm0
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE14:
	.size	float_cvt, .-float_cvt
	.globl	funct
	.type	funct, @function
funct:
.LFB15:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	movsd	%xmm0, -8(%rbp)
	movss	%xmm1, -12(%rbp)
	movsd	%xmm2, -24(%rbp)
	movl	%edi, -16(%rbp)
	cvtss2sd	-12(%rbp), %xmm0
	mulsd	-8(%rbp), %xmm0
	cvtsi2sd	-16(%rbp), %xmm1
	movsd	-24(%rbp), %xmm2
	divsd	%xmm1, %xmm2
	movapd	%xmm2, %xmm1
	subsd	%xmm1, %xmm0
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE15:
	.size	funct, .-funct
	.globl	find_range
	.type	find_range, @function
find_range:
.LFB16:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	movss	%xmm0, -20(%rbp)
	pxor	%xmm0, %xmm0
	ucomiss	-20(%rbp), %xmm0
	jbe	.L54
	movl	$0, -4(%rbp)
	jmp	.L45
.L54:
	pxor	%xmm0, %xmm0
	ucomiss	-20(%rbp), %xmm0
	jp	.L46
	pxor	%xmm0, %xmm0
	ucomiss	-20(%rbp), %xmm0
	jne	.L46
	movl	$1, -4(%rbp)
	jmp	.L45
.L46:
	movss	-20(%rbp), %xmm0
	pxor	%xmm1, %xmm1
	ucomiss	%xmm1, %xmm0
	jbe	.L55
	movl	$2, -4(%rbp)
	jmp	.L45
.L55:
	movl	$3, -4(%rbp)
.L45:
	movl	-4(%rbp), %eax
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE16:
	.size	find_range, .-find_range
	.globl	circum
	.type	circum, @function
circum:
.LFB17:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	movsd	%xmm0, -8(%rbp)
	movsd	-8(%rbp), %xmm1
	movsd	.LC89(%rip), %xmm0
	mulsd	%xmm1, %xmm0
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE17:
	.size	circum, .-circum
	.globl	area
	.type	area, @function
area:
.LFB18:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	movsd	%xmm0, -8(%rbp)
	movsd	-8(%rbp), %xmm1
	movsd	.LC90(%rip), %xmm0
	mulsd	%xmm1, %xmm0
	mulsd	-8(%rbp), %xmm0
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE18:
	.size	area, .-area
	.globl	cel2fahr
	.type	cel2fahr, @function
cel2fahr:
.LFB19:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	movsd	%xmm0, -8(%rbp)
	movsd	-8(%rbp), %xmm1
	movsd	.LC91(%rip), %xmm0
	mulsd	%xmm1, %xmm0
	movsd	.LC92(%rip), %xmm1
	addsd	%xmm1, %xmm0
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE19:
	.size	cel2fahr, .-cel2fahr
	.section	.rodata
.LC95:
	.string	"tmp:%f\n"
.LC96:
	.string	"range:%d\n"
	.text
	.globl	test_sse
	.type	test_sse, @function
test_sse:
.LFB20:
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
	movss	.LC93(%rip), %xmm0
	movss	%xmm0, -24(%rbp)
	pxor	%xmm0, %xmm0
	movss	%xmm0, -20(%rbp)
	leaq	-20(%rbp), %rdx
	leaq	-24(%rbp), %rax
	movq	%rdx, %rsi
	movq	%rax, %rdi
	movss	.LC94(%rip), %xmm0
	call	float_mov
	movd	%xmm0, %eax
	movl	%eax, -16(%rbp)
	cvtss2sd	-16(%rbp), %xmm0
	leaq	.LC95(%rip), %rdi
	movl	$1, %eax
	call	printf@PLT
	pxor	%xmm0, %xmm0
	pxor	%xmm1, %xmm1
	divss	%xmm1, %xmm0
	call	find_range
	movl	%eax, -12(%rbp)
	movl	-12(%rbp), %eax
	movl	%eax, %esi
	leaq	.LC96(%rip), %rdi
	movl	$0, %eax
	call	printf@PLT
	nop
	movq	-8(%rbp), %rax
	xorq	%fs:40, %rax
	je	.L63
	call	__stack_chk_fail@PLT
.L63:
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE20:
	.size	test_sse, .-test_sse
	.globl	main
	.type	main, @function
main:
.LFB21:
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
	call	test_float
	movl	$0, %eax
	call	test_float1
	movl	$0, %eax
	call	test_float2
	movl	$0, %eax
	call	test_float3
	movl	$0, %eax
	call	test_sse
	movl	$0, %eax
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE21:
	.size	main, .-main
	.section	.rodata
	.align 8
.LC2:
	.long	0
	.long	940572672
	.align 8
.LC3:
	.long	3758096384
	.long	1206910975
	.align 4
.LC6:
	.long	3241934848
	.align 8
.LC7:
	.long	2684354560
	.long	1074370969
	.align 4
.LC9:
	.long	1078774989
	.align 8
.LC10:
	.long	0
	.long	1105199104
	.align 4
.LC12:
	.long	1325400064
	.align 8
.LC13:
	.long	3221225472
	.long	1105199103
	.align 4
.LC15:
	.long	1325400062
	.align 4
.LC19:
	.long	2139095040
	.align 4
.LC20:
	.long	4286578688
	.align 16
.LC24:
	.long	2147483648
	.long	0
	.long	0
	.long	0
	.align 4
.LC26:
	.long	2147483648
	.align 4
.LC28:
	.long	1086324736
	.align 4
.LC29:
	.long	3184315597
	.align 4
.LC30:
	.long	71362
	.align 4
.LC31:
	.long	2147555010
	.align 4
.LC34:
	.long	1073741824
	.align 8
.LC38:
	.long	0
	.long	1090222784
	.align 8
.LC40:
	.long	0
	.long	1090222688
	.align 8
.LC42:
	.long	0
	.long	1090222608
	.align 8
.LC44:
	.long	0
	.long	1095664768
	.align 4
.LC46:
	.long	1036831949
	.align 4
.LC49:
	.long	1056964608
	.align 4
.LC50:
	.long	1048576000
	.align 4
.LC51:
	.long	1061158912
	.align 4
.LC54:
	.long	1045220557
	.align 8
.LC55:
	.long	858993459
	.long	1070805811
	.align 4
.LC58:
	.long	2751463424
	.align 8
.LC61:
	.long	2576980378
	.long	1070176665
	.align 8
.LC62:
	.long	2576980378
	.long	1069128089
	.align 16
.LC64:
	.long	4294967295
	.long	2147483647
	.long	0
	.long	0
	.align 8
.LC65:
	.long	2596056904
	.long	1048238066
	.align 16
.LC67:
	.long	2147483647
	.long	0
	.long	0
	.long	0
	.align 4
.LC69:
	.long	2139081118
	.align 4
.LC70:
	.long	1092616192
	.align 8
.LC71:
	.long	0
	.long	1076101120
	.align 8
.LC73:
	.long	3435973837
	.long	1079012556
	.align 8
.LC74:
	.long	2684249702
	.long	1106491820
	.align 8
.LC76:
	.long	0
	.long	1072693248
	.align 4
.LC79:
	.long	1051372203
	.align 8
.LC80:
	.long	1431655765
	.long	1070945621
	.align 8
.LC89:
	.long	1413754136
	.long	1075388923
	.align 8
.LC90:
	.long	1413754136
	.long	1074340347
	.align 8
.LC91:
	.long	3435973837
	.long	1073532108
	.align 8
.LC92:
	.long	0
	.long	1077936128
	.align 4
.LC93:
	.long	1067030938
	.align 4
.LC94:
	.long	1065353216
	.ident	"GCC: (Ubuntu 7.5.0-3ubuntu1~18.04) 7.5.0"
	.section	.note.GNU-stack,"",@progbits
