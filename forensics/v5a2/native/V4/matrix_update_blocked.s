	.text
	.file	"matrix_update_blocked.spl.ll"
	.globl	main0                           # -- Begin function main0
	.p2align	4, 0x90
	.type	main0,@function
main0:                                  # @main0
	.cfi_startproc
# %bb.0:                                # %entry
	subq	$152, %rsp
	.cfi_def_cfa_offset 160
	callq	read@PLT
	movl	%eax, %ecx
	movl	%ecx, 140(%rsp)                 # 4-byte Spill
	xorl	%eax, %eax
	cmpl	%ecx, %eax
	setl	%cl
	movb	%cl, 147(%rsp)                  # 1-byte Spill
	xorl	%eax, %eax
	testb	$1, %cl
	movl	%eax, 148(%rsp)                 # 4-byte Spill
	jne	.LBB0_1
	jmp	.LBB0_4
.LBB0_1:                                # %while.body.0
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_2 Depth 2
	movb	147(%rsp), %cl                  # 1-byte Reload
	movl	148(%rsp), %eax                 # 4-byte Reload
	movl	%eax, 116(%rsp)                 # 4-byte Spill
	movq	spl.global.left@GOTPCREL(%rip), %rdx
	movslq	%eax, %rsi
	shlq	$12, %rsi
	addq	%rsi, %rdx
	movq	%rdx, 120(%rsp)                 # 8-byte Spill
	imull	$3, %eax, %eax
	movl	%eax, 132(%rsp)                 # 4-byte Spill
	xorl	%eax, %eax
	testb	$1, %cl
	movl	%eax, 136(%rsp)                 # 4-byte Spill
	jne	.LBB0_2
	jmp	.LBB0_3
.LBB0_2:                                # %while.body.2
                                        #   Parent Loop BB0_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movl	140(%rsp), %ecx                 # 4-byte Reload
	movl	136(%rsp), %eax                 # 4-byte Reload
	movl	%eax, 108(%rsp)                 # 4-byte Spill
	addl	$1, %eax
	movl	%eax, 112(%rsp)                 # 4-byte Spill
	cmpl	%ecx, %eax
	jl	.LBB0_16
	jmp	.LBB0_17
.LBB0_3:                                # %while.end.3
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	140(%rsp), %ecx                 # 4-byte Reload
	movl	116(%rsp), %eax                 # 4-byte Reload
	addl	$1, %eax
	cmpl	%ecx, %eax
	movl	%eax, 148(%rsp)                 # 4-byte Spill
	jl	.LBB0_1
.LBB0_4:                                # %while.end.1
	movb	147(%rsp), %cl                  # 1-byte Reload
	xorl	%eax, %eax
	testb	$1, %cl
	movl	%eax, 104(%rsp)                 # 4-byte Spill
	jne	.LBB0_5
	jmp	.LBB0_8
.LBB0_5:                                # %while.body.4
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_6 Depth 2
	movb	147(%rsp), %cl                  # 1-byte Reload
	movl	104(%rsp), %edx                 # 4-byte Reload
	movl	%edx, 84(%rsp)                  # 4-byte Spill
	movq	spl.global.right@GOTPCREL(%rip), %rax
	movslq	%edx, %rdx
	shlq	$12, %rdx
	addq	%rdx, %rax
	movq	%rax, 88(%rsp)                  # 8-byte Spill
	xorl	%eax, %eax
	testb	$1, %cl
	movl	%eax, 100(%rsp)                 # 4-byte Spill
	jne	.LBB0_6
	jmp	.LBB0_7
.LBB0_6:                                # %while.body.6
                                        #   Parent Loop BB0_5 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movl	140(%rsp), %ecx                 # 4-byte Reload
	movl	100(%rsp), %eax                 # 4-byte Reload
	movl	%eax, 76(%rsp)                  # 4-byte Spill
	addl	$1, %eax
	movl	%eax, 80(%rsp)                  # 4-byte Spill
	cmpl	%ecx, %eax
	jl	.LBB0_19
	jmp	.LBB0_20
.LBB0_7:                                # %while.end.7
                                        #   in Loop: Header=BB0_5 Depth=1
	movl	140(%rsp), %ecx                 # 4-byte Reload
	movl	84(%rsp), %eax                  # 4-byte Reload
	addl	$1, %eax
	cmpl	%ecx, %eax
	movl	%eax, 104(%rsp)                 # 4-byte Spill
	jl	.LBB0_5
.LBB0_8:                                # %while.end.5
	movb	147(%rsp), %cl                  # 1-byte Reload
	xorl	%eax, %eax
	testb	$1, %cl
	movl	%eax, 72(%rsp)                  # 4-byte Spill
	jne	.LBB0_9
	jmp	.LBB0_12
.LBB0_9:                                # %while.body.8
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_13 Depth 2
                                        #     Child Loop BB0_15 Depth 2
	movb	147(%rsp), %al                  # 1-byte Reload
	movl	72(%rsp), %ecx                  # 4-byte Reload
	movl	%ecx, 68(%rsp)                  # 4-byte Spill
	testb	$1, %al
	jne	.LBB0_10
	jmp	.LBB0_11
.LBB0_10:                               # %while.body.10
                                        #   in Loop: Header=BB0_9 Depth=1
	movl	140(%rsp), %ecx                 # 4-byte Reload
	movl	68(%rsp), %edx                  # 4-byte Reload
	movq	spl.global.result@GOTPCREL(%rip), %rax
	movslq	%edx, %rsi
	shlq	$12, %rsi
	addq	%rsi, %rax
	movq	%rax, 32(%rsp)                  # 8-byte Spill
	movq	spl.global.left@GOTPCREL(%rip), %rax
	movslq	%edx, %rsi
	shlq	$12, %rsi
	addq	%rsi, %rax
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	movq	spl.global.right@GOTPCREL(%rip), %rax
	movslq	%edx, %rdx
	shlq	$12, %rdx
	addq	%rdx, %rax
	movq	%rax, 48(%rsp)                  # 8-byte Spill
	xorl	%eax, %eax
	cmpl	$16, %ecx
	movl	%eax, %ecx
	movl	%ecx, 60(%rsp)                  # 4-byte Spill
	movl	%eax, 64(%rsp)                  # 4-byte Spill
	jge	.LBB0_13
	jmp	.LBB0_15
.LBB0_11:                               # %while.end.11
                                        #   in Loop: Header=BB0_9 Depth=1
	movl	140(%rsp), %ecx                 # 4-byte Reload
	movl	68(%rsp), %eax                  # 4-byte Reload
	addl	$1, %eax
	cmpl	%ecx, %eax
	movl	%eax, 72(%rsp)                  # 4-byte Spill
	jl	.LBB0_9
.LBB0_12:                               # %while.end.9
	movq	spl.global.result@GOTPCREL(%rip), %rax
	movl	(%rax), %edi
	callq	write@PLT
                                        # kill: def $ecx killed $eax
	movl	140(%rsp), %eax                 # 4-byte Reload
	subl	$1, %eax
	movl	%eax, 28(%rsp)                  # 4-byte Spill
	movq	spl.global.result@GOTPCREL(%rip), %rcx
	movslq	%eax, %rdx
	movl	(%rcx,%rdx,4), %edi
	cltq
	callq	write@PLT
	movl	28(%rsp), %ecx                  # 4-byte Reload
	movq	spl.global.result@GOTPCREL(%rip), %rax
	movslq	%ecx, %rcx
	shlq	$12, %rcx
	addq	%rcx, %rax
	movq	%rax, 16(%rsp)                  # 8-byte Spill
	movl	(%rax), %edi
	callq	write@PLT
	movq	16(%rsp), %rcx                  # 8-byte Reload
                                        # kill: def $edx killed $eax
	movl	28(%rsp), %eax                  # 4-byte Reload
	movslq	%eax, %rdx
	movl	(%rcx,%rdx,4), %edi
	cltq
	callq	write@PLT
	xorl	%eax, %eax
	addq	$152, %rsp
	.cfi_def_cfa_offset 8
	retq
.LBB0_13:                               # %partial.110
                                        #   Parent Loop BB0_9 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	.cfi_def_cfa_offset 160
	movl	60(%rsp), %eax                  # 4-byte Reload
	movl	140(%rsp), %ecx                 # 4-byte Reload
	movq	32(%rsp), %rdx                  # 8-byte Reload
	movq	48(%rsp), %rdi                  # 8-byte Reload
	movq	40(%rsp), %r8                   # 8-byte Reload
	movslq	%eax, %rsi
	movups	(%r8,%rsi,4), %xmm4
	movups	16(%r8,%rsi,4), %xmm5
	movaps	%xmm4, %xmm0
	movaps	%xmm5, %xmm1
	movups	(%rdi,%rsi,4), %xmm3
	movups	16(%rdi,%rsi,4), %xmm2
	paddd	%xmm1, %xmm1
	paddd	%xmm5, %xmm1
	paddd	%xmm0, %xmm0
	paddd	%xmm4, %xmm0
	paddd	%xmm3, %xmm0
	paddd	%xmm2, %xmm1
	movups	%xmm1, 16(%rdx,%rsi,4)
	movups	%xmm0, (%rdx,%rsi,4)
	addl	$8, %eax
	movl	%eax, 12(%rsp)                  # 4-byte Spill
	subl	%eax, %ecx
	cmpl	$8, %ecx
	movl	%eax, 60(%rsp)                  # 4-byte Spill
	jge	.LBB0_13
# %bb.14:                               # %simd.tail.111
                                        #   in Loop: Header=BB0_9 Depth=1
	movl	12(%rsp), %eax                  # 4-byte Reload
	movl	140(%rsp), %ecx                 # 4-byte Reload
	cmpl	%ecx, %eax
	movl	%eax, 64(%rsp)                  # 4-byte Spill
	jge	.LBB0_11
.LBB0_15:                               # %simd.tail.112
                                        #   Parent Loop BB0_9 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movl	64(%rsp), %eax                  # 4-byte Reload
	movl	140(%rsp), %ecx                 # 4-byte Reload
	movq	32(%rsp), %rdx                  # 8-byte Reload
	movq	48(%rsp), %rsi                  # 8-byte Reload
	movq	40(%rsp), %rdi                  # 8-byte Reload
	movslq	%eax, %r8
	imull	$3, (%rdi,%r8,4), %edi
	movslq	%eax, %r8
	addl	(%rsi,%r8,4), %edi
	movslq	%eax, %rsi
	movl	%edi, (%rdx,%rsi,4)
	addl	$1, %eax
	cmpl	%ecx, %eax
	movl	%eax, 64(%rsp)                  # 4-byte Spill
	jl	.LBB0_15
	jmp	.LBB0_11
.LBB0_16:                               # %partial.142
                                        #   in Loop: Header=BB0_2 Depth=2
	movl	112(%rsp), %eax                 # 4-byte Reload
	movq	120(%rsp), %rcx                 # 8-byte Reload
	movl	132(%rsp), %esi                 # 4-byte Reload
	movl	108(%rsp), %edx                 # 4-byte Reload
	movl	%esi, %edi
	addl	%edx, %edi
	movslq	%edx, %rdx
	movl	%edi, (%rcx,%rdx,4)
	addl	%eax, %esi
	movslq	%eax, %rdx
	movl	%esi, (%rcx,%rdx,4)
	addl	$1, %eax
	movl	%eax, 136(%rsp)                 # 4-byte Spill
	jmp	.LBB0_2
.LBB0_17:                               # %partial.143
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	108(%rsp), %eax                 # 4-byte Reload
	movl	140(%rsp), %ecx                 # 4-byte Reload
	cmpl	%ecx, %eax
	jge	.LBB0_3
# %bb.18:                               # %partial.144
                                        #   in Loop: Header=BB0_1 Depth=1
	movq	120(%rsp), %rax                 # 8-byte Reload
	movl	108(%rsp), %ecx                 # 4-byte Reload
	movl	132(%rsp), %edx                 # 4-byte Reload
	addl	%ecx, %edx
	movslq	%ecx, %rcx
	movl	%edx, (%rax,%rcx,4)
	jmp	.LBB0_3
.LBB0_19:                               # %partial.163
                                        #   in Loop: Header=BB0_6 Depth=2
	movl	80(%rsp), %eax                  # 4-byte Reload
	movq	88(%rsp), %rcx                  # 8-byte Reload
	movl	84(%rsp), %esi                  # 4-byte Reload
	movl	76(%rsp), %edx                  # 4-byte Reload
	movl	%edx, %r8d
	shll	%r8d
	movl	%esi, %edi
	subl	%r8d, %edi
	movslq	%edx, %rdx
	movl	%edi, (%rcx,%rdx,4)
	movl	%eax, %edx
	shll	%edx
	subl	%edx, %esi
	movslq	%eax, %rdx
	movl	%esi, (%rcx,%rdx,4)
	addl	$1, %eax
	movl	%eax, 100(%rsp)                 # 4-byte Spill
	jmp	.LBB0_6
.LBB0_20:                               # %partial.164
                                        #   in Loop: Header=BB0_5 Depth=1
	movl	76(%rsp), %eax                  # 4-byte Reload
	movl	140(%rsp), %ecx                 # 4-byte Reload
	cmpl	%ecx, %eax
	jge	.LBB0_7
# %bb.21:                               # %partial.165
                                        #   in Loop: Header=BB0_5 Depth=1
	movq	88(%rsp), %rax                  # 8-byte Reload
	movl	76(%rsp), %ecx                  # 4-byte Reload
	movl	84(%rsp), %edx                  # 4-byte Reload
	movl	%ecx, %esi
	shll	%esi
	subl	%esi, %edx
	movslq	%ecx, %rcx
	movl	%edx, (%rax,%rcx,4)
	jmp	.LBB0_7
.Lfunc_end0:
	.size	main0, .Lfunc_end0-main0
	.cfi_endproc
                                        # -- End function
	.type	spl.global.left,@object         # @spl.global.left
	.bss
	.globl	spl.global.left
	.p2align	4, 0x0
spl.global.left:
	.zero	4194304
	.size	spl.global.left, 4194304

	.type	spl.global.right,@object        # @spl.global.right
	.globl	spl.global.right
	.p2align	4, 0x0
spl.global.right:
	.zero	4194304
	.size	spl.global.right, 4194304

	.type	spl.global.result,@object       # @spl.global.result
	.globl	spl.global.result
	.p2align	4, 0x0
spl.global.result:
	.zero	4194304
	.size	spl.global.result, 4194304

	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
	.addrsig_sym spl.global.left
	.addrsig_sym spl.global.right
	.addrsig_sym spl.global.result
