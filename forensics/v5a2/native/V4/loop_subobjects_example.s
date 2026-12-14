	.text
	.file	"loop_subobjects_example.spl.ll"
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
	movl	%ecx, 20(%rsp)                  # 4-byte Spill
	movq	spl.global.pair@GOTPCREL(%rip), %rax
	movq	%rax, 24(%rsp)                  # 8-byte Spill
	movq	spl.global.pair@GOTPCREL(%rip), %rax
	movl	$3, (%rax)
	movq	spl.global.data@GOTPCREL(%rip), %rax
	movq	%rax, 32(%rsp)                  # 8-byte Spill
	movq	spl.global.data@GOTPCREL(%rip), %rax
	movl	$5, (%rax)
	movq	spl.global.pair@GOTPCREL(%rip), %rax
	addq	$4, %rax
	movq	%rax, 40(%rsp)                  # 8-byte Spill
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
	jge	.LBB0_2
.LBB0_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movl	20(%rsp), %ecx                  # 4-byte Reload
	movl	60(%rsp), %eax                  # 4-byte Reload
	movl	64(%rsp), %edx                  # 4-byte Reload
	movl	%edx, 8(%rsp)                   # 4-byte Spill
	movl	%eax, 12(%rsp)                  # 4-byte Spill
	addl	$1, %eax
	movl	%eax, 16(%rsp)                  # 4-byte Spill
	cmpl	%ecx, %eax
	jl	.LBB0_3
	jmp	.LBB0_4
.LBB0_2:                                # %while.end.1
	movl	68(%rsp), %edi                  # 4-byte Reload
	callq	write@PLT
	xorl	%eax, %eax
	addq	$72, %rsp
	.cfi_def_cfa_offset 8
	retq
.LBB0_3:                                # %partial.37
                                        #   in Loop: Header=BB0_1 Depth=1
	.cfi_def_cfa_offset 80
	movl	16(%rsp), %ecx                  # 4-byte Reload
	movq	48(%rsp), %rdi                  # 8-byte Reload
	movq	40(%rsp), %r8                   # 8-byte Reload
	movl	8(%rsp), %eax                   # 4-byte Reload
	movl	(%r8), %esi
	addl	$1, %esi
	movl	(%rdi), %edx
	addl	$1, %edx
	addl	$3, %eax
	addl	$5, %eax
	addl	%esi, %eax
	addl	%edx, %eax
	addl	$1, %esi
	movl	%esi, (%r8)
	addl	$1, %edx
	movl	%edx, (%rdi)
	addl	$3, %eax
	addl	$5, %eax
	addl	%esi, %eax
	addl	%edx, %eax
	addl	$1, %ecx
	movl	%ecx, 60(%rsp)                  # 4-byte Spill
	movl	%eax, 64(%rsp)                  # 4-byte Spill
	jmp	.LBB0_1
.LBB0_4:                                # %partial.38
	movl	8(%rsp), %eax                   # 4-byte Reload
	movl	12(%rsp), %ecx                  # 4-byte Reload
	movl	20(%rsp), %edx                  # 4-byte Reload
	cmpl	%edx, %ecx
	movl	%eax, 68(%rsp)                  # 4-byte Spill
	jge	.LBB0_2
# %bb.5:                                # %partial.39
	movq	32(%rsp), %rsi                  # 8-byte Reload
	movq	24(%rsp), %rdi                  # 8-byte Reload
	movl	8(%rsp), %eax                   # 4-byte Reload
	movq	48(%rsp), %r8                   # 8-byte Reload
	movq	40(%rsp), %rcx                  # 8-byte Reload
	movl	(%rcx), %edx
	addl	$1, %edx
	movl	%edx, (%rcx)
	movl	(%r8), %ecx
	addl	$1, %ecx
	movl	%ecx, (%r8)
	addl	(%rdi), %eax
	addl	(%rsi), %eax
	addl	%edx, %eax
	addl	%ecx, %eax
	movl	%eax, 68(%rsp)                  # 4-byte Spill
	jmp	.LBB0_2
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
