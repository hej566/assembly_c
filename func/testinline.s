	.file	"testinline.c"
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"%d,%d"
	.text
	.globl	main
	.type	main, @function
main:
.LFB25:
	.cfi_startproc
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	cmpl	$4, %edi
	movl	$17, %ebx
	movl	$3, %eax
	cmovg	%eax, %ebx
	addl	$3, %ebx
	movl	%ebx, %ecx
	movl	%ebx, %edx
	leaq	.LC0(%rip), %rsi
	movl	$1, %edi
	movl	$0, %eax
	call	__printf_chk@PLT
	movl	%ebx, %eax
	popq	%rbx
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE25:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 5.5.0-12ubuntu1) 5.5.0 20171010"
	.section	.note.GNU-stack,"",@progbits
