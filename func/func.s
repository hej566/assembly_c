	.file	"func.c"
	.text
	.globl	hour
	.data
	.align 4
	.type	hour, @object
	.size	hour, 4
hour:
	.long	23
	.globl	hour1
	.bss
	.align 4
	.type	hour1, @object
	.size	hour1, 4
hour1:
	.zero	4
	.data
	.align 4
	.type	time, @object
	.size	time, 4
time:
	.long	3
	.local	timexx
	.comm	timexx,4,4
	.text
	.globl	func_test
	.type	func_test, @function
func_test:
.LFB0:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	movl	-12(%rbp), %eax
	movl	%eax, -8(%rbp)
	movl	$2, -4(%rbp)
	movl	time3.1(%rip), %eax
	movl	%eax, -8(%rbp)
	movl	time3.1(%rip), %eax
	addl	$1, %eax
	movl	%eax, time3.1(%rip)
	movl	-4(%rbp), %eax
	movl	%eax, -12(%rbp)
	addl	$1, -4(%rbp)
	nop
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE0:
	.size	func_test, .-func_test
	.globl	func_if
	.type	func_if, @function
func_if:
.LFB1:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	movl	%edi, -4(%rbp)
	movl	%esi, -8(%rbp)
	movl	-4(%rbp), %eax
	cmpl	-8(%rbp), %eax
	jne	.L3
	movl	-4(%rbp), %eax
	jmp	.L4
.L3:
	movl	-8(%rbp), %eax
.L4:
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE1:
	.size	func_if, .-func_if
	.globl	func_for
	.type	func_for, @function
func_for:
.LFB2:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	movl	%edi, -20(%rbp)
	movl	%esi, -24(%rbp)
	movl	$0, -4(%rbp)
	jmp	.L6
.L7:
	addl	$1, -24(%rbp)
	addl	$1, -4(%rbp)
.L6:
	movl	-4(%rbp), %eax
	cmpl	-20(%rbp), %eax
	jl	.L7
	jmp	.L8
.L9:
	addl	$1, -24(%rbp)
	subl	$1, -20(%rbp)
.L8:
	cmpl	$0, -20(%rbp)
	jg	.L9
	movl	-24(%rbp), %eax
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE2:
	.size	func_for, .-func_for
	.globl	func_switch
	.type	func_switch, @function
func_switch:
.LFB3:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	movl	%edi, -20(%rbp)
	movl	%esi, -24(%rbp)
	movl	%edx, -28(%rbp)
	cmpl	$10, -20(%rbp)
	je	.L12
	cmpl	$15, -20(%rbp)
	jne	.L13
	movl	$15, -4(%rbp)
	jmp	.L14
.L12:
	movl	$10, -4(%rbp)
	jmp	.L14
.L13:
	movl	$112, -4(%rbp)
.L14:
	movl	-4(%rbp), %eax
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE3:
	.size	func_switch, .-func_switch
	.globl	func_operator
	.type	func_operator, @function
func_operator:
.LFB4:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	movl	$65280, -28(%rbp)
	movl	$305419896, -24(%rbp)
	movl	-24(%rbp), %edx
	movl	-20(%rbp), %eax
	addl	%edx, %eax
	movl	%eax, -16(%rbp)
	movl	-20(%rbp), %eax
	imull	-24(%rbp), %eax
	movl	%eax, -20(%rbp)
	movl	-24(%rbp), %eax
	cltd
	idivl	-20(%rbp)
	movl	%eax, -16(%rbp)
	movl	-24(%rbp), %eax
	andl	-28(%rbp), %eax
	sarl	$8, %eax
	movl	%eax, -20(%rbp)
	movl	-28(%rbp), %eax
	notl	%eax
	andl	-24(%rbp), %eax
	movl	%eax, -20(%rbp)
	movl	-24(%rbp), %eax
	orl	-28(%rbp), %eax
	movl	%eax, -20(%rbp)
	movl	-24(%rbp), %eax
	xorl	-28(%rbp), %eax
	movl	%eax, -20(%rbp)
	movl	-24(%rbp), %eax
	andl	$-16777216, %eax
	movl	%eax, -20(%rbp)
	movl	-24(%rbp), %eax
	movl	%eax, -12(%rbp)
	movl	-20(%rbp), %eax
	movl	%eax, -24(%rbp)
	movl	-12(%rbp), %eax
	movl	%eax, -20(%rbp)
	movl	-20(%rbp), %eax
	xorl	%eax, -24(%rbp)
	movl	-24(%rbp), %eax
	xorl	%eax, -20(%rbp)
	movl	-20(%rbp), %eax
	xorl	%eax, -24(%rbp)
	movl	-24(%rbp), %eax
	imull	-20(%rbp), %eax
	movl	%eax, %ecx
	movl	-24(%rbp), %eax
	cltd
	idivl	-20(%rbp)
	movl	%eax, %esi
	movl	-24(%rbp), %edx
	movl	-20(%rbp), %eax
	addl	%edx, %eax
	imull	%esi, %eax
	addl	%ecx, %eax
	movl	%eax, -16(%rbp)
	movl	-24(%rbp), %eax
	cmpl	-20(%rbp), %eax
	je	.L17
	movl	-16(%rbp), %eax
	cmpl	-8(%rbp), %eax
	jne	.L18
.L17:
	movl	-24(%rbp), %eax
	cmpl	-16(%rbp), %eax
	je	.L19
.L18:
	movl	$1, %eax
	jmp	.L20
.L19:
	movl	$0, %eax
.L20:
	movl	%eax, -8(%rbp)
	movl	-24(%rbp), %eax
	imull	-20(%rbp), %eax
	movl	%eax, %edx
	shrl	$31, %edx
	addl	%edx, %eax
	sarl	%eax
	movl	%eax, -4(%rbp)
	nop
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE4:
	.size	func_operator, .-func_operator
	.globl	func_stm
	.type	func_stm, @function
func_stm:
.LFB5:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$24, %rsp
	movl	%edi, -20(%rbp)
	movl	$7, -12(%rbp)
	movl	-12(%rbp), %eax
	addl	$2, %eax
	movl	%eax, -8(%rbp)
	movl	-20(%rbp), %eax
	movl	%eax, -4(%rbp)
	movl	-12(%rbp), %eax
	imull	-8(%rbp), %eax
	movl	%eax, %ecx
	movl	-12(%rbp), %eax
	cltd
	idivl	-8(%rbp)
	addl	%eax, %ecx
	movl	-12(%rbp), %edx
	movl	-8(%rbp), %eax
	addl	%edx, %eax
	addl	%ecx, %eax
	movl	%eax, -4(%rbp)
	movl	-12(%rbp), %eax
	cltd
	idivl	-8(%rbp)
	movl	%eax, -4(%rbp)
	addl	$1, -12(%rbp)
	subl	$1, -12(%rbp)
	movl	-8(%rbp), %edx
	movl	-12(%rbp), %eax
	movl	%edx, %esi
	movl	%eax, %edi
	call	func_if
	movl	%eax, -4(%rbp)
	movl	-4(%rbp), %edx
	movl	-8(%rbp), %ecx
	movl	-12(%rbp), %eax
	movl	%ecx, %esi
	movl	%eax, %edi
	call	func_switch
	movl	%eax, -4(%rbp)
	movl	$0, %eax
	call	func_operator
	movl	$0, %eax
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE5:
	.size	func_stm, .-func_stm
	.globl	func_test1
	.type	func_test1, @function
func_test1:
.LFB6:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	movl	%edi, -20(%rbp)
	movl	%esi, -24(%rbp)
	movl	%edx, -28(%rbp)
	movl	-20(%rbp), %edx
	movl	-24(%rbp), %eax
	addl	%eax, %edx
	movl	-28(%rbp), %eax
	addl	%edx, %eax
	movl	%eax, -12(%rbp)
	movl	-20(%rbp), %eax
	movl	%eax, -8(%rbp)
	movl	$2, -4(%rbp)
	movl	-12(%rbp), %eax
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE6:
	.size	func_test1, .-func_test1
	.globl	func_test3
	.type	func_test3, @function
func_test3:
.LFB7:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	movl	%edi, -20(%rbp)
	movl	%esi, -24(%rbp)
	movl	%edx, -28(%rbp)
	movl	%ecx, -32(%rbp)
	movl	%r8d, -36(%rbp)
	movl	%r9d, -40(%rbp)
	movl	-20(%rbp), %edx
	movl	-24(%rbp), %eax
	addl	%eax, %edx
	movl	-28(%rbp), %eax
	addl	%edx, %eax
	movl	%eax, -12(%rbp)
	movl	-20(%rbp), %eax
	movl	%eax, -8(%rbp)
	movl	32(%rbp), %eax
	movl	%eax, -4(%rbp)
	movl	-12(%rbp), %eax
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE7:
	.size	func_test3, .-func_test3
	.globl	func_sum
	.type	func_sum, @function
func_sum:
.LFB8:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$32, %rsp
	movl	%edi, -20(%rbp)
	cmpl	$0, -20(%rbp)
	jg	.L28
	movl	$0, -4(%rbp)
	jmp	.L29
.L28:
	movl	-20(%rbp), %eax
	subl	$1, %eax
	movl	%eax, %edi
	call	func_sum
	movl	-20(%rbp), %edx
	addl	%edx, %eax
	movl	%eax, -4(%rbp)
.L29:
	movl	-4(%rbp), %eax
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE8:
	.size	func_sum, .-func_sum
	.globl	main
	.type	main, @function
main:
.LFB9:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$16, %rsp
	movl	$0, %eax
	call	func_test
	movl	$3, %edx
	movl	$2, %esi
	movl	$1, %edi
	call	func_test1
	movl	%eax, -4(%rbp)
	movl	$0, %eax
	call	func_test2
	movl	$0, %eax
	call	other_func
	movl	$5200, %edi
	call	func_sum
	movl	$0, %eax
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE9:
	.size	main, .-main
	.globl	func_test2
	.type	func_test2, @function
func_test2:
.LFB10:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$16, %rsp
	movl	$2, -12(%rbp)
	movl	$3, -8(%rbp)
	movl	$3, %edx
	movl	$2, %esi
	movl	$1, %edi
	call	func_test1
	movl	%eax, -12(%rbp)
	pushq	$9
	pushq	$8
	pushq	$7
	movl	$6, %r9d
	movl	$5, %r8d
	movl	$4, %ecx
	movl	$3, %edx
	movl	$2, %esi
	movl	$1, %edi
	call	func_test3
	addq	$24, %rsp
	movl	-12(%rbp), %eax
	movl	%eax, -4(%rbp)
	nop
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE10:
	.size	func_test2, .-func_test2
	.data
	.align 4
	.type	time3.1, @object
	.size	time3.1, 4
time3.1:
	.long	3
	.local	time2.0
	.comm	time2.0,4,4
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
	.section	.note.gnu.property,"a"
	.align 8
	.long	1f - 0f
	.long	4f - 1f
	.long	5
0:
	.string	"GNU"
1:
	.align 8
	.long	0xc0000002
	.long	3f - 2f
2:
	.long	0x3
3:
	.align 8
4:
