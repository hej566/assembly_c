	.file	"func1.c"
	.section	.text.unlikely,"ax",@progbits
.LCOLDB0:
	.text
.LHOTB0:
	.p2align 4,,15
	.globl	other_func
	.type	other_func, @function
other_func:
.LFB6:
	.cfi_startproc
	rep ret
	.cfi_endproc
.LFE6:
	.size	other_func, .-other_func
	.section	.text.unlikely
.LCOLDE0:
	.text
.LHOTE0:
	.section	.text.unlikely
.LCOLDB1:
	.text
.LHOTB1:
	.p2align 4,,15
	.globl	other_func1
	.type	other_func1, @function
other_func1:
.LFB1:
	.cfi_startproc
	rep ret
	.cfi_endproc
.LFE1:
	.size	other_func1, .-other_func1
	.section	.text.unlikely
.LCOLDE1:
	.text
.LHOTE1:
	.section	.text.unlikely
.LCOLDB2:
	.text
.LHOTB2:
	.p2align 4,,15
	.globl	call_inline
	.type	call_inline, @function
call_inline:
.LFB4:
	.cfi_startproc
	rep ret
	.cfi_endproc
.LFE4:
	.size	call_inline, .-call_inline
	.section	.text.unlikely
.LCOLDE2:
	.text
.LHOTE2:
	.globl	other_var
	.data
	.align 4
	.type	other_var, @object
	.size	other_var, 4
other_var:
	.long	3
	.ident	"GCC: (Ubuntu 5.4.0-6ubuntu1~16.04.12) 5.4.0 20160609"
	.section	.note.GNU-stack,"",@progbits
