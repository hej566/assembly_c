	.file	"a.c"
	.text
.Ltext0:
	.globl	a
	.data
	.align 4
	.type	a, @object
	.size	a, 4
a:
	.long	5
	.align 4
	.type	sta_a, @object
	.size	sta_a, 4
sta_a:
	.long	5
	.globl	big
	.align 4
	.type	big, @object
	.size	big, 4
big:
	.long	5
	.globl	big1
	.section	.rodata
	.align 4
	.type	big1, @object
	.size	big1, 4
big1:
	.long	3
	.comm	com_var,4,4
	.local	bss_var1
	.comm	bss_var1,4,4
	.globl	bss_var
	.bss
	.align 4
	.type	bss_var, @object
	.size	bss_var, 4
bss_var:
	.zero	4
	.comm	com_var2,4,4
	.local	bss_var2
	.comm	bss_var2,4,4
	.section	.data.rel.local,"aw",@progbits
	.align 8
	.type	p, @object
	.size	p, 8
p:
	.quad	sta_a
	.text
	.globl	set_a
	.type	set_a, @function
set_a:
.LFB0:
	.file 1 "a.c"
	.loc 1 20 0
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	.loc 1 21 0
	movl	$2, bss_var1(%rip)
	.loc 1 22 0
	movq	a@GOTPCREL(%rip), %rax
	movl	$5, (%rax)
	.loc 1 23 0
	movq	a1@GOTPCREL(%rip), %rax
	movl	$1, (%rax)
	.loc 1 24 0
	movl	$0, %eax
	call	set_a1@PLT
	.loc 1 25 0
	nop
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE0:
	.size	set_a, .-set_a
	.type	set_sta_a, @function
set_sta_a:
.LFB1:
	.loc 1 28 0
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	.loc 1 29 0
	movl	$5, sta_a(%rip)
	.loc 1 30 0
	nop
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE1:
	.size	set_sta_a, .-set_sta_a
	.globl	set_big
	.type	set_big, @function
set_big:
.LFB2:
	.loc 1 33 0
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	.loc 1 34 0
	movq	big@GOTPCREL(%rip), %rax
	movl	$5, (%rax)
	.loc 1 35 0
	movl	$0, %eax
	call	set_a@PLT
	.loc 1 36 0
	movl	$0, %eax
	call	set_sta_a
	.loc 1 37 0
	nop
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE2:
	.size	set_big, .-set_big
.Letext0:
	.section	.debug_info,"",@progbits
.Ldebug_info0:
	.long	0x15f
	.value	0x4
	.long	.Ldebug_abbrev0
	.byte	0x8
	.uleb128 0x1
	.long	.LASF9
	.byte	0xc
	.string	"a.c"
	.long	.LASF10
	.quad	.Ltext0
	.quad	.Letext0-.Ltext0
	.long	.Ldebug_line0
	.uleb128 0x2
	.long	.LASF0
	.byte	0x1
	.byte	0x13
	.quad	.LFB0
	.quad	.LFE0-.LFB0
	.uleb128 0x1
	.byte	0x9c
	.uleb128 0x3
	.long	.LASF11
	.byte	0x1
	.byte	0x1b
	.quad	.LFB1
	.quad	.LFE1-.LFB1
	.uleb128 0x1
	.byte	0x9c
	.uleb128 0x2
	.long	.LASF1
	.byte	0x1
	.byte	0x20
	.quad	.LFB2
	.quad	.LFE2-.LFB2
	.uleb128 0x1
	.byte	0x9c
	.uleb128 0x4
	.long	.LASF2
	.byte	0x1
	.byte	0x3
	.long	0x8d
	.uleb128 0x9
	.byte	0x3
	.quad	sta_a
	.uleb128 0x5
	.byte	0x4
	.byte	0x5
	.string	"int"
	.uleb128 0x4
	.long	.LASF3
	.byte	0x1
	.byte	0x8
	.long	0x8d
	.uleb128 0x9
	.byte	0x3
	.quad	bss_var1
	.uleb128 0x4
	.long	.LASF4
	.byte	0x1
	.byte	0xb
	.long	0x8d
	.uleb128 0x9
	.byte	0x3
	.quad	bss_var2
	.uleb128 0x6
	.string	"p"
	.byte	0x1
	.byte	0xd
	.long	0xd1
	.uleb128 0x9
	.byte	0x3
	.quad	p
	.uleb128 0x7
	.byte	0x8
	.long	0x8d
	.uleb128 0x8
	.string	"a"
	.byte	0x1
	.byte	0x2
	.long	0x8d
	.uleb128 0x9
	.byte	0x3
	.quad	a
	.uleb128 0x8
	.string	"big"
	.byte	0x1
	.byte	0x4
	.long	0x8d
	.uleb128 0x9
	.byte	0x3
	.quad	big
	.uleb128 0x9
	.long	.LASF5
	.byte	0x1
	.byte	0x5
	.long	0x114
	.uleb128 0x9
	.byte	0x3
	.quad	big1
	.uleb128 0xa
	.long	0x8d
	.uleb128 0x9
	.long	.LASF6
	.byte	0x1
	.byte	0x7
	.long	0x8d
	.uleb128 0x9
	.byte	0x3
	.quad	com_var
	.uleb128 0x9
	.long	.LASF7
	.byte	0x1
	.byte	0x9
	.long	0x8d
	.uleb128 0x9
	.byte	0x3
	.quad	bss_var
	.uleb128 0x9
	.long	.LASF8
	.byte	0x1
	.byte	0xa
	.long	0x8d
	.uleb128 0x9
	.byte	0x3
	.quad	com_var2
	.uleb128 0xb
	.string	"a1"
	.byte	0x1
	.byte	0xf
	.long	0x8d
	.byte	0
	.section	.debug_abbrev,"",@progbits
.Ldebug_abbrev0:
	.uleb128 0x1
	.uleb128 0x11
	.byte	0x1
	.uleb128 0x25
	.uleb128 0xe
	.uleb128 0x13
	.uleb128 0xb
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x1b
	.uleb128 0xe
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x7
	.uleb128 0x10
	.uleb128 0x17
	.byte	0
	.byte	0
	.uleb128 0x2
	.uleb128 0x2e
	.byte	0
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x7
	.uleb128 0x40
	.uleb128 0x18
	.uleb128 0x2116
	.uleb128 0x19
	.byte	0
	.byte	0
	.uleb128 0x3
	.uleb128 0x2e
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x7
	.uleb128 0x40
	.uleb128 0x18
	.uleb128 0x2117
	.uleb128 0x19
	.byte	0
	.byte	0
	.uleb128 0x4
	.uleb128 0x34
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0x18
	.byte	0
	.byte	0
	.uleb128 0x5
	.uleb128 0x24
	.byte	0
	.uleb128 0xb
	.uleb128 0xb
	.uleb128 0x3e
	.uleb128 0xb
	.uleb128 0x3
	.uleb128 0x8
	.byte	0
	.byte	0
	.uleb128 0x6
	.uleb128 0x34
	.byte	0
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0x18
	.byte	0
	.byte	0
	.uleb128 0x7
	.uleb128 0xf
	.byte	0
	.uleb128 0xb
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x8
	.uleb128 0x34
	.byte	0
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x2
	.uleb128 0x18
	.byte	0
	.byte	0
	.uleb128 0x9
	.uleb128 0x34
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x2
	.uleb128 0x18
	.byte	0
	.byte	0
	.uleb128 0xa
	.uleb128 0x26
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0xb
	.uleb128 0x34
	.byte	0
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3c
	.uleb128 0x19
	.byte	0
	.byte	0
	.byte	0
	.section	.debug_aranges,"",@progbits
	.long	0x2c
	.value	0x2
	.long	.Ldebug_info0
	.byte	0x8
	.byte	0
	.value	0
	.value	0
	.quad	.Ltext0
	.quad	.Letext0-.Ltext0
	.quad	0
	.quad	0
	.section	.debug_line,"",@progbits
.Ldebug_line0:
	.section	.debug_str,"MS",@progbits,1
.LASF8:
	.string	"com_var2"
.LASF9:
	.string	"GNU C11 5.4.0 20160609 -mtune=generic -march=x86-64 -g -fPIC -fstack-protector-strong"
.LASF2:
	.string	"sta_a"
.LASF7:
	.string	"bss_var"
.LASF11:
	.string	"set_sta_a"
.LASF5:
	.string	"big1"
.LASF6:
	.string	"com_var"
.LASF3:
	.string	"bss_var1"
.LASF4:
	.string	"bss_var2"
.LASF1:
	.string	"set_big"
.LASF10:
	.string	"/home/cyj/arch/cstudy/link"
.LASF0:
	.string	"set_a"
	.ident	"GCC: (Ubuntu 5.4.0-6ubuntu1~16.04.12) 5.4.0 20160609"
	.section	.note.GNU-stack,"",@progbits
