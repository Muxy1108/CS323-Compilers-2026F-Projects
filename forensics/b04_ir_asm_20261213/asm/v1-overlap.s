	.text
	.file	"v1-overlap.spl.ll"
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
	.size	spl.fn.transform, .Lfunc_end0-spl.fn.transform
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
	movl	%eax, 16(%rsp)                  # 4-byte Spill
	callq	read@PLT
	movl	16(%rsp), %ecx                  # 4-byte Reload
	movl	%eax, 20(%rsp)                  # 4-byte Spill
	movq	spl.global.a@GOTPCREL(%rip), %rax
	addq	$4, %rax
	movq	%rax, 24(%rsp)                  # 8-byte Spill
	xorl	%eax, %eax
	cmpl	%ecx, %eax
	movl	%eax, 36(%rsp)                  # 4-byte Spill
	jge	.LBB1_2
.LBB1_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movl	36(%rsp), %eax                  # 4-byte Reload
	movl	20(%rsp), %edx                  # 4-byte Reload
	movq	24(%rsp), %rsi                  # 8-byte Reload
	movl	%eax, 12(%rsp)                  # 4-byte Spill
	movq	spl.global.a@GOTPCREL(%rip), %rdi
	callq	spl.fn.transform@PLT
	movl	16(%rsp), %ecx                  # 4-byte Reload
                                        # kill: def $edx killed $eax
	movl	12(%rsp), %eax                  # 4-byte Reload
	addl	$1, %eax
	cmpl	%ecx, %eax
	movl	%eax, 36(%rsp)                  # 4-byte Spill
	jl	.LBB1_1
.LBB1_2:                                # %while.end.1
	movl	20(%rsp), %eax                  # 4-byte Reload
	movq	spl.global.a@GOTPCREL(%rip), %rcx
	movslq	%eax, %rdx
	movl	(%rcx,%rdx,4), %edi
	cltq
	callq	write@PLT
                                        # kill: def $ecx killed $eax
	movl	20(%rsp), %eax                  # 4-byte Reload
	subl	$1, %eax
	movl	%eax, 8(%rsp)                   # 4-byte Spill
	movq	spl.global.a@GOTPCREL(%rip), %rcx
	movslq	%eax, %rdx
	movl	(%rcx,%rdx,4), %edi
	cltq
	callq	write@PLT
                                        # kill: def $ecx killed $eax
	movl	8(%rsp), %eax                   # 4-byte Reload
	movq	spl.global.b@GOTPCREL(%rip), %rcx
	movslq	%eax, %rdx
	movl	(%rcx,%rdx,4), %edi
	cltq
	callq	write@PLT
	xorl	%eax, %eax
	addq	$40, %rsp
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end1:
	.size	main0, .Lfunc_end1-main0
	.cfi_endproc
                                        # -- End function
	.type	spl.global.a,@object            # @spl.global.a
	.bss
	.globl	spl.global.a
	.p2align	4, 0x0
spl.global.a:
	.zero	16388
	.size	spl.global.a, 16388

	.type	spl.global.b,@object            # @spl.global.b
	.globl	spl.global.b
	.p2align	4, 0x0
spl.global.b:
	.zero	16388
	.size	spl.global.b, 16388

	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
	.addrsig_sym spl.fn.transform
	.addrsig_sym spl.global.a
	.addrsig_sym spl.global.b
