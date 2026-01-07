	.file	"enum.c"
	.section	.rodata
.LC0:
	.string	"Monday"
.LC1:
	.string	"Tuesday"
.LC2:
	.string	"Wednesday"
.LC3:
	.string	"Thursday"
.LC4:
	.string	"Friday"
.LC5:
	.string	"Saturday"
.LC6:
	.string	"Sunday"
.LC7:
	.string	"Error!"
	.text
	.globl	switch_week
	.type	switch_week, @function
switch_week:
.LFB0:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$16, %rsp
	movl	%edi, -4(%rbp)
	cmpl	$7, -4(%rbp)
	ja	.L2
	movl	-4(%rbp), %eax
	leaq	0(,%rax,4), %rdx
	leaq	.L4(%rip), %rax
	movl	(%rdx,%rax), %eax
	movslq	%eax, %rdx
	leaq	.L4(%rip), %rax
	addq	%rdx, %rax
	jmp	*%rax
	.section	.rodata
	.align 4
	.align 4
.L4:
	.long	.L2-.L4
	.long	.L3-.L4
	.long	.L5-.L4
	.long	.L6-.L4
	.long	.L7-.L4
	.long	.L8-.L4
	.long	.L9-.L4
	.long	.L10-.L4
	.text
.L3:
	leaq	.LC0(%rip), %rdi
	call	puts@PLT
	jmp	.L11
.L5:
	leaq	.LC1(%rip), %rdi
	call	puts@PLT
	jmp	.L11
.L6:
	leaq	.LC2(%rip), %rdi
	call	puts@PLT
	jmp	.L11
.L7:
	leaq	.LC3(%rip), %rdi
	call	puts@PLT
	jmp	.L11
.L8:
	leaq	.LC4(%rip), %rdi
	call	puts@PLT
	jmp	.L11
.L9:
	leaq	.LC5(%rip), %rdi
	call	puts@PLT
	jmp	.L11
.L10:
	leaq	.LC6(%rip), %rdi
	call	puts@PLT
	jmp	.L11
.L2:
	leaq	.LC7(%rip), %rdi
	call	puts@PLT
.L11:
	nop
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE0:
	.size	switch_week, .-switch_week
	.section	.rodata
.LC8:
	.string	"%d,%d,%d\n"
	.text
	.globl	main
	.type	main, @function
main:
.LFB1:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$16, %rsp
	movl	$5, -12(%rbp)
	movl	-12(%rbp), %eax
	movl	%eax, %edi
	call	switch_week
	movl	-12(%rbp), %eax
	movl	%eax, -8(%rbp)
	movl	$20, -12(%rbp)
	movl	$6, -4(%rbp)
	movl	-12(%rbp), %eax
	movl	%eax, %edi
	call	switch_week
	movl	-4(%rbp), %ecx
	movl	-8(%rbp), %edx
	movl	-12(%rbp), %eax
	movl	%eax, %esi
	leaq	.LC8(%rip), %rdi
	movl	$0, %eax
	call	printf@PLT
	movl	$0, %eax
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE1:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 5.5.0-12ubuntu1) 5.5.0 20171010"
	.section	.note.GNU-stack,"",@progbits
