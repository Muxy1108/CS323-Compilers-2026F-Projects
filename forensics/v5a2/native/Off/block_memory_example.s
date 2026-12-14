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
	subq	$40, %rsp
	.cfi_def_cfa_offset 48
	callq	read@PLT
	movl	%eax, %ecx
	movl	%ecx, 12(%rsp)                  # 4-byte Spill
	movq	spl.global.data@GOTPCREL(%rip), %rax
	movq	%rax, 16(%rsp)                  # 8-byte Spill
	movq	spl.global.data@GOTPCREL(%rip), %rax
	movl	$5, (%rax)
	movq	spl.global.data@GOTPCREL(%rip), %rax
	addq	$4, %rax
	movq	%rax, 24(%rsp)                  # 8-byte Spill
	xorl	%eax, %eax
	cmpl	%ecx, %eax
	movl	%eax, %ecx
	movl	%ecx, 32(%rsp)                  # 4-byte Spill
	movl	%eax, 36(%rsp)                  # 4-byte Spill
	jge	.LBB1_2
.LBB1_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movl	36(%rsp), %eax                  # 4-byte Reload
	movl	32(%rsp), %ecx                  # 4-byte Reload
	movl	12(%rsp), %edx                  # 4-byte Reload
	movq	24(%rsp), %rsi                  # 8-byte Reload
	movq	16(%rsp), %rdi                  # 8-byte Reload
	movl	(%rdi), %r8d
	movl	%ecx, %r9d
	addl	$2, %r9d
	movl	%r9d, (%rsi)
	movl	(%rdi), %edi
	addl	%r8d, %eax
	addl	%edi, %eax
	addl	(%rsi), %eax
	addl	(%rsi), %eax
	addl	$1, %ecx
	cmpl	%edx, %ecx
	movl	%ecx, 32(%rsp)                  # 4-byte Spill
	movl	%eax, 36(%rsp)                  # 4-byte Spill
	jl	.LBB1_1
.LBB1_2:                                # %while.end.1
	movq	16(%rsp), %rax                  # 8-byte Reload
	movl	36(%rsp), %ecx                  # 4-byte Reload
	movl	%ecx, (%rsp)                    # 4-byte Spill
	movl	(%rax), %eax
	movl	%eax, 4(%rsp)                   # 4-byte Spill
	movq	spl.global.data@GOTPCREL(%rip), %rsi
	movq	%rsi, %rdi
	callq	spl.fn.mutate@PLT
	movl	(%rsp), %edi                    # 4-byte Reload
	movl	%eax, 8(%rsp)                   # 4-byte Spill
	callq	write@PLT
	movl	4(%rsp), %edi                   # 4-byte Reload
	callq	write@PLT
	movl	8(%rsp), %edi                   # 4-byte Reload
	callq	write@PLT
                                        # kill: def $ecx killed $eax
	movq	16(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %edi
	callq	write@PLT
	xorl	%eax, %eax
	addq	$40, %rsp
	.cfi_def_cfa_offset 8
	retq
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
	.addrsig_sym spl.fn.mutate
	.addrsig_sym spl.global.data
