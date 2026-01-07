	.file	"main.c"
	.globl	m
	.data
	.align 4
	.type	m, @object
	.size	m, 4
m:
	.long	2
	.globl	m1
	.type	m1, @object
	.size	m1, 1
m1:
	.byte	97
	.globl	str1
	.section	.rodata
.LC0:
	.string	"abcdef"
	.data
	.align 4
	.type	str1, @object
	.size	str1, 4
str1:
	.long	.LC0
	.globl	str2
	.section	.rodata
.LC1:
	.string	"abcd"
	.data
	.align 4
	.type	str2, @object
	.size	str2, 4
str2:
	.long	.LC1
	.globl	com_var
	.bss
	.align 4
	.type	com_var, @object
	.size	com_var, 4
com_var:
	.zero	4
	.local	bss_var1
	.comm	bss_var1,4,4
	.comm	com_var2,4,4
	.data
	.align 4
	.type	m2, @object
	.size	m2, 4
m2:
	.long	7
	.text
	.globl	set_main
	.type	set_main, @function
set_main:
.LFB0:
	.cfi_startproc
	pushl	%ebp
	.cfi_def_cfa_offset 8
	.cfi_offset 5, -8
	movl	%esp, %ebp
	.cfi_def_cfa_register 5
	nop
	popl	%ebp
	.cfi_restore 5
	.cfi_def_cfa 4, 4
	ret
	.cfi_endproc
.LFE0:
	.size	set_main, .-set_main
	.type	set_main1, @function
set_main1:
.LFB1:
	.cfi_startproc
	pushl	%ebp
	.cfi_def_cfa_offset 8
	.cfi_offset 5, -8
	movl	%esp, %ebp
	.cfi_def_cfa_register 5
	nop
	popl	%ebp
	.cfi_restore 5
	.cfi_def_cfa 4, 4
	ret
	.cfi_endproc
.LFE1:
	.size	set_main1, .-set_main1
	.globl	main
	.type	main, @function
main:
.LFB2:
	.cfi_startproc
	leal	4(%esp), %ecx
	.cfi_def_cfa 1, 0
	andl	$-16, %esp
	pushl	-4(%ecx)
	pushl	%ebp
	.cfi_escape 0x10,0x5,0x2,0x75,0
	movl	%esp, %ebp
	pushl	%ecx
	.cfi_escape 0xf,0x3,0x75,0x7c,0x6
	subl	$20, %esp
	movl	a, %eax
	movl	%eax, -12(%ebp)
	call	set_a
	movl	$2, bss_var1
	movl	$3, com_var
	movl	str1, %eax
	movzbl	(%eax), %eax
	movb	%al, -13(%ebp)
	call	set_b
	call	set_main
	call	set_main1
	movl	$3, m
	movl	$8, m2
	movl	m2, %eax
	testl	%eax, %eax
	jle	.L4
	movl	$4, m
	movl	$3, m2
	jmp	.L5
.L4:
	movl	$1, m
.L5:
	movl	$0, %eax
	addl	$20, %esp
	popl	%ecx
	.cfi_restore 1
	.cfi_def_cfa 1, 0
	popl	%ebp
	.cfi_restore 5
	leal	-4(%ecx), %esp
	.cfi_def_cfa 4, 4
	ret
	.cfi_endproc
.LFE2:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 5.4.0-6ubuntu1~16.04.12) 5.4.0 20160609"
	.section	.note.GNU-stack,"",@progbits
