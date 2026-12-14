	.text
	.file	"ssa_example.spl.ll"
	.globl	spl.fn.compute                  # -- Begin function spl.fn.compute
	.p2align	4, 0x90
	.type	spl.fn.compute,@function
spl.fn.compute:                         # @spl.fn.compute
	.cfi_startproc
# %bb.0:                                # %entry
	movl	$0, -4(%rsp)
	movl	$1, %ecx
	movl	$2, %eax
	cmpl	$0, %edi
	movl	%edi, -20(%rsp)                 # 4-byte Spill
	movl	%ecx, -16(%rsp)                 # 4-byte Spill
	movl	%eax, -12(%rsp)                 # 4-byte Spill
	jle	.LBB0_8
.LBB0_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movl	-20(%rsp), %eax                 # 4-byte Reload
	movl	-16(%rsp), %ecx                 # 4-byte Reload
	movl	-12(%rsp), %edx                 # 4-byte Reload
	movl	%edx, -32(%rsp)                 # 4-byte Spill
	movl	%ecx, -28(%rsp)                 # 4-byte Spill
	movl	%eax, -24(%rsp)                 # 4-byte Spill
	movl	%eax, %edx
	shrl	$31, %edx
	movl	%eax, %ecx
	addl	%edx, %ecx
	andl	$-2, %ecx
	subl	%ecx, %eax
	cmpl	$0, %eax
	je	.LBB0_3
# %bb.2:                                # %if.then.2
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	$3, -8(%rsp)
	jmp	.LBB0_4
.LBB0_3:                                # %if.else.4
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	$1, -8(%rsp)
.LBB0_4:                                # %if.end.3
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	-24(%rsp), %eax                 # 4-byte Reload
	cmpl	$2, %eax
	je	.LBB0_6
# %bb.5:                                # %logic.rhs.7
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	-4(%rsp), %eax
	addl	-8(%rsp), %eax
	movl	%eax, -4(%rsp)
	cmpl	$0, %eax
	je	.LBB0_7
.LBB0_6:                                # %if.then.5
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	-8(%rsp), %eax
	addl	-4(%rsp), %eax
	movl	%eax, -4(%rsp)
.LBB0_7:                                # %if.end.6
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	-28(%rsp), %eax                 # 4-byte Reload
	movl	-32(%rsp), %ecx                 # 4-byte Reload
	movl	-24(%rsp), %edx                 # 4-byte Reload
	subl	$1, %edx
	cmpl	$0, %edx
	movl	%edx, -20(%rsp)                 # 4-byte Spill
	movl	%ecx, -16(%rsp)                 # 4-byte Spill
	movl	%eax, -12(%rsp)                 # 4-byte Spill
	jg	.LBB0_1
.LBB0_8:                                # %while.end.1
	movl	-16(%rsp), %eax                 # 4-byte Reload
	movl	-12(%rsp), %ecx                 # 4-byte Reload
	imull	$100, %eax, %eax
	imull	$10, %ecx, %ecx
	addl	%ecx, %eax
	addl	-4(%rsp), %eax
	retq
.Lfunc_end0:
	.size	spl.fn.compute, .Lfunc_end0-spl.fn.compute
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
	xorl	%edi, %edi
	callq	spl.fn.compute.const.0@PLT
	movl	%eax, %edi
	callq	write@PLT
	callq	read@PLT
	movl	%eax, %edi
	callq	spl.fn.compute@PLT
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
	.globl	spl.fn.compute.const.0          # -- Begin function spl.fn.compute.const.0
	.p2align	4, 0x90
	.type	spl.fn.compute.const.0,@function
spl.fn.compute.const.0:                 # @spl.fn.compute.const.0
	.cfi_startproc
# %bb.0:                                # %entry
	movl	$0, -4(%rsp)
	movl	$120, %eax
	retq
.Lfunc_end2:
	.size	spl.fn.compute.const.0, .Lfunc_end2-spl.fn.compute.const.0
	.cfi_endproc
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
	.addrsig_sym spl.fn.compute
	.addrsig_sym spl.fn.compute.const.0
