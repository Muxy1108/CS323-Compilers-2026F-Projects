	.text
	.file	"folding_example.spl.ll"
	.globl	spl.fn.mark                     # -- Begin function spl.fn.mark
	.p2align	4, 0x90
	.type	spl.fn.mark,@function
spl.fn.mark:                            # @spl.fn.mark
	.cfi_startproc
# %bb.0:                                # %entry
	pushq	%rax
	.cfi_def_cfa_offset 16
	movl	%edi, 4(%rsp)                   # 4-byte Spill
	callq	write@PLT
                                        # kill: def $ecx killed $eax
	movl	4(%rsp), %eax                   # 4-byte Reload
	popq	%rcx
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end0:
	.size	spl.fn.mark, .Lfunc_end0-spl.fn.mark
	.cfi_endproc
                                        # -- End function
	.globl	main0                           # -- Begin function main0
	.p2align	4, 0x90
	.type	main0,@function
main0:                                  # @main0
	.cfi_startproc
# %bb.0:                                # %entry
	pushq	%rax
	.cfi_def_cfa_offset 16
	callq	read@PLT
	movl	%eax, %edi
	movl	%edi, 4(%rsp)                   # 4-byte Spill
	callq	write@PLT
	movl	$7, %edi
	callq	write@PLT
	xorl	%edi, %edi
	callq	write@PLT
	movl	$8, %edi
	callq	write@PLT
	movl	$1, %edi
	callq	write@PLT
	movl	$9, %edi
	callq	write@PLT
	xorl	%edi, %edi
	callq	write@PLT
	movl	4(%rsp), %edi                   # 4-byte Reload
	callq	write@PLT
                                        # kill: def $ecx killed $eax
	movl	4(%rsp), %eax                   # 4-byte Reload
	movl	%eax, %edi
	imull	%edi, %edi
	imull	%edi, %edi
	imull	%eax, %edi
	callq	write@PLT
	movl	$1, %edi
	callq	write@PLT
	movl	$2147483648, %edi               # imm = 0x80000000
	callq	write@PLT
	movl	$2, %edi
	callq	write@PLT
	xorl	%edi, %edi
	callq	write@PLT
	movl	$1, %edi
	callq	write@PLT
	callq	read@PLT
	movl	4(%rsp), %edi                   # 4-byte Reload
	movl	%eax, %esi
	callq	__spl_pow@PLT
	movl	%eax, %edi
	callq	write@PLT
	xorl	%eax, %eax
	popq	%rcx
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end1:
	.size	main0, .Lfunc_end1-main0
	.cfi_endproc
                                        # -- End function
	.globl	spl.fn.mark.const.0             # -- Begin function spl.fn.mark.const.0
	.p2align	4, 0x90
	.type	spl.fn.mark.const.0,@function
spl.fn.mark.const.0:                    # @spl.fn.mark.const.0
	.cfi_startproc
# %bb.0:                                # %entry
	pushq	%rax
	.cfi_def_cfa_offset 16
	movl	$7, %edi
	callq	write@PLT
	movl	$7, %eax
	popq	%rcx
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end2:
	.size	spl.fn.mark.const.0, .Lfunc_end2-spl.fn.mark.const.0
	.cfi_endproc
                                        # -- End function
	.globl	spl.fn.mark.const.1             # -- Begin function spl.fn.mark.const.1
	.p2align	4, 0x90
	.type	spl.fn.mark.const.1,@function
spl.fn.mark.const.1:                    # @spl.fn.mark.const.1
	.cfi_startproc
# %bb.0:                                # %entry
	pushq	%rax
	.cfi_def_cfa_offset 16
	movl	$8, %edi
	callq	write@PLT
	movl	$8, %eax
	popq	%rcx
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end3:
	.size	spl.fn.mark.const.1, .Lfunc_end3-spl.fn.mark.const.1
	.cfi_endproc
                                        # -- End function
	.globl	spl.fn.mark.const.2             # -- Begin function spl.fn.mark.const.2
	.p2align	4, 0x90
	.type	spl.fn.mark.const.2,@function
spl.fn.mark.const.2:                    # @spl.fn.mark.const.2
	.cfi_startproc
# %bb.0:                                # %entry
	pushq	%rax
	.cfi_def_cfa_offset 16
	movl	$9, %edi
	callq	write@PLT
	movl	$9, %eax
	popq	%rcx
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end4:
	.size	spl.fn.mark.const.2, .Lfunc_end4-spl.fn.mark.const.2
	.cfi_endproc
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
	.addrsig_sym __spl_pow
