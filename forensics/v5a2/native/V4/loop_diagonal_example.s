	.text
	.file	"loop_diagonal_example.spl.ll"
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
	movl	%ecx, 16(%rsp)                  # 4-byte Spill
	xorl	%eax, %eax
	cmpl	%ecx, %eax
	movl	%eax, 20(%rsp)                  # 4-byte Spill
	jge	.LBB0_2
.LBB0_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movl	16(%rsp), %ecx                  # 4-byte Reload
	movl	20(%rsp), %eax                  # 4-byte Reload
	movl	%eax, 8(%rsp)                   # 4-byte Spill
	addl	$1, %eax
	movl	%eax, 12(%rsp)                  # 4-byte Spill
	cmpl	%ecx, %eax
	jl	.LBB0_3
	jmp	.LBB0_4
.LBB0_2:                                # %while.end.1
	movq	spl.global.matrix@GOTPCREL(%rip), %rax
	movl	(%rax), %edi
	callq	write@PLT
	movq	spl.global.matrix@GOTPCREL(%rip), %rax
	movl	20(%rax), %edi
	callq	write@PLT
	movq	spl.global.matrix@GOTPCREL(%rip), %rax
	movl	40(%rax), %edi
	callq	write@PLT
	movq	spl.global.matrix@GOTPCREL(%rip), %rax
	movl	44(%rax), %edi
	callq	write@PLT
	movq	spl.global.matrix@GOTPCREL(%rip), %rax
	movl	24(%rax), %edi
	callq	write@PLT
	xorl	%eax, %eax
	addq	$24, %rsp
	.cfi_def_cfa_offset 8
	retq
.LBB0_3:                                # %partial.44
                                        #   in Loop: Header=BB0_1 Depth=1
	.cfi_def_cfa_offset 32
	movl	12(%rsp), %esi                  # 4-byte Reload
	movl	8(%rsp), %edx                   # 4-byte Reload
	movq	spl.global.matrix@GOTPCREL(%rip), %rax
	movslq	%edx, %rcx
	shlq	$4, %rcx
	addq	%rcx, %rax
	movl	%edx, %edi
	addl	$10, %edi
	movslq	%edx, %rcx
	movl	%edi, (%rax,%rcx,4)
	addl	$20, %edx
	movslq	%esi, %rcx
	movl	%edx, (%rax,%rcx,4)
	movq	spl.global.matrix@GOTPCREL(%rip), %rcx
	movslq	%esi, %rax
	shlq	$4, %rax
	addq	%rax, %rcx
	movl	%esi, %edx
	addl	$10, %edx
	movslq	%esi, %rax
	movl	%edx, (%rcx,%rax,4)
	movl	%esi, %eax
	addl	$1, %eax
	addl	$20, %esi
	movslq	%eax, %rdx
	movl	%esi, (%rcx,%rdx,4)
	movl	%eax, 20(%rsp)                  # 4-byte Spill
	jmp	.LBB0_1
.LBB0_4:                                # %partial.45
	movl	8(%rsp), %eax                   # 4-byte Reload
	movl	16(%rsp), %ecx                  # 4-byte Reload
	cmpl	%ecx, %eax
	jge	.LBB0_2
# %bb.5:                                # %partial.46
	movl	12(%rsp), %ecx                  # 4-byte Reload
	movl	8(%rsp), %edx                   # 4-byte Reload
	movq	spl.global.matrix@GOTPCREL(%rip), %rax
	movslq	%edx, %rsi
	shlq	$4, %rsi
	addq	%rsi, %rax
	movl	%edx, %edi
	addl	$10, %edi
	movslq	%edx, %rsi
	movl	%edi, (%rax,%rsi,4)
	addl	$20, %edx
	movslq	%ecx, %rcx
	movl	%edx, (%rax,%rcx,4)
	jmp	.LBB0_2
.Lfunc_end0:
	.size	main0, .Lfunc_end0-main0
	.cfi_endproc
                                        # -- End function
	.type	spl.global.matrix,@object       # @spl.global.matrix
	.bss
	.globl	spl.global.matrix
	.p2align	4, 0x0
spl.global.matrix:
	.zero	64
	.size	spl.global.matrix, 64

	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
	.addrsig_sym spl.global.matrix
