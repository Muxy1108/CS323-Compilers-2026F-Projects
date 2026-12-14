	.text
	.file	"array_unaligned_fallback_example.spl.ll"
	.globl	spl.fn.copy_values              # -- Begin function spl.fn.copy_values
	.p2align	4, 0x90
	.type	spl.fn.copy_values,@function
spl.fn.copy_values:                     # @spl.fn.copy_values
	.cfi_startproc
# %bb.0:                                # %entry
	movslq	%edx, %rcx
	shlq	$2, %rcx
	movq	%rsi, %rax
	addq	%rcx, %rax
	movq	%rax, -24(%rsp)                 # 8-byte Spill
	xorl	%eax, %eax
	cmpl	%edx, %eax
	movq	%rsi, -16(%rsp)                 # 8-byte Spill
	movq	%rdi, -8(%rsp)                  # 8-byte Spill
	jge	.LBB0_2
.LBB0_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movq	-8(%rsp), %rax                  # 8-byte Reload
	movq	-16(%rsp), %rcx                 # 8-byte Reload
	movq	-24(%rsp), %rdx                 # 8-byte Reload
	imull	$3, (%rax), %esi
	addl	$1, %esi
	movl	%esi, (%rcx)
	addq	$4, %rcx
	addq	$4, %rax
	cmpq	%rdx, %rcx
	movq	%rcx, -16(%rsp)                 # 8-byte Spill
	movq	%rax, -8(%rsp)                  # 8-byte Spill
	jne	.LBB0_1
.LBB0_2:                                # %while.end.1
	xorl	%eax, %eax
	retq
.Lfunc_end0:
	.size	spl.fn.copy_values, .Lfunc_end0-spl.fn.copy_values
	.cfi_endproc
                                        # -- End function
	.globl	main0                           # -- Begin function main0
	.p2align	4, 0x90
	.type	main0,@function
main0:                                  # @main0
	.cfi_startproc
# %bb.0:                                # %entry
	subq	$552, %rsp                      # imm = 0x228
	.cfi_def_cfa_offset 560
	callq	read@PLT
	movl	%eax, 4(%rsp)                   # 4-byte Spill
	leaq	296(%rsp), %rcx
	leaq	40(%rsp), %rax
	movq	%rcx, %rdx
	addq	$256, %rdx                      # imm = 0x100
	movq	%rdx, 8(%rsp)                   # 8-byte Spill
	xorl	%edx, %edx
	movl	%edx, 20(%rsp)                  # 4-byte Spill
	movq	%rcx, 24(%rsp)                  # 8-byte Spill
	movq	%rax, 32(%rsp)                  # 8-byte Spill
.LBB1_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movq	32(%rsp), %rax                  # 8-byte Reload
	movq	24(%rsp), %rcx                  # 8-byte Reload
	movl	20(%rsp), %edx                  # 4-byte Reload
	movq	8(%rsp), %rsi                   # 8-byte Reload
	movl	%edx, %edi
	addl	$7, %edi
	movl	%edi, (%rcx)
	movl	$-1, (%rax)
	addl	$1, %edx
	addq	$4, %rcx
	addq	$4, %rax
	cmpq	%rsi, %rcx
	movl	%edx, 20(%rsp)                  # 4-byte Spill
	movq	%rcx, 24(%rsp)                  # 8-byte Spill
	movq	%rax, 32(%rsp)                  # 8-byte Spill
	jne	.LBB1_1
# %bb.2:                                # %while.end.1
	movl	4(%rsp), %edx                   # 4-byte Reload
	leaq	296(%rsp), %rdi
	addq	$4, %rdi
	leaq	40(%rsp), %rsi
	addq	$4, %rsi
	callq	spl.fn.copy_values@PLT
	movl	44(%rsp), %edi
	callq	write@PLT
                                        # kill: def $ecx killed $eax
	movl	4(%rsp), %eax                   # 4-byte Reload
	movslq	%eax, %rcx
	movl	40(%rsp,%rcx,4), %edi
	cltq
	callq	write@PLT
	xorl	%eax, %eax
	addq	$552, %rsp                      # imm = 0x228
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
	.addrsig_sym spl.fn.copy_values
