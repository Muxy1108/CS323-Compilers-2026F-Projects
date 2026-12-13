	.text
	.file	"v1-loop_address.spl.ll"
	.globl	spl.fn.stride                   # -- Begin function spl.fn.stride
	.p2align	4, 0x90
	.type	spl.fn.stride,@function
spl.fn.stride:                          # @spl.fn.stride
	.cfi_startproc
# %bb.0:                                # %entry
	movl	%edi, -20(%rsp)                 # 4-byte Spill
	movq	spl.global.matrix@GOTPCREL(%rip), %rax
	addq	$24, %rax
	xorl	%ecx, %ecx
	cmpl	%edi, %ecx
	movl	%ecx, %edx
	movl	%edx, -16(%rsp)                 # 4-byte Spill
	movl	%ecx, -12(%rsp)                 # 4-byte Spill
	movq	%rax, -8(%rsp)                  # 8-byte Spill
	jge	.LBB0_2
.LBB0_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movq	-8(%rsp), %rax                  # 8-byte Reload
	movl	-12(%rsp), %ecx                 # 4-byte Reload
	movl	-16(%rsp), %edx                 # 4-byte Reload
	movl	-20(%rsp), %esi                 # 4-byte Reload
	addl	(%rax), %ecx
	addl	$2, %edx
	addq	$8, %rax
	cmpl	%esi, %edx
	movl	%edx, -16(%rsp)                 # 4-byte Spill
	movl	%ecx, -12(%rsp)                 # 4-byte Spill
	movq	%rax, -8(%rsp)                  # 8-byte Spill
	jl	.LBB0_1
.LBB0_2:                                # %while.end.1
	movl	-12(%rsp), %eax                 # 4-byte Reload
	retq
.Lfunc_end0:
	.size	spl.fn.stride, .Lfunc_end0-spl.fn.stride
	.cfi_endproc
                                        # -- End function
	.globl	spl.fn.affine_offset            # -- Begin function spl.fn.affine_offset
	.p2align	4, 0x90
	.type	spl.fn.affine_offset,@function
spl.fn.affine_offset:                   # @spl.fn.affine_offset
	.cfi_startproc
# %bb.0:                                # %entry
	movq	spl.global.matrix@GOTPCREL(%rip), %rax
	addq	$48, %rax
	addq	$4, %rax
	movslq	%edi, %rdx
	shlq	$2, %rdx
	movq	%rax, %rcx
	addq	%rdx, %rcx
	movq	%rcx, -24(%rsp)                 # 8-byte Spill
	xorl	%ecx, %ecx
	cmpl	%edi, %ecx
	movl	%ecx, -12(%rsp)                 # 4-byte Spill
	movq	%rax, -8(%rsp)                  # 8-byte Spill
	jge	.LBB1_2
.LBB1_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movq	-8(%rsp), %rax                  # 8-byte Reload
	movl	-12(%rsp), %ecx                 # 4-byte Reload
	movq	-24(%rsp), %rdx                 # 8-byte Reload
	addl	(%rax), %ecx
	addq	$4, %rax
	cmpq	%rdx, %rax
	movl	%ecx, -12(%rsp)                 # 4-byte Spill
	movq	%rax, -8(%rsp)                  # 8-byte Spill
	jne	.LBB1_1
.LBB1_2:                                # %while.end.1
	movl	-12(%rsp), %eax                 # 4-byte Reload
	retq
.Lfunc_end1:
	.size	spl.fn.affine_offset, .Lfunc_end1-spl.fn.affine_offset
	.cfi_endproc
                                        # -- End function
	.globl	main0                           # -- Begin function main0
	.p2align	4, 0x90
	.type	main0,@function
main0:                                  # @main0
	.cfi_startproc
# %bb.0:                                # %entry
	subq	$136, %rsp
	.cfi_def_cfa_offset 144
	callq	read@PLT
	movl	%eax, 104(%rsp)                 # 4-byte Spill
	callq	read@PLT
	movl	%eax, 108(%rsp)                 # 4-byte Spill
	movq	spl.global.matrix@GOTPCREL(%rip), %rax
	movq	%rax, 112(%rsp)                 # 8-byte Spill
	movq	%rax, %rcx
	addq	$96, %rcx
	movq	%rcx, 120(%rsp)                 # 8-byte Spill
	movq	%rax, 128(%rsp)                 # 8-byte Spill
.LBB2_1:                                # %while.body.0
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB2_2 Depth 2
	movq	128(%rsp), %rax                 # 8-byte Reload
	movq	%rax, 80(%rsp)                  # 8-byte Spill
	movq	%rax, %rcx
	addq	$24, %rcx
	movq	%rcx, 88(%rsp)                  # 8-byte Spill
	movq	%rax, 96(%rsp)                  # 8-byte Spill
.LBB2_2:                                # %while.body.2
                                        #   Parent Loop BB2_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	96(%rsp), %rax                  # 8-byte Reload
	movq	88(%rsp), %rcx                  # 8-byte Reload
	movl	$0, (%rax)
	addq	$4, %rax
	cmpq	%rcx, %rax
	movq	%rax, 96(%rsp)                  # 8-byte Spill
	jne	.LBB2_2
# %bb.3:                                # %while.end.3
                                        #   in Loop: Header=BB2_1 Depth=1
	movq	120(%rsp), %rcx                 # 8-byte Reload
	movq	80(%rsp), %rax                  # 8-byte Reload
	addq	$24, %rax
	cmpq	%rcx, %rax
	movq	%rax, 128(%rsp)                 # 8-byte Spill
	jne	.LBB2_1
# %bb.4:                                # %while.end.1
	movq	112(%rsp), %rax                 # 8-byte Reload
	movl	104(%rsp), %edx                 # 4-byte Reload
	xorl	%ecx, %ecx
	cmpl	%edx, %ecx
	movl	%ecx, %edx
	movl	%edx, 64(%rsp)                  # 4-byte Spill
	movl	%ecx, 68(%rsp)                  # 4-byte Spill
	movq	%rax, 72(%rsp)                  # 8-byte Spill
	jge	.LBB2_8
.LBB2_5:                                # %while.body.4
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB2_6 Depth 2
	movl	64(%rsp), %ecx                  # 4-byte Reload
	movl	%ecx, 40(%rsp)                  # 4-byte Spill
	movl	%ecx, %edx
	sarl	$31, %edx
	andl	$3, %edx
	movl	%ecx, %eax
	addl	%edx, %eax
	andl	$-4, %eax
	subl	%eax, %ecx
	movq	spl.global.matrix@GOTPCREL(%rip), %rax
	movslq	%ecx, %rcx
	imulq	$24, %rcx, %rcx
	addq	%rcx, %rax
	addq	$20, %rax
	movl	$5, %ecx
	movl	%ecx, 44(%rsp)                  # 4-byte Spill
	movq	%rax, %rcx
	movq	%rcx, 48(%rsp)                  # 8-byte Spill
	movq	%rax, 56(%rsp)                  # 8-byte Spill
.LBB2_6:                                # %while.body.6
                                        #   Parent Loop BB2_5 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	56(%rsp), %rax                  # 8-byte Reload
	movq	48(%rsp), %rcx                  # 8-byte Reload
	movl	44(%rsp), %edx                  # 4-byte Reload
	movl	108(%rsp), %esi                 # 4-byte Reload
	addl	(%rax), %esi
	addl	%edx, %esi
	movl	%esi, (%rcx)
	subl	$1, %edx
	addq	$-4, %rcx
	addq	$-4, %rax
	cmpl	$0, %edx
	movl	%edx, 44(%rsp)                  # 4-byte Spill
	movq	%rcx, 48(%rsp)                  # 8-byte Spill
	movq	%rax, 56(%rsp)                  # 8-byte Spill
	jge	.LBB2_6
# %bb.7:                                # %while.end.7
                                        #   in Loop: Header=BB2_5 Depth=1
	movq	112(%rsp), %rax                 # 8-byte Reload
	movl	104(%rsp), %esi                 # 4-byte Reload
	movl	40(%rsp), %edx                  # 4-byte Reload
	addl	$1, %edx
	xorl	%ecx, %ecx
	cmpl	%esi, %edx
	movl	%edx, 64(%rsp)                  # 4-byte Spill
	movl	%ecx, 68(%rsp)                  # 4-byte Spill
	movq	%rax, 72(%rsp)                  # 8-byte Spill
	jl	.LBB2_5
.LBB2_8:                                # %while.body.8
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB2_9 Depth 2
	movl	68(%rsp), %ecx                  # 4-byte Reload
	movq	72(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 8(%rsp)                   # 8-byte Spill
	movq	%rax, %rdx
	addq	$24, %rdx
	movq	%rdx, 16(%rsp)                  # 8-byte Spill
	movl	%ecx, 28(%rsp)                  # 4-byte Spill
	movq	%rax, 32(%rsp)                  # 8-byte Spill
.LBB2_9:                                # %while.body.10
                                        #   Parent Loop BB2_8 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	32(%rsp), %rax                  # 8-byte Reload
	movl	28(%rsp), %ecx                  # 4-byte Reload
	movq	16(%rsp), %rdx                  # 8-byte Reload
	addl	(%rax), %ecx
	movl	%ecx, 4(%rsp)                   # 4-byte Spill
	addq	$4, %rax
	cmpq	%rdx, %rax
	movl	%ecx, 28(%rsp)                  # 4-byte Spill
	movq	%rax, 32(%rsp)                  # 8-byte Spill
	jne	.LBB2_9
# %bb.10:                               # %while.end.11
                                        #   in Loop: Header=BB2_8 Depth=1
	movl	4(%rsp), %ecx                   # 4-byte Reload
	movq	120(%rsp), %rdx                 # 8-byte Reload
	movq	8(%rsp), %rax                   # 8-byte Reload
	addq	$24, %rax
	cmpq	%rdx, %rax
	movl	%ecx, 68(%rsp)                  # 4-byte Spill
	movq	%rax, 72(%rsp)                  # 8-byte Spill
	jne	.LBB2_8
# %bb.11:                               # %while.end.9
	movl	4(%rsp), %edi                   # 4-byte Reload
	callq	write@PLT
                                        # kill: def $ecx killed $eax
	movq	112(%rsp), %rax                 # 8-byte Reload
	movl	(%rax), %edi
	callq	write@PLT
	movq	spl.global.matrix@GOTPCREL(%rip), %rax
	movl	92(%rax), %edi
	callq	write@PLT
	movl	$6, %edi
	callq	spl.fn.stride@PLT
	movl	%eax, %edi
	callq	write@PLT
	movl	$3, %edi
	callq	spl.fn.affine_offset@PLT
	movl	%eax, %edi
	callq	write@PLT
	xorl	%eax, %eax
	addq	$136, %rsp
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end2:
	.size	main0, .Lfunc_end2-main0
	.cfi_endproc
                                        # -- End function
	.type	spl.global.matrix,@object       # @spl.global.matrix
	.bss
	.globl	spl.global.matrix
	.p2align	4, 0x0
spl.global.matrix:
	.zero	96
	.size	spl.global.matrix, 96

	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
	.addrsig_sym spl.fn.stride
	.addrsig_sym spl.fn.affine_offset
	.addrsig_sym spl.global.matrix
