	.text
	.file	"cfg_cse_example.spl.ll"
	.globl	spl.fn.compute                  # -- Begin function spl.fn.compute
	.p2align	4, 0x90
	.type	spl.fn.compute,@function
spl.fn.compute:                         # @spl.fn.compute
	.cfi_startproc
# %bb.0:                                # %entry
	pushq	%rax
	.cfi_def_cfa_offset 16
	movl	%esi, (%rsp)                    # 4-byte Spill
	imull	%edi, %edi
	movl	%edi, 4(%rsp)                   # 4-byte Spill
	cmpl	$0, %esi
	jle	.LBB0_2
# %bb.1:                                # %if.then.0
	movl	(%rsp), %edi                    # 4-byte Reload
	callq	write@PLT
	jmp	.LBB0_3
.LBB0_2:                                # %if.else.2
	xorl	%edi, %edi
	callq	write@PLT
.LBB0_3:                                # %if.end.1
	movl	4(%rsp), %eax                   # 4-byte Reload
	addl	%eax, %eax
	popq	%rcx
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end0:
	.size	spl.fn.compute, .Lfunc_end0-spl.fn.compute
	.cfi_endproc
                                        # -- End function
	.globl	spl.fn.siblings                 # -- Begin function spl.fn.siblings
	.p2align	4, 0x90
	.type	spl.fn.siblings,@function
spl.fn.siblings:                        # @spl.fn.siblings
	.cfi_startproc
# %bb.0:                                # %entry
	movl	%edi, -4(%rsp)                  # 4-byte Spill
	cmpl	$0, %esi
	jle	.LBB1_2
# %bb.1:                                # %if.then.0
	movl	-4(%rsp), %eax                  # 4-byte Reload
	imull	%eax, %eax
	addl	$1, %eax
	retq
.LBB1_2:                                # %if.end.1
	movl	-4(%rsp), %eax                  # 4-byte Reload
	imull	%eax, %eax
	addl	$2, %eax
	retq
.Lfunc_end1:
	.size	spl.fn.siblings, .Lfunc_end1-spl.fn.siblings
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
	imull	%eax, %eax
	movl	%eax, 4(%rsp)                   # 4-byte Spill
	movl	$1, %edi
	callq	write@PLT
	movl	4(%rsp), %edi                   # 4-byte Reload
	addl	%edi, %edi
	movl	%edi, (%rsp)                    # 4-byte Spill
	callq	write@PLT
	xorl	%edi, %edi
	callq	write@PLT
	movl	(%rsp), %edi                    # 4-byte Reload
	callq	write@PLT
	movl	4(%rsp), %edi                   # 4-byte Reload
	addl	$1, %edi
	callq	write@PLT
	movl	4(%rsp), %edi                   # 4-byte Reload
	addl	$2, %edi
	callq	write@PLT
	xorl	%eax, %eax
	popq	%rcx
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end2:
	.size	main0, .Lfunc_end2-main0
	.cfi_endproc
                                        # -- End function
	.globl	spl.fn.compute.const.0          # -- Begin function spl.fn.compute.const.0
	.p2align	4, 0x90
	.type	spl.fn.compute.const.0,@function
spl.fn.compute.const.0:                 # @spl.fn.compute.const.0
	.cfi_startproc
# %bb.0:                                # %entry
	pushq	%rax
	.cfi_def_cfa_offset 16
	imull	%edi, %edi
	movl	%edi, 4(%rsp)                   # 4-byte Spill
	movl	$1, %edi
	callq	write@PLT
                                        # kill: def $ecx killed $eax
	movl	4(%rsp), %eax                   # 4-byte Reload
	addl	%eax, %eax
	popq	%rcx
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end3:
	.size	spl.fn.compute.const.0, .Lfunc_end3-spl.fn.compute.const.0
	.cfi_endproc
                                        # -- End function
	.globl	spl.fn.compute.const.1          # -- Begin function spl.fn.compute.const.1
	.p2align	4, 0x90
	.type	spl.fn.compute.const.1,@function
spl.fn.compute.const.1:                 # @spl.fn.compute.const.1
	.cfi_startproc
# %bb.0:                                # %entry
	pushq	%rax
	.cfi_def_cfa_offset 16
	imull	%edi, %edi
	movl	%edi, 4(%rsp)                   # 4-byte Spill
	xorl	%edi, %edi
	callq	write@PLT
                                        # kill: def $ecx killed $eax
	movl	4(%rsp), %eax                   # 4-byte Reload
	addl	%eax, %eax
	popq	%rcx
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end4:
	.size	spl.fn.compute.const.1, .Lfunc_end4-spl.fn.compute.const.1
	.cfi_endproc
                                        # -- End function
	.globl	spl.fn.siblings.const.2         # -- Begin function spl.fn.siblings.const.2
	.p2align	4, 0x90
	.type	spl.fn.siblings.const.2,@function
spl.fn.siblings.const.2:                # @spl.fn.siblings.const.2
	.cfi_startproc
# %bb.0:                                # %entry
	movl	%edi, %eax
	imull	%eax, %eax
	addl	$1, %eax
	retq
.Lfunc_end5:
	.size	spl.fn.siblings.const.2, .Lfunc_end5-spl.fn.siblings.const.2
	.cfi_endproc
                                        # -- End function
	.globl	spl.fn.siblings.const.3         # -- Begin function spl.fn.siblings.const.3
	.p2align	4, 0x90
	.type	spl.fn.siblings.const.3,@function
spl.fn.siblings.const.3:                # @spl.fn.siblings.const.3
	.cfi_startproc
# %bb.0:                                # %entry
	movl	%edi, %eax
	imull	%eax, %eax
	addl	$2, %eax
	retq
.Lfunc_end6:
	.size	spl.fn.siblings.const.3, .Lfunc_end6-spl.fn.siblings.const.3
	.cfi_endproc
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
