	.file	"testprintf.c"
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"b:%d\n"
.LC1:
	.string	"c:%d\n"
	.text
	.globl	call_inline
	.type	call_inline, @function
call_inline:
.LFB24:
	.cfi_startproc
	subl	$16, %esp
	.cfi_def_cfa_offset 20
	pushl	$3
	.cfi_def_cfa_offset 24
	pushl	$.LC0
	.cfi_def_cfa_offset 28
	pushl	$1
	.cfi_def_cfa_offset 32
	call	__printf_chk
	addl	$12, %esp
	.cfi_def_cfa_offset 20
	pushl	$3
	.cfi_def_cfa_offset 24
	pushl	$.LC1
	.cfi_def_cfa_offset 28
	pushl	$1
	.cfi_def_cfa_offset 32
	call	__printf_chk
	addl	$28, %esp
	.cfi_def_cfa_offset 4
	ret
	.cfi_endproc
.LFE24:
	.size	call_inline, .-call_inline
	.section	.rodata.str1.4,"aMS",@progbits,1
	.align 4
.LC2:
	.string	"func_test sizeof_int:%u,sizeof_char:%u,sizeof_short:%u,sizeof_int:%u,sizeof_long:%u,sizeof_float:%u,sizeof_double:%u\n"
	.align 4
.LC3:
	.string	"func_test int:%d,char:%c,short:%hd,long:%ld,longlong:%lld,float:%f,double:%f,point:%p,string:%s\n"
	.section	.rodata.str1.1
.LC4:
	.string	"a=%ho, b=%o, c=%lo\n"
.LC5:
	.string	"a=%hd, b=%d, c=%ld\n"
.LC6:
	.string	"a=%hx, b=%x, c=%lx\n"
.LC7:
	.string	"a=%hX, b=%X, c=%lX\n"
.LC8:
	.string	"%5d\n"
.LC9:
	.string	"%-5d\n"
.LC10:
	.string	"%.2f\n"
.LC11:
	.string	"%11.3f\n"
.LC12:
	.string	"%*.*f\n"
	.text
	.globl	main
	.type	main, @function
main:
.LFB25:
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
	subl	$16, %esp
	pushl	$8
	pushl	$4
	pushl	$4
	pushl	$4
	pushl	$2
	pushl	$1
	pushl	$4
	pushl	$.LC2
	pushl	$1
	call	__printf_chk
	movl	p, %eax
	addl	$40, %esp
	pushl	%eax
	pushl	%eax
	pushl	num+4
	pushl	num
	flds	price
	leal	-8(%esp), %esp
	fstpl	(%esp)
	pushl	m+4
	pushl	m
	pushl	c
	movswl	a, %eax
	pushl	%eax
	movsbl	letter, %eax
	pushl	%eax
	pushl	hour
	pushl	$.LC3
	pushl	$1
	call	__printf_chk
	addl	$52, %esp
	pushl	c
	pushl	b
	movswl	a, %eax
	pushl	%eax
	pushl	$.LC4
	pushl	$1
	call	__printf_chk
	addl	$20, %esp
	pushl	c
	pushl	b
	movswl	a, %eax
	pushl	%eax
	pushl	$.LC5
	pushl	$1
	call	__printf_chk
	addl	$20, %esp
	pushl	c
	pushl	b
	movswl	a, %eax
	pushl	%eax
	pushl	$.LC6
	pushl	$1
	call	__printf_chk
	addl	$20, %esp
	pushl	c
	pushl	b
	movswl	a, %eax
	pushl	%eax
	pushl	$.LC7
	pushl	$1
	call	__printf_chk
	addl	$28, %esp
	movswl	a, %eax
	pushl	%eax
	pushl	$.LC8
	pushl	$1
	call	__printf_chk
	addl	$12, %esp
	movswl	a, %eax
	pushl	%eax
	pushl	$.LC9
	pushl	$1
	call	__printf_chk
	flds	price
	leal	-8(%esp), %esp
	fstpl	(%esp)
	pushl	$.LC10
	pushl	$1
	call	__printf_chk
	addl	$24, %esp
	flds	price
	fstpl	(%esp)
	pushl	$.LC11
	pushl	$1
	call	__printf_chk
	addl	$8, %esp
	pushl	num+4
	pushl	num
	pushl	$3
	pushl	$12
	pushl	$.LC12
	pushl	$1
	call	__printf_chk
	addl	$24, %esp
	pushl	num+4
	pushl	num
	pushl	$1
	pushl	$2
	pushl	$.LC12
	pushl	$1
	call	__printf_chk
	addl	$32, %esp
	movl	$0, %eax
	movl	-4(%ebp), %ecx
	.cfi_def_cfa 1, 0
	leave
	.cfi_restore 5
	leal	-4(%ecx), %esp
	.cfi_def_cfa 4, 4
	ret
	.cfi_endproc
.LFE25:
	.size	main, .-main
	.globl	p
	.section	.rodata.str1.1
.LC14:
	.string	"adbdsdf"
	.data
	.align 4
	.type	p, @object
	.size	p, 4
p:
	.long	.LC14
	.globl	num
	.align 8
	.type	num, @object
	.size	num, 8
num:
	.long	3042898430
	.long	1079958834
	.globl	price
	.align 4
	.type	price, @object
	.size	price, 4
price:
	.long	1075838976
	.globl	letter
	.type	letter, @object
	.size	letter, 1
letter:
	.byte	116
	.globl	m
	.align 8
	.type	m, @object
	.size	m, 8
m:
	.long	2324
	.long	0
	.globl	c
	.align 4
	.type	c, @object
	.size	c, 4
c:
	.long	11
	.globl	b
	.align 4
	.type	b, @object
	.size	b, 4
b:
	.long	33
	.globl	a
	.align 2
	.type	a, @object
	.size	a, 2
a:
	.value	34
	.globl	hour
	.align 4
	.type	hour, @object
	.size	hour, 4
hour:
	.long	23
	.ident	"GCC: (Ubuntu 5.4.0-6ubuntu1~16.04.12) 5.4.0 20160609"
	.section	.note.GNU-stack,"",@progbits
