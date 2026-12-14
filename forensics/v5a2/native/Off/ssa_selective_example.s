	.text
	.file	"ssa_selective_example.spl.ll"
	.globl	spl.fn.tick                     # -- Begin function spl.fn.tick
	.p2align	4, 0x90
	.type	spl.fn.tick,@function
spl.fn.tick:                            # @spl.fn.tick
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
	.size	spl.fn.tick, .Lfunc_end0-spl.fn.tick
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
	movl	$0, 20(%rsp)
	cmpl	$0, %eax
	movl	%eax, 16(%rsp)                  # 4-byte Spill
	je	.LBB1_8
.LBB1_1:                                # %while.body.0
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB1_2 Depth 2
	movl	16(%rsp), %eax                  # 4-byte Reload
	movl	%eax, 8(%rsp)                   # 4-byte Spill
	movl	$3, %eax
	movl	%eax, 12(%rsp)                  # 4-byte Spill
.LBB1_2:                                # %while.body.2
                                        #   Parent Loop BB1_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movl	12(%rsp), %eax                  # 4-byte Reload
	movl	%eax, 4(%rsp)                   # 4-byte Spill
	cmpl	$2, %eax
	jne	.LBB1_5
# %bb.3:                                # %logic.rhs.7
                                        #   in Loop: Header=BB1_2 Depth=2
	movl	8(%rsp), %eax                   # 4-byte Reload
	cmpl	$1, %eax
	jle	.LBB1_5
# %bb.4:                                # %if.then.4
                                        #   in Loop: Header=BB1_2 Depth=2
	movl	8(%rsp), %edi                   # 4-byte Reload
	callq	spl.fn.tick@PLT
                                        # kill: def $ecx killed $eax
	movl	8(%rsp), %eax                   # 4-byte Reload
	addl	%eax, %eax
	movl	%eax, 20(%rsp)
	jmp	.LBB1_6
.LBB1_5:                                # %if.else.6
                                        #   in Loop: Header=BB1_2 Depth=2
	movl	4(%rsp), %eax                   # 4-byte Reload
	addl	20(%rsp), %eax
	movl	%eax, 20(%rsp)
.LBB1_6:                                # %if.end.5
                                        #   in Loop: Header=BB1_2 Depth=2
	movl	4(%rsp), %eax                   # 4-byte Reload
	subl	$1, %eax
	cmpl	$0, %eax
	movl	%eax, 12(%rsp)                  # 4-byte Spill
	jg	.LBB1_2
# %bb.7:                                # %while.end.3
                                        #   in Loop: Header=BB1_1 Depth=1
	movl	8(%rsp), %eax                   # 4-byte Reload
	subl	$1, %eax
	cmpl	$0, %eax
	movl	%eax, 16(%rsp)                  # 4-byte Spill
	jne	.LBB1_1
.LBB1_8:                                # %while.end.1
	movl	20(%rsp), %edi
	callq	write@PLT
	xorl	%eax, %eax
	addq	$24, %rsp
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end1:
	.size	main0, .Lfunc_end1-main0
	.cfi_endproc
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
	.addrsig_sym spl.fn.tick
