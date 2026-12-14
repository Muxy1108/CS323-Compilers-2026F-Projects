	.text
	.file	"array_alias_version_example.spl.ll"
	.globl	spl.fn.transform                # -- Begin function spl.fn.transform
	.p2align	4, 0x90
	.type	spl.fn.transform,@function
spl.fn.transform:                       # @spl.fn.transform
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
	movl	(%rax), %esi
	shll	%esi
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
	.size	spl.fn.transform, .Lfunc_end0-spl.fn.transform
	.cfi_endproc
                                        # -- End function
	.globl	main0                           # -- Begin function main0
	.p2align	4, 0x90
	.type	main0,@function
main0:                                  # @main0
	.cfi_startproc
# %bb.0:                                # %entry
	subq	$568, %rsp                      # imm = 0x238
	.cfi_def_cfa_offset 576
	callq	read@PLT
	movl	%eax, 4(%rsp)                   # 4-byte Spill
	leaq	312(%rsp), %rcx
	movq	%rcx, 8(%rsp)                   # 8-byte Spill
	leaq	56(%rsp), %rax
	movq	%rax, 16(%rsp)                  # 8-byte Spill
	movq	%rcx, %rdx
	addq	$256, %rdx                      # imm = 0x100
	movq	%rdx, 24(%rsp)                  # 8-byte Spill
	xorl	%edx, %edx
	movl	%edx, 36(%rsp)                  # 4-byte Spill
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
	movq	%rax, 48(%rsp)                  # 8-byte Spill
.LBB1_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movq	48(%rsp), %rax                  # 8-byte Reload
	movq	40(%rsp), %rcx                  # 8-byte Reload
	movl	36(%rsp), %edx                  # 4-byte Reload
	movq	24(%rsp), %rsi                  # 8-byte Reload
	addl	$1, %edx
	movl	%edx, (%rcx)
	movl	$0, (%rax)
	addq	$4, %rcx
	addq	$4, %rax
	cmpq	%rsi, %rcx
	movl	%edx, 36(%rsp)                  # 4-byte Spill
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
	movq	%rax, 48(%rsp)                  # 8-byte Spill
	jne	.LBB1_1
# %bb.2:                                # %while.end.1
	movl	4(%rsp), %edx                   # 4-byte Reload
	leaq	312(%rsp), %rdi
	leaq	56(%rsp), %rsi
	callq	spl.fn.transform@PLT
	movl	4(%rsp), %edx                   # 4-byte Reload
	leaq	312(%rsp), %rsi
	movq	%rsi, %rdi
	callq	spl.fn.transform@PLT
                                        # kill: def $ecx killed $eax
	movq	16(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %edi
	callq	write@PLT
                                        # kill: def $ecx killed $eax
	movl	4(%rsp), %eax                   # 4-byte Reload
	subl	$1, %eax
	movl	%eax, (%rsp)                    # 4-byte Spill
	movslq	%eax, %rcx
	movl	56(%rsp,%rcx,4), %edi
	cltq
	callq	write@PLT
                                        # kill: def $ecx killed $eax
	movq	8(%rsp), %rax                   # 8-byte Reload
	movl	(%rax), %edi
	callq	write@PLT
                                        # kill: def $ecx killed $eax
	movl	(%rsp), %eax                    # 4-byte Reload
	movslq	%eax, %rcx
	movl	312(%rsp,%rcx,4), %edi
	cltq
	callq	write@PLT
	xorl	%eax, %eax
	addq	$568, %rsp                      # imm = 0x238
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
	.addrsig_sym spl.fn.transform
