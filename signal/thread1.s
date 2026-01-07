	.file	"thread1.c"
	.globl	message
	.data
	.align 8
	.type	message, @object
	.size	message, 12
message:
	.string	"Hello World"
	.section	.rodata
	.align 8
.LC0:
	.string	"thread_function is running. Argument was %s,pid:%ld,tid:%ld\n"
.LC1:
	.string	"Thank you for the CPU time"
	.text
	.globl	thread_function
	.type	thread_function, @function
thread_function:
.LFB6:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	pushq	%rbx
	subq	$24, %rsp
	.cfi_offset 3, -24
	movq	%rdi, -24(%rbp)
	movl	$0, %eax
	call	gettid@PLT
	movslq	%eax, %rbx
	call	getpid@PLT
	movslq	%eax, %rdx
	movq	-24(%rbp), %rax
	movq	%rbx, %rcx
	movq	%rax, %rsi
	leaq	.LC0(%rip), %rdi
	movl	$0, %eax
	call	printf@PLT
	movl	$3, %edi
	call	sleep@PLT
	movl	$560298306, message(%rip)
	movb	$0, 4+message(%rip)
	leaq	.LC1(%rip), %rdi
	call	pthread_exit@PLT
	.cfi_endproc
.LFE6:
	.size	thread_function, .-thread_function
	.section	.rodata
.LC2:
	.string	"Thread creation failed"
	.align 8
.LC3:
	.string	"Waiting for thread to finish...pid:%ld,tid:%ld\n"
.LC4:
	.string	"Thread join failed"
	.align 8
.LC5:
	.string	"Thread joined, it returned %s\n"
.LC6:
	.string	"Message is now %s\n"
	.text
	.globl	main
	.type	main, @function
main:
.LFB7:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	pushq	%rbx
	subq	$40, %rsp
	.cfi_offset 3, -24
	movq	%fs:40, %rax
	movq	%rax, -24(%rbp)
	xorl	%eax, %eax
	leaq	-40(%rbp), %rax
	leaq	message(%rip), %rcx
	leaq	thread_function(%rip), %rdx
	movl	$0, %esi
	movq	%rax, %rdi
	call	pthread_create@PLT
	movl	%eax, -44(%rbp)
	cmpl	$0, -44(%rbp)
	je	.L3
	leaq	.LC2(%rip), %rdi
	call	perror@PLT
	movl	$1, %edi
	call	exit@PLT
.L3:
	movl	$0, %eax
	call	gettid@PLT
	movslq	%eax, %rbx
	call	getpid@PLT
	cltq
	movq	%rbx, %rdx
	movq	%rax, %rsi
	leaq	.LC3(%rip), %rdi
	movl	$0, %eax
	call	printf@PLT
	movq	-40(%rbp), %rax
	leaq	-32(%rbp), %rdx
	movq	%rdx, %rsi
	movq	%rax, %rdi
	call	pthread_join@PLT
	movl	%eax, -44(%rbp)
	cmpl	$0, -44(%rbp)
	je	.L4
	leaq	.LC4(%rip), %rdi
	call	perror@PLT
	movl	$1, %edi
	call	exit@PLT
.L4:
	movq	-32(%rbp), %rax
	movq	%rax, %rsi
	leaq	.LC5(%rip), %rdi
	movl	$0, %eax
	call	printf@PLT
	leaq	message(%rip), %rsi
	leaq	.LC6(%rip), %rdi
	movl	$0, %eax
	call	printf@PLT
	movl	$0, %edi
	call	exit@PLT
	.cfi_endproc
.LFE7:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 5.5.0-12ubuntu1) 5.5.0 20171010"
	.section	.note.GNU-stack,"",@progbits
