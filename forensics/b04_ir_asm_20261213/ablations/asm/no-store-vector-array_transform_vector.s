	.text
	.file	"no-store-vector-array_transform_vector.ll"
	.globl	main0                           # -- Begin function main0
	.p2align	4, 0x90
	.type	main0,@function
main0:                                  # @main0
	.cfi_startproc
# %bb.0:                                # %entry
	subq	$56, %rsp
	.cfi_def_cfa_offset 64
	callq	read@PLT
	movl	%eax, 24(%rsp)                  # 4-byte Spill
	callq	read@PLT
	movl	%eax, 28(%rsp)                  # 4-byte Spill
	movq	spl.global.source@GOTPCREL(%rip), %rax
	movq	%rax, %rcx
	addq	$16384, %rcx                    # imm = 0x4000
	movq	%rcx, 32(%rsp)                  # 8-byte Spill
	xorl	%ecx, %ecx
	movl	%ecx, 44(%rsp)                  # 4-byte Spill
	movq	%rax, 48(%rsp)                  # 8-byte Spill
.LBB0_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movq	48(%rsp), %rax                  # 8-byte Reload
	movl	44(%rsp), %ecx                  # 4-byte Reload
	movq	32(%rsp), %rdx                  # 8-byte Reload
	movl	%ecx, (%rax)
	addl	$1, %ecx
	addq	$4, %rax
	cmpq	%rdx, %rax
	movl	%ecx, 44(%rsp)                  # 4-byte Spill
	movq	%rax, 48(%rsp)                  # 8-byte Spill
	jne	.LBB0_1
# %bb.2:                                # %while.end.1
	movl	24(%rsp), %ecx                  # 4-byte Reload
	movl	28(%rsp), %edx                  # 4-byte Reload
	xorl	%eax, %eax
	cmpl	%edx, %eax
	setl	%al
	movb	%al, 19(%rsp)                   # 1-byte Spill
	xorl	%eax, %eax
	cmpl	%ecx, %eax
	movl	%eax, 20(%rsp)                  # 4-byte Spill
	jge	.LBB0_6
.LBB0_3:                                # %while.body.2
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_4 Depth 2
	movb	19(%rsp), %cl                   # 1-byte Reload
	movl	20(%rsp), %eax                  # 4-byte Reload
	movl	%eax, 8(%rsp)                   # 4-byte Spill
	xorl	%eax, %eax
	testb	$1, %cl
	movl	%eax, 12(%rsp)                  # 4-byte Spill
	jne	.LBB0_4
	jmp	.LBB0_5
.LBB0_4:                                # %while.body.4
                                        #   Parent Loop BB0_3 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movl	28(%rsp), %ecx                  # 4-byte Reload
	movl	12(%rsp), %eax                  # 4-byte Reload
	movl	%eax, (%rsp)                    # 4-byte Spill
	addl	$1, %eax
	movl	%eax, 4(%rsp)                   # 4-byte Spill
	cmpl	%ecx, %eax
	jl	.LBB0_7
	jmp	.LBB0_8
.LBB0_5:                                # %while.end.5
                                        #   in Loop: Header=BB0_3 Depth=1
	movl	24(%rsp), %ecx                  # 4-byte Reload
	movl	8(%rsp), %eax                   # 4-byte Reload
	addl	$1, %eax
	cmpl	%ecx, %eax
	movl	%eax, 20(%rsp)                  # 4-byte Spill
	jl	.LBB0_3
.LBB0_6:                                # %while.end.3
	movl	28(%rsp), %eax                  # 4-byte Reload
	subl	$1, %eax
	movq	spl.global.target@GOTPCREL(%rip), %rcx
	movslq	%eax, %rdx
	movl	(%rcx,%rdx,4), %edi
	cltq
	callq	write@PLT
	xorl	%eax, %eax
	addq	$56, %rsp
	.cfi_def_cfa_offset 8
	retq
.LBB0_7:                                # %partial.43
                                        #   in Loop: Header=BB0_4 Depth=2
	.cfi_def_cfa_offset 64
	movl	4(%rsp), %eax                   # 4-byte Reload
	movl	(%rsp), %edx                    # 4-byte Reload
	movq	spl.global.source@GOTPCREL(%rip), %rcx
	movslq	%edx, %rsi
	imull	$3, (%rcx,%rsi,4), %esi
	addl	$1, %esi
	movq	spl.global.target@GOTPCREL(%rip), %rcx
	movslq	%edx, %rdx
	movl	%esi, (%rcx,%rdx,4)
	movq	spl.global.source@GOTPCREL(%rip), %rcx
	movslq	%eax, %rdx
	imull	$3, (%rcx,%rdx,4), %esi
	addl	$1, %esi
	movq	spl.global.target@GOTPCREL(%rip), %rcx
	movslq	%eax, %rdx
	movl	%esi, (%rcx,%rdx,4)
	addl	$1, %eax
	movl	%eax, 12(%rsp)                  # 4-byte Spill
	jmp	.LBB0_4
.LBB0_8:                                # %partial.44
                                        #   in Loop: Header=BB0_3 Depth=1
	movl	(%rsp), %eax                    # 4-byte Reload
	movl	28(%rsp), %ecx                  # 4-byte Reload
	cmpl	%ecx, %eax
	jge	.LBB0_5
# %bb.9:                                # %partial.45
                                        #   in Loop: Header=BB0_3 Depth=1
	movl	(%rsp), %ecx                    # 4-byte Reload
	movq	spl.global.source@GOTPCREL(%rip), %rax
	movslq	%ecx, %rdx
	imull	$3, (%rax,%rdx,4), %edx
	addl	$1, %edx
	movq	spl.global.target@GOTPCREL(%rip), %rax
	movslq	%ecx, %rcx
	movl	%edx, (%rax,%rcx,4)
	jmp	.LBB0_5
.Lfunc_end0:
	.size	main0, .Lfunc_end0-main0
	.cfi_endproc
                                        # -- End function
	.type	spl.global.source,@object       # @spl.global.source
	.bss
	.globl	spl.global.source
	.p2align	4, 0x0
spl.global.source:
	.zero	16384
	.size	spl.global.source, 16384

	.type	spl.global.target,@object       # @spl.global.target
	.globl	spl.global.target
	.p2align	4, 0x0
spl.global.target:
	.zero	16384
	.size	spl.global.target, 16384

	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
	.addrsig_sym spl.global.source
	.addrsig_sym spl.global.target
