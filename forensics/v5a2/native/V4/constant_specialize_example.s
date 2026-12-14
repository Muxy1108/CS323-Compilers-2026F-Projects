	.text
	.file	"constant_specialize_example.spl.ll"
	.globl	spl.fn.choose                   # -- Begin function spl.fn.choose
	.p2align	4, 0x90
	.type	spl.fn.choose,@function
spl.fn.choose:                          # @spl.fn.choose
	.cfi_startproc
# %bb.0:                                # %entry
	movl	%edi, -8(%rsp)                  # 4-byte Spill
	movl	%esi, -4(%rsp)                  # 4-byte Spill
	cmpl	$1, %esi
	jne	.LBB0_2
# %bb.1:                                # %if.then.0
	movl	-8(%rsp), %eax                  # 4-byte Reload
	addl	$7, %eax
	retq
.LBB0_2:                                # %if.end.1
	movl	-4(%rsp), %eax                  # 4-byte Reload
	cmpl	$0, %eax
	jne	.LBB0_4
# %bb.3:                                # %if.then.2
	movl	-8(%rsp), %eax                  # 4-byte Reload
	subl	$7, %eax
	retq
.LBB0_4:                                # %if.end.3
	movl	-8(%rsp), %eax                  # 4-byte Reload
	retq
.Lfunc_end0:
	.size	spl.fn.choose, .Lfunc_end0-spl.fn.choose
	.cfi_endproc
                                        # -- End function
	.globl	main0                           # -- Begin function main0
	.p2align	4, 0x90
	.type	main0,@function
main0:                                  # @main0
	.cfi_startproc
# %bb.0:                                # %entry
	subq	$24, %rsp
	.cfi_def_cfa_offset 32
	callq	read@PLT
	movl	%eax, %edi
	movl	%edi, 12(%rsp)                  # 4-byte Spill
	addl	$7, %edi
	movl	%edi, 16(%rsp)                  # 4-byte Spill
	callq	write@PLT
	movl	12(%rsp), %edi                  # 4-byte Reload
	subl	$7, %edi
	movl	%edi, 8(%rsp)                   # 4-byte Spill
	callq	write@PLT
	movl	12(%rsp), %ecx                  # 4-byte Reload
                                        # kill: def $edx killed $eax
	movl	16(%rsp), %eax                  # 4-byte Reload
	cmpl	$1, %ecx
	movl	%eax, 20(%rsp)                  # 4-byte Spill
	je	.LBB1_3
# %bb.1:                                # %inline.19
	movl	12(%rsp), %eax                  # 4-byte Reload
	cmpl	$0, %eax
	movl	%eax, 20(%rsp)                  # 4-byte Spill
	jne	.LBB1_3
# %bb.2:                                # %inline.20
	movl	8(%rsp), %eax                   # 4-byte Reload
	movl	%eax, 20(%rsp)                  # 4-byte Spill
	jmp	.LBB1_3
.LBB1_3:                                # %inline.22
	movl	20(%rsp), %edi                  # 4-byte Reload
	callq	write@PLT
	xorl	%eax, %eax
	addq	$24, %rsp
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end1:
	.size	main0, .Lfunc_end1-main0
	.cfi_endproc
                                        # -- End function
	.globl	spl.fn.choose.const.0           # -- Begin function spl.fn.choose.const.0
	.p2align	4, 0x90
	.type	spl.fn.choose.const.0,@function
spl.fn.choose.const.0:                  # @spl.fn.choose.const.0
	.cfi_startproc
# %bb.0:                                # %entry
	movl	%edi, %eax
	addl	$7, %eax
	retq
.Lfunc_end2:
	.size	spl.fn.choose.const.0, .Lfunc_end2-spl.fn.choose.const.0
	.cfi_endproc
                                        # -- End function
	.globl	spl.fn.choose.const.1           # -- Begin function spl.fn.choose.const.1
	.p2align	4, 0x90
	.type	spl.fn.choose.const.1,@function
spl.fn.choose.const.1:                  # @spl.fn.choose.const.1
	.cfi_startproc
# %bb.0:                                # %entry
	movl	%edi, %eax
	subl	$7, %eax
	retq
.Lfunc_end3:
	.size	spl.fn.choose.const.1, .Lfunc_end3-spl.fn.choose.const.1
	.cfi_endproc
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
