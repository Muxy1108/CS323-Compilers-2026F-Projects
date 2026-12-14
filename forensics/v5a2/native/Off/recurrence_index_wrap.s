	.text
	.file	"recurrence_index_wrap.spl.ll"
	.globl	main0                           # -- Begin function main0
	.p2align	4, 0x90
	.type	main0,@function
main0:                                  # @main0
	.cfi_startproc
# %bb.0:                                # %entry
	subq	$40, %rsp
	.cfi_def_cfa_offset 48
	callq	read@PLT
	movl	%eax, %esi
	movl	%esi, 16(%rsp)                  # 4-byte Spill
	movq	spl.global.data@GOTPCREL(%rip), %rax
	movq	spl.global.data@GOTPCREL(%rip), %rcx
	movl	$9, (%rcx)
	movq	spl.global.data@GOTPCREL(%rip), %rcx
	movl	$20, 4(%rcx)
	movq	spl.global.data@GOTPCREL(%rip), %rcx
	movl	$33, 8(%rcx)
	movl	$2147483647, %edx               # imm = 0x7FFFFFFF
	xorl	%ecx, %ecx
	cmpl	%esi, %ecx
	movl	%edx, 20(%rsp)                  # 4-byte Spill
	movl	%ecx, %edx
	movl	%edx, 24(%rsp)                  # 4-byte Spill
	movl	%ecx, 28(%rsp)                  # 4-byte Spill
	movq	%rax, 32(%rsp)                  # 8-byte Spill
	jge	.LBB0_2
.LBB0_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movq	32(%rsp), %rax                  # 8-byte Reload
	movl	28(%rsp), %ecx                  # 4-byte Reload
	movl	24(%rsp), %edx                  # 4-byte Reload
	movl	20(%rsp), %esi                  # 4-byte Reload
	movl	16(%rsp), %edi                  # 4-byte Reload
	addl	(%rax), %ecx
	addl	$1, %esi
	addl	$1, %edx
	addq	$4, %rax
	cmpl	%edi, %edx
	movl	%esi, 20(%rsp)                  # 4-byte Spill
	movl	%edx, 24(%rsp)                  # 4-byte Spill
	movl	%ecx, 28(%rsp)                  # 4-byte Spill
	movq	%rax, 32(%rsp)                  # 8-byte Spill
	jl	.LBB0_1
.LBB0_2:                                # %while.end.1
	movl	20(%rsp), %eax                  # 4-byte Reload
	movl	28(%rsp), %edi                  # 4-byte Reload
	movl	%eax, 12(%rsp)                  # 4-byte Spill
	callq	write@PLT
	movl	12(%rsp), %edi                  # 4-byte Reload
	callq	write@PLT
	xorl	%eax, %eax
	addq	$40, %rsp
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end0:
	.size	main0, .Lfunc_end0-main0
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
