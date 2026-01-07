	.file	"string.c"
	.globl	a
	.section	.rodata
.LC0:
	.string	"aafff1"
	.data
	.align 4
	.type	a, @object
	.size	a, 4
a:
	.long	.LC0
	.globl	b
	.type	b, @object
	.size	b, 3
b:
	.byte	97
	.byte	98
	.byte	0
	.globl	c
	.type	c, @object
	.size	c, 3
c:
	.byte	97
	.byte	98
	.byte	49
	.globl	d
	.align 4
	.type	d, @object
	.size	d, 7
d:
	.string	"aafff1"
	.globl	e
	.type	e, @object
	.size	e, 3
e:
	.byte	-15
	.byte	98
	.byte	49
	.globl	f
	.align 4
	.type	f, @object
	.size	f, 7
f:
	.string	"\262\361\323\315\273\372"
	.text
	.globl	str_len
	.type	str_len, @function
str_len:
.LFB0:
	.cfi_startproc
	pushl	%ebp
	.cfi_def_cfa_offset 8
	.cfi_offset 5, -8
	movl	%esp, %ebp
	.cfi_def_cfa_register 5
	subl	$16, %esp
	movl	$0, -4(%ebp)
	jmp	.L2
.L3:
	addl	$1, -4(%ebp)
.L2:
	movl	8(%ebp), %eax
	leal	1(%eax), %edx
	movl	%edx, 8(%ebp)
	movzbl	(%eax), %eax
	testb	%al, %al
	jne	.L3
	movl	-4(%ebp), %eax
	leave
	.cfi_restore 5
	.cfi_def_cfa 4, 4
	ret
	.cfi_endproc
.LFE0:
	.size	str_len, .-str_len
	.section	.rodata
.LC1:
	.string	"f:%s,len_f:%d\n"
	.text
	.globl	func_wchar
	.type	func_wchar, @function
func_wchar:
.LFB1:
	.cfi_startproc
	pushl	%ebp
	.cfi_def_cfa_offset 8
	.cfi_offset 5, -8
	movl	%esp, %ebp
	.cfi_def_cfa_register 5
	subl	$8, %esp
	pushl	$f
	call	str_len
	addl	$4, %esp
	subl	$4, %esp
	pushl	%eax
	pushl	$f
	pushl	$.LC1
	call	printf
	addl	$16, %esp
	nop
	leave
	.cfi_restore 5
	.cfi_def_cfa 4, 4
	ret
	.cfi_endproc
.LFE1:
	.size	func_wchar, .-func_wchar
	.section	.rodata
.LC2:
	.string	"aadgg"
.LC3:
	.string	"e:%s,len_e:%d\n"
.LC4:
	.string	"d:%s,len_d:%d\n"
	.text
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
	movl	%gs:20, %eax
	movl	%eax, -12(%ebp)
	xorl	%eax, %eax
	movl	$.LC0, -24(%ebp)
	movl	$.LC2, -20(%ebp)
	movb	$97, -14(%ebp)
	movb	$98, -13(%ebp)
	movb	$98, d
	pushl	-24(%ebp)
	call	str_len
	addl	$4, %esp
	subl	$4, %esp
	pushl	%eax
	pushl	-24(%ebp)
	pushl	$.LC3
	call	printf
	addl	$16, %esp
	subl	$12, %esp
	pushl	$d
	call	str_len
	addl	$16, %esp
	subl	$4, %esp
	pushl	%eax
	pushl	$d
	pushl	$.LC4
	call	printf
	addl	$16, %esp
	call	func_wchar
	movl	$0, %eax
	movl	-12(%ebp), %edx
	xorl	%gs:20, %edx
	je	.L8
	call	__stack_chk_fail
.L8:
	movl	-4(%ebp), %ecx
	.cfi_def_cfa 1, 0
	leave
	.cfi_restore 5
	leal	-4(%ecx), %esp
	.cfi_def_cfa 4, 4
	ret
	.cfi_endproc
.LFE2:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 5.4.0-6ubuntu1~16.04.12) 5.4.0 20160609"
	.section	.note.GNU-stack,"",@progbits
