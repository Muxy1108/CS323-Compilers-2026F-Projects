	.text
	.file	"loop_fusion.spl.ll"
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
	movl	%ecx, 28(%rsp)                  # 4-byte Spill
	xorl	%eax, %eax
	cmpl	%ecx, %eax
	setl	%cl
	movb	%cl, 35(%rsp)                   # 1-byte Spill
	xorl	%eax, %eax
	testb	$1, %cl
	movl	%eax, 36(%rsp)                  # 4-byte Spill
	jne	.LBB0_1
	jmp	.LBB0_2
.LBB0_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movl	28(%rsp), %ecx                  # 4-byte Reload
	movl	36(%rsp), %eax                  # 4-byte Reload
	movl	%eax, 20(%rsp)                  # 4-byte Spill
	addl	$1, %eax
	movl	%eax, 24(%rsp)                  # 4-byte Spill
	cmpl	%ecx, %eax
	jl	.LBB0_5
	jmp	.LBB0_6
.LBB0_2:                                # %while.end.1
	movb	35(%rsp), %cl                   # 1-byte Reload
	xorl	%eax, %eax
	testb	$1, %cl
	movl	%eax, 16(%rsp)                  # 4-byte Spill
	jne	.LBB0_3
	jmp	.LBB0_4
.LBB0_3:                                # %while.body.2
                                        # =>This Inner Loop Header: Depth=1
	movl	28(%rsp), %ecx                  # 4-byte Reload
	movl	16(%rsp), %eax                  # 4-byte Reload
	movl	%eax, 8(%rsp)                   # 4-byte Spill
	addl	$1, %eax
	movl	%eax, 12(%rsp)                  # 4-byte Spill
	cmpl	%ecx, %eax
	jl	.LBB0_8
	jmp	.LBB0_9
.LBB0_4:                                # %while.end.3
	movq	spl.global.left@GOTPCREL(%rip), %rax
	movl	(%rax), %edi
	callq	write@PLT
	movq	spl.global.right@GOTPCREL(%rip), %rax
	movl	(%rax), %edi
	callq	write@PLT
                                        # kill: def $ecx killed $eax
	movl	28(%rsp), %eax                  # 4-byte Reload
	subl	$1, %eax
	movl	%eax, 4(%rsp)                   # 4-byte Spill
	movq	spl.global.left@GOTPCREL(%rip), %rcx
	movslq	%eax, %rdx
	movl	(%rcx,%rdx,4), %edi
	cltq
	callq	write@PLT
                                        # kill: def $ecx killed $eax
	movl	4(%rsp), %eax                   # 4-byte Reload
	movq	spl.global.right@GOTPCREL(%rip), %rcx
	movslq	%eax, %rdx
	movl	(%rcx,%rdx,4), %edi
	cltq
	callq	write@PLT
	xorl	%eax, %eax
	addq	$40, %rsp
	.cfi_def_cfa_offset 8
	retq
.LBB0_5:                                # %partial.43
                                        #   in Loop: Header=BB0_1 Depth=1
	.cfi_def_cfa_offset 48
	movl	24(%rsp), %edx                  # 4-byte Reload
	movl	20(%rsp), %ecx                  # 4-byte Reload
	movq	spl.global.left@GOTPCREL(%rip), %rax
	movslq	%ecx, %rcx
	movl	%edx, (%rax,%rcx,4)
	movl	%edx, %eax
	addl	$1, %eax
	movq	spl.global.left@GOTPCREL(%rip), %rcx
	movslq	%edx, %rdx
	movl	%eax, (%rcx,%rdx,4)
	movl	%eax, 36(%rsp)                  # 4-byte Spill
	jmp	.LBB0_1
.LBB0_6:                                # %partial.44
	movl	20(%rsp), %eax                  # 4-byte Reload
	movl	28(%rsp), %ecx                  # 4-byte Reload
	cmpl	%ecx, %eax
	jge	.LBB0_2
# %bb.7:                                # %partial.45
	movl	24(%rsp), %edx                  # 4-byte Reload
	movl	20(%rsp), %ecx                  # 4-byte Reload
	movq	spl.global.left@GOTPCREL(%rip), %rax
	movslq	%ecx, %rcx
	movl	%edx, (%rax,%rcx,4)
	jmp	.LBB0_2
.LBB0_8:                                # %partial.58
                                        #   in Loop: Header=BB0_3 Depth=1
	movl	12(%rsp), %eax                  # 4-byte Reload
	movl	8(%rsp), %edx                   # 4-byte Reload
	movl	%edx, %esi
	addl	$2, %esi
	movq	spl.global.right@GOTPCREL(%rip), %rcx
	movslq	%edx, %rdx
	movl	%esi, (%rcx,%rdx,4)
	movl	%eax, %esi
	addl	$2, %esi
	movq	spl.global.right@GOTPCREL(%rip), %rcx
	movslq	%eax, %rdx
	movl	%esi, (%rcx,%rdx,4)
	addl	$1, %eax
	movl	%eax, 16(%rsp)                  # 4-byte Spill
	jmp	.LBB0_3
.LBB0_9:                                # %partial.59
	movl	8(%rsp), %eax                   # 4-byte Reload
	movl	28(%rsp), %ecx                  # 4-byte Reload
	cmpl	%ecx, %eax
	jge	.LBB0_4
# %bb.10:                               # %partial.60
	movl	8(%rsp), %ecx                   # 4-byte Reload
	movl	%ecx, %edx
	addl	$2, %edx
	movq	spl.global.right@GOTPCREL(%rip), %rax
	movslq	%ecx, %rcx
	movl	%edx, (%rax,%rcx,4)
	jmp	.LBB0_4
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
