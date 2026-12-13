	.text
	.file	"v2-block_memory.spl.ll"
	.globl	spl.fn.mutate                   # -- Begin function spl.fn.mutate
	.p2align	4, 0x90
	.type	spl.fn.mutate,@function
spl.fn.mutate:                          # @spl.fn.mutate
	.cfi_startproc
# %bb.0:                                # %entry
	movl	(%rdi), %eax
	addl	$7, %eax
	movl	%eax, (%rsi)
	retq
.Lfunc_end0:
	.size	spl.fn.mutate, .Lfunc_end0-spl.fn.mutate
	.cfi_endproc
                                        # -- End function
	.globl	main0                           # -- Begin function main0
	.p2align	4, 0x90
	.type	main0,@function
main0:                                  # @main0
	.cfi_startproc
# %bb.0:                                # %entry
	subq	$72, %rsp
	.cfi_def_cfa_offset 80
	callq	read@PLT
	movl	%eax, %ecx
	movl	%ecx, 36(%rsp)                  # 4-byte Spill
	movq	spl.global.data@GOTPCREL(%rip), %rax
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	movq	spl.global.data@GOTPCREL(%rip), %rax
	movl	$5, (%rax)
	movq	spl.global.data@GOTPCREL(%rip), %rax
	addq	$4, %rax
	movq	%rax, 48(%rsp)                  # 8-byte Spill
	xorl	%eax, %eax
	cmpl	%ecx, %eax
	movl	%eax, %ecx
	movl	%ecx, 60(%rsp)                  # 4-byte Spill
	movl	%eax, %ecx
	movl	%ecx, 64(%rsp)                  # 4-byte Spill
	movl	%eax, 68(%rsp)                  # 4-byte Spill
	jge	.LBB1_2
.LBB1_1:                                # %while.body.0
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB1_3 Depth 2
	movl	36(%rsp), %edx                  # 4-byte Reload
	movl	60(%rsp), %ecx                  # 4-byte Reload
	movl	64(%rsp), %eax                  # 4-byte Reload
	movl	%ecx, %edi
	addl	$4, %edi
	cmpl	%edx, %edi
	movl	%edx, %esi
	cmovll	%edi, %esi
	movl	%esi, 24(%rsp)                  # 4-byte Spill
	cmpl	%edx, %ecx
	movl	%eax, %edx
	movl	%edx, 68(%rsp)                  # 4-byte Spill
	movl	%ecx, 28(%rsp)                  # 4-byte Spill
	movl	%eax, 32(%rsp)                  # 4-byte Spill
	jl	.LBB1_3
.LBB1_2:                                # %while.end.1
	movq	40(%rsp), %rax                  # 8-byte Reload
	movl	68(%rsp), %edi                  # 4-byte Reload
	movl	(%rax), %ecx
	movl	%ecx, 16(%rsp)                  # 4-byte Spill
	addl	$7, %ecx
	movl	%ecx, 20(%rsp)                  # 4-byte Spill
	movl	%ecx, (%rax)
	callq	write@PLT
	movl	16(%rsp), %edi                  # 4-byte Reload
	callq	write@PLT
	movl	20(%rsp), %edi                  # 4-byte Reload
	callq	write@PLT
                                        # kill: def $ecx killed $eax
	movq	40(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %edi
	callq	write@PLT
	xorl	%eax, %eax
	addq	$72, %rsp
	.cfi_def_cfa_offset 8
	retq
.LBB1_3:                                # %block.inner.47
                                        #   Parent Loop BB1_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	.cfi_def_cfa_offset 80
	movl	24(%rsp), %ecx                  # 4-byte Reload
	movl	28(%rsp), %edx                  # 4-byte Reload
	movl	32(%rsp), %eax                  # 4-byte Reload
	movl	%eax, 8(%rsp)                   # 4-byte Spill
	movl	%edx, 12(%rsp)                  # 4-byte Spill
	cmpl	%ecx, %edx
	movl	%ecx, 60(%rsp)                  # 4-byte Spill
	movl	%eax, 64(%rsp)                  # 4-byte Spill
	jge	.LBB1_1
# %bb.4:                                # %block.body.48
                                        #   in Loop: Header=BB1_3 Depth=2
	movl	12(%rsp), %ecx                  # 4-byte Reload
	movl	8(%rsp), %eax                   # 4-byte Reload
	movq	48(%rsp), %rsi                  # 8-byte Reload
	movl	%ecx, %edx
	addl	$2, %edx
	movl	%edx, (%rsi)
	addl	$5, %eax
	addl	$5, %eax
	addl	%edx, %eax
	addl	%edx, %eax
	addl	$1, %ecx
	movl	%ecx, 28(%rsp)                  # 4-byte Spill
	movl	%eax, 32(%rsp)                  # 4-byte Spill
	jmp	.LBB1_3
.Lfunc_end1:
	.size	main0, .Lfunc_end1-main0
	.cfi_endproc
                                        # -- End function
	.type	spl.global.data,@object         # @spl.global.data
	.bss
	.globl	spl.global.data
	.p2align	2, 0x0
spl.global.data:
	.zero	16
	.size	spl.global.data, 16

	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
	.addrsig_sym spl.global.data
