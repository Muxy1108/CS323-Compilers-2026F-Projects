	.text
	.file	"final.ll"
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
	movq	spl.global.pair@GOTPCREL(%rip), %rax
	movl	$3, (%rax)
	movq	spl.global.data@GOTPCREL(%rip), %rax
	movl	$5, (%rax)
	movq	spl.global.pair@GOTPCREL(%rip), %rax
	addq	$4, %rax
	movq	%rax, 16(%rsp)                  # 8-byte Spill
	movq	spl.global.data@GOTPCREL(%rip), %rax
	addq	$4, %rax
	movq	%rax, 24(%rsp)                  # 8-byte Spill
	xorl	%eax, %eax
	cmpl	%ecx, %eax
	movl	%eax, %ecx
	movl	%ecx, 32(%rsp)                  # 4-byte Spill
	movl	%eax, 36(%rsp)                  # 4-byte Spill
	jge	.LBB0_2
.LBB0_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movl	36(%rsp), %eax                  # 4-byte Reload
	movl	32(%rsp), %ecx                  # 4-byte Reload
	movl	12(%rsp), %edx                  # 4-byte Reload
	movq	24(%rsp), %r8                   # 8-byte Reload
	movq	16(%rsp), %rsi                  # 8-byte Reload
	movl	(%rsi), %edi
	addl	$1, %edi
	movl	%edi, (%rsi)
	movl	(%r8), %esi
	addl	$1, %esi
	movl	%esi, (%r8)
	addl	$3, %eax
	addl	$5, %eax
	addl	%edi, %eax
	addl	%esi, %eax
	addl	$1, %ecx
	cmpl	%edx, %ecx
	movl	%ecx, 32(%rsp)                  # 4-byte Spill
	movl	%eax, 36(%rsp)                  # 4-byte Spill
	jl	.LBB0_1
.LBB0_2:                                # %while.end.1
	movl	36(%rsp), %edi                  # 4-byte Reload
	callq	write@PLT
	xorl	%eax, %eax
	addq	$40, %rsp
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end0:
	.size	main0, .Lfunc_end0-main0
	.cfi_endproc
                                        # -- End function
	.type	spl.global.pair,@object         # @spl.global.pair
	.bss
	.globl	spl.global.pair
	.p2align	3, 0x0
spl.global.pair:
	.zero	8
	.size	spl.global.pair, 8

	.type	spl.global.data,@object         # @spl.global.data
	.globl	spl.global.data
	.p2align	2, 0x0
spl.global.data:
	.zero	16
	.size	spl.global.data, 16

	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
	.addrsig_sym spl.global.pair
	.addrsig_sym spl.global.data
