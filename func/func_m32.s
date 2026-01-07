	.file	"func.c"
	.text
	.p2align 4
	.globl	func_test
	.type	func_test, @function
func_test:
.LFB23:
	.cfi_startproc
	addl	$1, time3.0
	ret
	.cfi_endproc
.LFE23:
	.size	func_test, .-func_test
	.p2align 4
	.globl	func_if
	.type	func_if, @function
func_if:
.LFB24:
	.cfi_startproc
	movl	8(%esp), %eax
	ret
	.cfi_endproc
.LFE24:
	.size	func_if, .-func_if
	.p2align 4
	.globl	func_for
	.type	func_for, @function
func_for:
.LFB25:
	.cfi_startproc
	movl	4(%esp), %edx
	movl	8(%esp), %eax
	testl	%edx, %edx
	movl	%eax, %ecx
	leal	(%eax,%edx,2), %eax
	cmovle	%ecx, %eax
	ret
	.cfi_endproc
.LFE25:
	.size	func_for, .-func_for
	.p2align 4
	.globl	func_switch
	.type	func_switch, @function
func_switch:
.LFB26:
	.cfi_startproc
	movl	4(%esp), %eax
	movl	$112, %edx
	subl	$10, %eax
	cmpl	$7, %eax
	ja	.L7
	movl	CSWTCH.6(,%eax,4), %edx
.L7:
	movl	%edx, %eax
	ret
	.cfi_endproc
.LFE26:
	.size	func_switch, .-func_switch
	.p2align 4
	.globl	func_operator
	.type	func_operator, @function
func_operator:
.LFB35:
	.cfi_startproc
	ret
	.cfi_endproc
.LFE35:
	.size	func_operator, .-func_operator
	.p2align 4
	.globl	func_stm
	.type	func_stm, @function
func_stm:
.LFB28:
	.cfi_startproc
	xorl	%eax, %eax
	ret
	.cfi_endproc
.LFE28:
	.size	func_stm, .-func_stm
	.p2align 4
	.globl	func_test1
	.type	func_test1, @function
func_test1:
.LFB29:
	.cfi_startproc
	movl	8(%esp), %eax
	addl	4(%esp), %eax
	addl	12(%esp), %eax
	ret
	.cfi_endproc
.LFE29:
	.size	func_test1, .-func_test1
	.p2align 4
	.globl	func_test3
	.type	func_test3, @function
func_test3:
.LFB30:
	.cfi_startproc
	movl	8(%esp), %eax
	addl	4(%esp), %eax
	addl	12(%esp), %eax
	ret
	.cfi_endproc
.LFE30:
	.size	func_test3, .-func_test3
	.p2align 4
	.globl	func_sum
	.type	func_sum, @function
func_sum:
.LFB31:
	.cfi_startproc
	movl	4(%esp), %eax
	xorl	%edx, %edx
	testl	%eax, %eax
	jle	.L14
	.p2align 4,,10
	.p2align 3
.L16:
	addl	%eax, %edx
	subl	$1, %eax
	jne	.L16
.L14:
	movl	%edx, %eax
	ret
	.cfi_endproc
.LFE31:
	.size	func_sum, .-func_sum
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB32:
	.cfi_startproc
	pushl	%ebp
	.cfi_def_cfa_offset 8
	.cfi_offset 5, -8
	addl	$1, time3.0
	movl	%esp, %ebp
	.cfi_def_cfa_register 5
	andl	$-16, %esp
	call	other_func
	xorl	%eax, %eax
	leave
	.cfi_restore 5
	.cfi_def_cfa 4, 4
	ret
	.cfi_endproc
.LFE32:
	.size	main, .-main
	.text
	.p2align 4
	.globl	func_test2
	.type	func_test2, @function
func_test2:
.LFB33:
	.cfi_startproc
	ret
	.cfi_endproc
.LFE33:
	.size	func_test2, .-func_test2
	.section	.rodata
	.align 32
	.type	CSWTCH.6, @object
	.size	CSWTCH.6, 32
CSWTCH.6:
	.long	10
	.long	112
	.long	18
	.long	112
	.long	140
	.long	10
	.long	112
	.long	18
	.data
	.align 4
	.type	time3.0, @object
	.size	time3.0, 4
time3.0:
	.long	3
	.globl	hour1
	.bss
	.align 4
	.type	hour1, @object
	.size	hour1, 4
hour1:
	.zero	4
	.globl	hour
	.data
	.align 4
	.type	hour, @object
	.size	hour, 4
hour:
	.long	23
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
