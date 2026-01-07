	.file	"var.c"
	.text
	.globl	hour
	.data
	.align 4
	.type	hour, @object
	.size	hour, 4
hour:
	.long	23
	.globl	min
	.align 4
	.type	min, @object
	.size	min, 4
min:
	.long	162
	.globl	a
	.align 2
	.type	a, @object
	.size	a, 2
a:
	.value	86
	.globl	b
	.align 4
	.type	b, @object
	.size	b, 4
b:
	.long	1483
	.globl	c
	.align 8
	.type	c, @object
	.size	c, 8
c:
	.quad	1944451
	.globl	se_bss
	.bss
	.align 4
	.type	se_bss, @object
	.size	se_bss, 4
se_bss:
	.zero	4
	.globl	se_b
	.align 4
	.type	se_b, @object
	.size	se_b, 4
se_b:
	.zero	4
	.globl	const_var
	.section	.rodata
	.align 4
	.type	const_var, @object
	.size	const_var, 4
const_var:
	.long	3
	.globl	letter
	.data
	.type	letter, @object
	.size	letter, 1
letter:
	.byte	116
	.globl	letter2
	.type	letter2, @object
	.size	letter2, 1
letter2:
	.byte	118
	.globl	letter3
	.type	letter3, @object
	.size	letter3, 1
letter3:
	.byte	3
	.globl	time
	.align 8
	.type	time, @object
	.size	time, 8
time:
	.quad	234556
	.globl	time1
	.align 8
	.type	time1, @object
	.size	time1, 8
time1:
	.quad	234556678
	.globl	date
	.align 2
	.type	date, @object
	.size	date, 2
date:
	.value	2
	.globl	day
	.align 4
	.type	day, @object
	.size	day, 4
day:
	.long	25
	.globl	price
	.align 4
	.type	price, @object
	.size	price, 4
price:
	.long	1075838976
	.globl	num
	.align 8
	.type	num, @object
	.size	num, 8
num:
	.long	1408749273
	.long	1074505187
	.globl	num1
	.align 4
	.type	num1, @object
	.size	num1, 4
num1:
	.long	15
	.globl	num3
	.type	num3, @object
	.size	num3, 1
num3:
	.byte	11
	.text
	.globl	main
	.type	main, @function
main:
.LFB0:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	movl	$4, global_var(%rip)
	movl	$0, %eax
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE0:
	.size	main, .-main
	.globl	fb
	.data
	.align 4
	.type	fb, @object
	.size	fb, 4
fb:
	.long	2
	.text
	.globl	funcx
	.type	funcx, @function
funcx:
.LFB1:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	movl	$3, fb(%rip)
	nop
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE1:
	.size	funcx, .-funcx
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
