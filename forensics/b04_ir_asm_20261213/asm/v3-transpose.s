	.text
	.file	"v3-transpose.spl.ll"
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
	movl	%ecx, 60(%rsp)                  # 4-byte Spill
	xorl	%eax, %eax
	cmpl	%ecx, %eax
	setl	%cl
	movb	%cl, 67(%rsp)                   # 1-byte Spill
	xorl	%eax, %eax
	testb	$1, %cl
	movl	%eax, 68(%rsp)                  # 4-byte Spill
	jne	.LBB0_1
	jmp	.LBB0_4
.LBB0_1:                                # %while.body.0
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_2 Depth 2
	movb	67(%rsp), %cl                   # 1-byte Reload
	movl	68(%rsp), %edx                  # 4-byte Reload
	movl	%edx, 44(%rsp)                  # 4-byte Spill
	movq	spl.global.a@GOTPCREL(%rip), %rax
	movslq	%edx, %rdx
	shlq	$12, %rdx
	addq	%rdx, %rax
	movq	%rax, 48(%rsp)                  # 8-byte Spill
	xorl	%eax, %eax
	testb	$1, %cl
	movl	%eax, 56(%rsp)                  # 4-byte Spill
	jne	.LBB0_2
	jmp	.LBB0_3
.LBB0_2:                                # %while.body.2
                                        #   Parent Loop BB0_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movl	60(%rsp), %ecx                  # 4-byte Reload
	movl	56(%rsp), %eax                  # 4-byte Reload
	movl	%eax, 36(%rsp)                  # 4-byte Spill
	addl	$1, %eax
	movl	%eax, 40(%rsp)                  # 4-byte Spill
	cmpl	%ecx, %eax
	jl	.LBB0_9
	jmp	.LBB0_10
.LBB0_3:                                # %while.end.3
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	60(%rsp), %ecx                  # 4-byte Reload
	movl	44(%rsp), %eax                  # 4-byte Reload
	addl	$1, %eax
	cmpl	%ecx, %eax
	movl	%eax, 68(%rsp)                  # 4-byte Spill
	jl	.LBB0_1
.LBB0_4:                                # %while.end.1
	movb	67(%rsp), %cl                   # 1-byte Reload
	xorl	%eax, %eax
	testb	$1, %cl
	movl	%eax, 32(%rsp)                  # 4-byte Spill
	jne	.LBB0_5
	jmp	.LBB0_8
.LBB0_5:                                # %while.body.4
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_6 Depth 2
	movb	67(%rsp), %cl                   # 1-byte Reload
	movl	32(%rsp), %edx                  # 4-byte Reload
	movl	%edx, 12(%rsp)                  # 4-byte Spill
	movq	spl.global.a@GOTPCREL(%rip), %rax
	movslq	%edx, %rdx
	shlq	$12, %rdx
	addq	%rdx, %rax
	movq	%rax, 16(%rsp)                  # 8-byte Spill
	xorl	%eax, %eax
	testb	$1, %cl
	movl	%eax, 28(%rsp)                  # 4-byte Spill
	jne	.LBB0_6
	jmp	.LBB0_7
.LBB0_6:                                # %while.body.6
                                        #   Parent Loop BB0_5 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movl	60(%rsp), %ecx                  # 4-byte Reload
	movl	28(%rsp), %eax                  # 4-byte Reload
	movl	%eax, 4(%rsp)                   # 4-byte Spill
	addl	$1, %eax
	movl	%eax, 8(%rsp)                   # 4-byte Spill
	cmpl	%ecx, %eax
	jl	.LBB0_12
	jmp	.LBB0_13
.LBB0_7:                                # %while.end.7
                                        #   in Loop: Header=BB0_5 Depth=1
	movl	60(%rsp), %ecx                  # 4-byte Reload
	movl	12(%rsp), %eax                  # 4-byte Reload
	addl	$1, %eax
	cmpl	%ecx, %eax
	movl	%eax, 32(%rsp)                  # 4-byte Spill
	jl	.LBB0_5
.LBB0_8:                                # %while.end.5
	movl	60(%rsp), %ecx                  # 4-byte Reload
	subl	$1, %ecx
	movq	spl.global.b@GOTPCREL(%rip), %rax
	movslq	%ecx, %rcx
	shlq	$12, %rcx
	addq	%rcx, %rax
	movl	(%rax), %edi
	callq	write@PLT
	xorl	%eax, %eax
	addq	$72, %rsp
	.cfi_def_cfa_offset 8
	retq
.LBB0_9:                                # %partial.59
                                        #   in Loop: Header=BB0_2 Depth=2
	.cfi_def_cfa_offset 80
	movl	40(%rsp), %eax                  # 4-byte Reload
	movq	48(%rsp), %rcx                  # 8-byte Reload
	movl	44(%rsp), %esi                  # 4-byte Reload
	movl	36(%rsp), %edx                  # 4-byte Reload
	movl	%esi, %edi
	addl	%edx, %edi
	movslq	%edx, %rdx
	movl	%edi, (%rcx,%rdx,4)
	addl	%eax, %esi
	movslq	%eax, %rdx
	movl	%esi, (%rcx,%rdx,4)
	addl	$1, %eax
	movl	%eax, 56(%rsp)                  # 4-byte Spill
	jmp	.LBB0_2
.LBB0_10:                               # %partial.60
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	36(%rsp), %eax                  # 4-byte Reload
	movl	60(%rsp), %ecx                  # 4-byte Reload
	cmpl	%ecx, %eax
	jge	.LBB0_3
# %bb.11:                               # %partial.61
                                        #   in Loop: Header=BB0_1 Depth=1
	movq	48(%rsp), %rax                  # 8-byte Reload
	movl	36(%rsp), %ecx                  # 4-byte Reload
	movl	44(%rsp), %edx                  # 4-byte Reload
	addl	%ecx, %edx
	movslq	%ecx, %rcx
	movl	%edx, (%rax,%rcx,4)
	jmp	.LBB0_3
.LBB0_12:                               # %partial.77
                                        #   in Loop: Header=BB0_6 Depth=2
	movl	8(%rsp), %eax                   # 4-byte Reload
	movl	12(%rsp), %edx                  # 4-byte Reload
	movq	16(%rsp), %rsi                  # 8-byte Reload
	movl	4(%rsp), %r9d                   # 4-byte Reload
	movq	spl.global.b@GOTPCREL(%rip), %rcx
	movslq	%r9d, %rdi
	shlq	$12, %rdi
	addq	%rdi, %rcx
	movslq	%r9d, %rdi
	movl	(%rsi,%rdi,4), %r8d
	movslq	%edx, %rdi
	movslq	%r9d, %r9
	movl	%r8d, (%rcx,%rdi,4)
	movq	spl.global.b@GOTPCREL(%rip), %rcx
	movslq	%eax, %rdi
	shlq	$12, %rdi
	addq	%rdi, %rcx
	movslq	%eax, %rdi
	movl	(%rsi,%rdi,4), %esi
	movslq	%edx, %rdx
	movslq	%eax, %rdi
	movl	%esi, (%rcx,%rdx,4)
	addl	$1, %eax
	movl	%eax, 28(%rsp)                  # 4-byte Spill
	jmp	.LBB0_6
.LBB0_13:                               # %partial.78
                                        #   in Loop: Header=BB0_5 Depth=1
	movl	4(%rsp), %eax                   # 4-byte Reload
	movl	60(%rsp), %ecx                  # 4-byte Reload
	cmpl	%ecx, %eax
	jge	.LBB0_7
# %bb.14:                               # %partial.79
                                        #   in Loop: Header=BB0_5 Depth=1
	movl	4(%rsp), %esi                   # 4-byte Reload
	movl	12(%rsp), %ecx                  # 4-byte Reload
	movq	16(%rsp), %rdx                  # 8-byte Reload
	movq	spl.global.b@GOTPCREL(%rip), %rax
	movslq	%esi, %rdi
	shlq	$12, %rdi
	addq	%rdi, %rax
	movslq	%esi, %rdi
	movl	(%rdx,%rdi,4), %edx
	movslq	%ecx, %rcx
	movslq	%esi, %rsi
	movl	%edx, (%rax,%rcx,4)
	jmp	.LBB0_7
.Lfunc_end0:
	.size	main0, .Lfunc_end0-main0
	.cfi_endproc
                                        # -- End function
	.type	spl.global.a,@object            # @spl.global.a
	.bss
	.globl	spl.global.a
	.p2align	4, 0x0
spl.global.a:
	.zero	4194304
	.size	spl.global.a, 4194304

	.type	spl.global.b,@object            # @spl.global.b
	.globl	spl.global.b
	.p2align	4, 0x0
spl.global.b:
	.zero	4194304
	.size	spl.global.b, 4194304

	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
	.addrsig_sym spl.global.a
	.addrsig_sym spl.global.b
