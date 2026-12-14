	.text
	.file	"aggregate_loop_example.spl.ll"
	.globl	spl.fn.makePair                 # -- Begin function spl.fn.makePair
	.p2align	4, 0x90
	.type	spl.fn.makePair,@function
spl.fn.makePair:                        # @spl.fn.makePair
	.cfi_startproc
# %bb.0:                                # %entry
	movl	%edi, %edx
	movq	spl.global.calls@GOTPCREL(%rip), %rax
	movl	(%rax), %ecx
	incl	%ecx
	movl	%ecx, (%rax)
	movl	%edx, %eax
	incl	%eax
	imull	%edx, %edx
	retq
.Lfunc_end0:
	.size	spl.fn.makePair, .Lfunc_end0-spl.fn.makePair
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
	movl	%eax, %ecx
	movl	%ecx, 12(%rsp)                  # 4-byte Spill
	xorl	%eax, %eax
	cmpl	%ecx, %eax
	movl	%eax, %ecx
	movl	%ecx, 16(%rsp)                  # 4-byte Spill
	movl	%eax, 20(%rsp)                  # 4-byte Spill
	jge	.LBB1_2
.LBB1_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movl	20(%rsp), %eax                  # 4-byte Reload
	movl	16(%rsp), %edi                  # 4-byte Reload
	movl	%eax, (%rsp)                    # 4-byte Spill
	movl	%edi, 4(%rsp)                   # 4-byte Spill
	callq	spl.fn.makePair@PLT
	movl	4(%rsp), %edi                   # 4-byte Reload
	movl	%eax, %ecx
	movl	(%rsp), %eax                    # 4-byte Reload
	addl	%ecx, %eax
	movl	%eax, 8(%rsp)                   # 4-byte Spill
	callq	spl.fn.makePair@PLT
	movl	4(%rsp), %ecx                   # 4-byte Reload
                                        # kill: def $esi killed $eax
	movl	8(%rsp), %eax                   # 4-byte Reload
	movl	%edx, %esi
	movl	12(%rsp), %edx                  # 4-byte Reload
	addl	%esi, %eax
	addl	$1, %ecx
	cmpl	%edx, %ecx
	movl	%ecx, 16(%rsp)                  # 4-byte Spill
	movl	%eax, 20(%rsp)                  # 4-byte Spill
	jl	.LBB1_1
.LBB1_2:                                # %while.end.1
	movl	20(%rsp), %edi                  # 4-byte Reload
	callq	write@PLT
	movq	spl.global.calls@GOTPCREL(%rip), %rax
	movl	(%rax), %edi
	callq	write@PLT
	xorl	%eax, %eax
	addq	$24, %rsp
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end1:
	.size	main0, .Lfunc_end1-main0
	.cfi_endproc
                                        # -- End function
	.type	spl.global.calls,@object        # @spl.global.calls
	.bss
	.globl	spl.global.calls
	.p2align	2, 0x0
spl.global.calls:
	.long	0                               # 0x0
	.size	spl.global.calls, 4

	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
	.addrsig_sym spl.fn.makePair
	.addrsig_sym spl.global.calls
