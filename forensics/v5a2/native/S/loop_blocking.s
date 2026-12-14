	.text
	.file	"loop_blocking.spl.ll"
	.globl	main0                           # -- Begin function main0
	.p2align	4, 0x90
	.type	main0,@function
main0:                                  # @main0
	.cfi_startproc
# %bb.0:                                # %entry
	subq	$72, %rsp
	.cfi_def_cfa_offset 80
	callq	read@PLT
	movl	%eax, %esi
	movl	%esi, 12(%rsp)                  # 4-byte Spill
	movq	spl.global.left@GOTPCREL(%rip), %rax
	movq	%rax, 16(%rsp)                  # 8-byte Spill
	movq	spl.global.right@GOTPCREL(%rip), %rcx
	movq	%rcx, 24(%rsp)                  # 8-byte Spill
	movslq	%esi, %rdi
	shlq	$2, %rdi
	movq	%rax, %rdx
	addq	%rdi, %rdx
	movq	%rdx, 32(%rsp)                  # 8-byte Spill
	xorl	%edx, %edx
	cmpl	%esi, %edx
	movl	%edx, 44(%rsp)                  # 4-byte Spill
	movq	%rax, %rdx
	movq	%rdx, 48(%rsp)                  # 8-byte Spill
	movq	%rcx, 56(%rsp)                  # 8-byte Spill
	movq	%rax, 64(%rsp)                  # 8-byte Spill
	jge	.LBB0_2
.LBB0_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movq	64(%rsp), %rax                  # 8-byte Reload
	movq	56(%rsp), %rcx                  # 8-byte Reload
	movq	48(%rsp), %rdx                  # 8-byte Reload
	movl	44(%rsp), %r8d                  # 4-byte Reload
	movq	32(%rsp), %rdi                  # 8-byte Reload
	movl	%r8d, %esi
	addl	$1, %esi
	movl	%esi, (%rdx)
	addl	(%rax), %r8d
	movl	%r8d, (%rcx)
	addq	$4, %rdx
	addq	$4, %rcx
	addq	$4, %rax
	cmpq	%rdi, %rdx
	movl	%esi, 44(%rsp)                  # 4-byte Spill
	movq	%rdx, 48(%rsp)                  # 8-byte Spill
	movq	%rcx, 56(%rsp)                  # 8-byte Spill
	movq	%rax, 64(%rsp)                  # 8-byte Spill
	jne	.LBB0_1
.LBB0_2:                                # %while.end.1
	movq	16(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %edi
	callq	write@PLT
                                        # kill: def $ecx killed $eax
	movq	24(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %edi
	callq	write@PLT
                                        # kill: def $ecx killed $eax
	movl	12(%rsp), %eax                  # 4-byte Reload
	subl	$1, %eax
	movl	%eax, 8(%rsp)                   # 4-byte Spill
	movq	spl.global.left@GOTPCREL(%rip), %rcx
	movslq	%eax, %rdx
	movl	(%rcx,%rdx,4), %edi
	cltq
	callq	write@PLT
                                        # kill: def $ecx killed $eax
	movl	8(%rsp), %eax                   # 4-byte Reload
	movq	spl.global.right@GOTPCREL(%rip), %rcx
	movslq	%eax, %rdx
	movl	(%rcx,%rdx,4), %edi
	cltq
	callq	write@PLT
	xorl	%eax, %eax
	addq	$72, %rsp
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end0:
	.size	main0, .Lfunc_end0-main0
	.cfi_endproc
                                        # -- End function
	.type	spl.global.left,@object         # @spl.global.left
	.bss
	.globl	spl.global.left
	.p2align	4, 0x0
spl.global.left:
	.zero	4000000
	.size	spl.global.left, 4000000

	.type	spl.global.right,@object        # @spl.global.right
	.globl	spl.global.right
	.p2align	4, 0x0
spl.global.right:
	.zero	4000000
	.size	spl.global.right, 4000000

	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
	.addrsig_sym spl.global.left
	.addrsig_sym spl.global.right
