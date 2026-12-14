	.text
	.file	"block_memory_example.spl.ll"
	.globl	spl.fn.mutate                   # -- Begin function spl.fn.mutate
	.p2align	4, 0x90
	.type	spl.fn.mutate,@function
spl.fn.mutate:                          # @spl.fn.mutate
	.cfi_startproc
# %bb.0:                                # %entry
	movl	(%rdi), %eax
	addl	$7, %eax
	movl	%eax, (%rsi)
	movl	(%rdi), %eax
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
	subq	$56, %rsp
	.cfi_def_cfa_offset 64
	callq	read@PLT
	movl	%eax, %ecx
	movl	%ecx, 20(%rsp)                  # 4-byte Spill
	movq	spl.global.data@GOTPCREL(%rip), %rax
	movq	%rax, 24(%rsp)                  # 8-byte Spill
	movq	spl.global.data@GOTPCREL(%rip), %rax
	movl	$5, (%rax)
	movq	spl.global.data@GOTPCREL(%rip), %rax
	addq	$4, %rax
	movq	%rax, 32(%rsp)                  # 8-byte Spill
	xorl	%eax, %eax
	cmpl	%ecx, %eax
	movl	%eax, %ecx
	movl	%ecx, 44(%rsp)                  # 4-byte Spill
	movl	%eax, %ecx
	movl	%ecx, 48(%rsp)                  # 4-byte Spill
	movl	%eax, 52(%rsp)                  # 4-byte Spill
	jge	.LBB1_2
.LBB1_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movl	20(%rsp), %ecx                  # 4-byte Reload
	movl	44(%rsp), %eax                  # 4-byte Reload
	movl	48(%rsp), %edx                  # 4-byte Reload
	movl	%edx, 8(%rsp)                   # 4-byte Spill
	movl	%eax, 12(%rsp)                  # 4-byte Spill
	addl	$1, %eax
	movl	%eax, 16(%rsp)                  # 4-byte Spill
	cmpl	%ecx, %eax
	jl	.LBB1_3
	jmp	.LBB1_4
.LBB1_2:                                # %while.end.1
	movq	24(%rsp), %rax                  # 8-byte Reload
	movl	52(%rsp), %edi                  # 4-byte Reload
	movl	(%rax), %ecx
	movl	%ecx, (%rsp)                    # 4-byte Spill
	addl	$7, %ecx
	movl	%ecx, 4(%rsp)                   # 4-byte Spill
	movl	%ecx, (%rax)
	callq	write@PLT
	movl	(%rsp), %edi                    # 4-byte Reload
	callq	write@PLT
	movl	4(%rsp), %edi                   # 4-byte Reload
	callq	write@PLT
                                        # kill: def $ecx killed $eax
	movq	24(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %edi
	callq	write@PLT
	xorl	%eax, %eax
	addq	$56, %rsp
	.cfi_def_cfa_offset 8
	retq
.LBB1_3:                                # %partial.52
                                        #   in Loop: Header=BB1_1 Depth=1
	.cfi_def_cfa_offset 64
	movl	16(%rsp), %ecx                  # 4-byte Reload
	movq	32(%rsp), %rsi                  # 8-byte Reload
	movl	8(%rsp), %eax                   # 4-byte Reload
	movl	12(%rsp), %edx                  # 4-byte Reload
	addl	$2, %edx
	addl	$5, %eax
	addl	$5, %eax
	addl	%edx, %eax
	addl	%edx, %eax
	movl	%ecx, %edx
	addl	$2, %edx
	movl	%edx, (%rsi)
	addl	$5, %eax
	addl	$5, %eax
	addl	%edx, %eax
	addl	%edx, %eax
	addl	$1, %ecx
	movl	%ecx, 44(%rsp)                  # 4-byte Spill
	movl	%eax, 48(%rsp)                  # 4-byte Spill
	jmp	.LBB1_1
.LBB1_4:                                # %partial.53
	movl	8(%rsp), %eax                   # 4-byte Reload
	movl	12(%rsp), %ecx                  # 4-byte Reload
	movl	20(%rsp), %edx                  # 4-byte Reload
	cmpl	%edx, %ecx
	movl	%eax, 52(%rsp)                  # 4-byte Spill
	jge	.LBB1_2
# %bb.5:                                # %partial.54
	movl	8(%rsp), %eax                   # 4-byte Reload
	movq	32(%rsp), %rdx                  # 8-byte Reload
	movl	12(%rsp), %ecx                  # 4-byte Reload
	addl	$2, %ecx
	movl	%ecx, (%rdx)
	addl	$5, %eax
	addl	$5, %eax
	addl	%ecx, %eax
	addl	%ecx, %eax
	movl	%eax, 52(%rsp)                  # 4-byte Spill
	jmp	.LBB1_2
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
