	.file	"hello.c"
	.intel_syntax noprefix
	.text
	.globl	g
	.bss
	.align 4
	.type	g, @object
	.size	g, 4
g:
	.zero	4
	.local	init
	.comm	init,4,4
	.globl	aa
	.data
	.align 4
	.type	aa, @object
	.size	aa, 4
aa:
	.long	255
	.globl	bb
	.type	bb, @object
	.size	bb, 1
bb:
	.byte	97
	.globl	cc
	.align 2
	.type	cc, @object
	.size	cc, 2
cc:
	.value	3
	.type	dd, @object
	.size	dd, 1
dd:
	.byte	101
	.section	.rodata
.LC0:
	.string	"testfunc 4"
.LC1:
	.string	"testfunc 5"
	.text
	.globl	testfunc
	.type	testfunc, @function
testfunc:
.LFB0:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	sub	rsp, 16
	mov	DWORD PTR -8[rbp], 5
	mov	DWORD PTR -4[rbp], 7
	mov	eax, DWORD PTR -8[rbp]
	cmp	eax, DWORD PTR -4[rbp]
	jge	.L2
	lea	rax, .LC0[rip]
	mov	rdi, rax
	mov	eax, 0
	call	printf@PLT
	jmp	.L4
.L2:
	lea	rax, .LC1[rip]
	mov	rdi, rax
	mov	eax, 0
	call	printf@PLT
.L4:
	nop
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE0:
	.size	testfunc, .-testfunc
	.section	.rodata
.LC4:
	.string	"testfloat 4"
.LC5:
	.string	"testfloat 5"
	.text
	.globl	testfloat
	.type	testfloat, @function
testfloat:
.LFB1:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	sub	rsp, 16
	movss	xmm0, DWORD PTR .LC2[rip]
	movss	DWORD PTR -4[rbp], xmm0
	pxor	xmm1, xmm1
	cvtss2sd	xmm1, DWORD PTR -4[rbp]
	movsd	xmm0, QWORD PTR .LC3[rip]
	comisd	xmm0, xmm1
	jbe	.L10
	lea	rax, .LC4[rip]
	mov	rdi, rax
	mov	eax, 0
	call	printf@PLT
	jmp	.L11
.L10:
	lea	rax, .LC5[rip]
	mov	rdi, rax
	mov	eax, 0
	call	printf@PLT
.L11:
	nop
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE1:
	.size	testfloat, .-testfloat
	.section	.rodata
.LC6:
	.string	"Hello World %d,%d,%d\n"
	.text
	.globl	hello
	.type	hello, @function
hello:
.LFB2:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	sub	rsp, 16
	mov	eax, DWORD PTR aa[rip]
	mov	DWORD PTR -4[rbp], eax
	mov	eax, DWORD PTR -4[rbp]
	mov	ecx, eax
	mov	edx, 2
	mov	esi, 3
	lea	rax, .LC6[rip]
	mov	rdi, rax
	mov	eax, 0
	call	printf@PLT
	mov	eax, 0
	call	testfunc
	mov	eax, 0
	call	testfloat
	mov	eax, 0
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE2:
	.size	hello, .-hello
	.section	.rodata
	.align 4
.LC2:
	.long	1084437299
	.align 8
.LC3:
	.long	1717986918
	.long	1074816614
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
