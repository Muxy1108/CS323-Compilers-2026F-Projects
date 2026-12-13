	.text
	.file	"matrix_update_blocked.ll"
	.globl	main0                           # -- Begin function main0
	.p2align	4, 0x90
	.type	main0,@function
main0:                                  # @main0
	.cfi_startproc
# %bb.0:                                # %entry
	subq	$216, %rsp
	.cfi_def_cfa_offset 224
	callq	read@PLT
	movl	%eax, %ecx
	movl	%ecx, 204(%rsp)                 # 4-byte Spill
	xorl	%eax, %eax
	cmpl	%ecx, %eax
	setl	%cl
	movb	%cl, 211(%rsp)                  # 1-byte Spill
	xorl	%eax, %eax
	testb	$1, %cl
	movl	%eax, 212(%rsp)                 # 4-byte Spill
	jne	.LBB0_1
	jmp	.LBB0_4
.LBB0_1:                                # %while.body.0
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_2 Depth 2
	movb	211(%rsp), %cl                  # 1-byte Reload
	movl	212(%rsp), %eax                 # 4-byte Reload
	movl	%eax, 180(%rsp)                 # 4-byte Spill
	movq	spl.global.left@GOTPCREL(%rip), %rdx
	movslq	%eax, %rsi
	shlq	$12, %rsi
	addq	%rsi, %rdx
	movq	%rdx, 184(%rsp)                 # 8-byte Spill
	imull	$3, %eax, %eax
	movl	%eax, 196(%rsp)                 # 4-byte Spill
	xorl	%eax, %eax
	testb	$1, %cl
	movl	%eax, 200(%rsp)                 # 4-byte Spill
	jne	.LBB0_2
	jmp	.LBB0_3
.LBB0_2:                                # %while.body.2
                                        #   Parent Loop BB0_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movl	204(%rsp), %ecx                 # 4-byte Reload
	movl	200(%rsp), %eax                 # 4-byte Reload
	movl	%eax, 172(%rsp)                 # 4-byte Spill
	addl	$1, %eax
	movl	%eax, 176(%rsp)                 # 4-byte Spill
	cmpl	%ecx, %eax
	jl	.LBB0_16
	jmp	.LBB0_17
.LBB0_3:                                # %while.end.3
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	204(%rsp), %ecx                 # 4-byte Reload
	movl	180(%rsp), %eax                 # 4-byte Reload
	addl	$1, %eax
	cmpl	%ecx, %eax
	movl	%eax, 212(%rsp)                 # 4-byte Spill
	jl	.LBB0_1
.LBB0_4:                                # %while.end.1
	movb	211(%rsp), %cl                  # 1-byte Reload
	xorl	%eax, %eax
	testb	$1, %cl
	movl	%eax, 168(%rsp)                 # 4-byte Spill
	jne	.LBB0_5
	jmp	.LBB0_8
.LBB0_5:                                # %while.body.4
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_6 Depth 2
	movb	211(%rsp), %cl                  # 1-byte Reload
	movl	168(%rsp), %edx                 # 4-byte Reload
	movl	%edx, 148(%rsp)                 # 4-byte Spill
	movq	spl.global.right@GOTPCREL(%rip), %rax
	movslq	%edx, %rdx
	shlq	$12, %rdx
	addq	%rdx, %rax
	movq	%rax, 152(%rsp)                 # 8-byte Spill
	xorl	%eax, %eax
	testb	$1, %cl
	movl	%eax, 164(%rsp)                 # 4-byte Spill
	jne	.LBB0_6
	jmp	.LBB0_7
.LBB0_6:                                # %while.body.6
                                        #   Parent Loop BB0_5 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movl	204(%rsp), %ecx                 # 4-byte Reload
	movl	164(%rsp), %eax                 # 4-byte Reload
	movl	%eax, 140(%rsp)                 # 4-byte Spill
	addl	$1, %eax
	movl	%eax, 144(%rsp)                 # 4-byte Spill
	cmpl	%ecx, %eax
	jl	.LBB0_19
	jmp	.LBB0_20
.LBB0_7:                                # %while.end.7
                                        #   in Loop: Header=BB0_5 Depth=1
	movl	204(%rsp), %ecx                 # 4-byte Reload
	movl	148(%rsp), %eax                 # 4-byte Reload
	addl	$1, %eax
	cmpl	%ecx, %eax
	movl	%eax, 168(%rsp)                 # 4-byte Spill
	jl	.LBB0_5
.LBB0_8:                                # %while.end.5
	movb	211(%rsp), %dil                 # 1-byte Reload
	movq	spl.global.left@GOTPCREL(%rip), %rdx
	movq	spl.global.right@GOTPCREL(%rip), %rcx
	movq	spl.global.result@GOTPCREL(%rip), %rax
	movq	%rax, 96(%rsp)                  # 8-byte Spill
	xorl	%esi, %esi
	testb	$1, %dil
	movl	%esi, 108(%rsp)                 # 4-byte Spill
	movq	%rdx, 112(%rsp)                 # 8-byte Spill
	movq	%rcx, 120(%rsp)                 # 8-byte Spill
	movq	%rax, 128(%rsp)                 # 8-byte Spill
	jne	.LBB0_9
	jmp	.LBB0_12
.LBB0_9:                                # %while.body.8
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_10 Depth 2
                                        #     Child Loop BB0_14 Depth 2
	movb	211(%rsp), %cl                  # 1-byte Reload
	movl	108(%rsp), %edx                 # 4-byte Reload
	movq	112(%rsp), %rax                 # 8-byte Reload
	movq	120(%rsp), %rsi                 # 8-byte Reload
	movq	128(%rsp), %rdi                 # 8-byte Reload
	movq	%rdi, 32(%rsp)                  # 8-byte Spill
	movq	%rsi, 40(%rsp)                  # 8-byte Spill
	movq	%rax, 48(%rsp)                  # 8-byte Spill
	movl	%edx, 60(%rsp)                  # 4-byte Spill
	movq	spl.global.result@GOTPCREL(%rip), %rax
	movslq	%edx, %rsi
	shlq	$12, %rsi
	addq	%rsi, %rax
	movq	%rax, 64(%rsp)                  # 8-byte Spill
	movq	spl.global.left@GOTPCREL(%rip), %rax
	movslq	%edx, %rsi
	shlq	$12, %rsi
	addq	%rsi, %rax
	movq	%rax, 72(%rsp)                  # 8-byte Spill
	movq	spl.global.right@GOTPCREL(%rip), %rax
	movslq	%edx, %rdx
	shlq	$12, %rdx
	addq	%rdx, %rax
	movq	%rax, 80(%rsp)                  # 8-byte Spill
	xorl	%eax, %eax
	testb	$1, %cl
	movl	%eax, 92(%rsp)                  # 4-byte Spill
	jne	.LBB0_10
	jmp	.LBB0_11
.LBB0_10:                               # %while.body.10
                                        #   Parent Loop BB0_9 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	32(%rsp), %rsi                  # 8-byte Reload
	movq	40(%rsp), %rdi                  # 8-byte Reload
	movq	48(%rsp), %rdx                  # 8-byte Reload
	movl	204(%rsp), %ecx                 # 4-byte Reload
	movl	92(%rsp), %eax                  # 4-byte Reload
	movl	%eax, 24(%rsp)                  # 4-byte Spill
	subl	%eax, %ecx
	cmpl	$8, %ecx
	setge	%cl
	andq	$15, %rdx
	cmpq	$0, %rdx
	sete	%dl
	andq	$15, %rdi
	cmpq	$0, %rdi
	sete	%dil
	andb	%dil, %dl
	andq	$15, %rsi
	cmpq	$0, %rsi
	sete	%sil
	andb	%sil, %dl
	andb	%dl, %cl
	testb	$1, %cl
	movl	%eax, 28(%rsp)                  # 4-byte Spill
	jne	.LBB0_13
	jmp	.LBB0_14
.LBB0_11:                               # %while.end.11
                                        #   in Loop: Header=BB0_9 Depth=1
	movl	204(%rsp), %edi                 # 4-byte Reload
	movq	32(%rsp), %rax                  # 8-byte Reload
	movq	40(%rsp), %rcx                  # 8-byte Reload
	movq	48(%rsp), %rdx                  # 8-byte Reload
	movl	60(%rsp), %esi                  # 4-byte Reload
	addl	$1, %esi
	addq	$4096, %rdx                     # imm = 0x1000
	addq	$4096, %rcx                     # imm = 0x1000
	addq	$4096, %rax                     # imm = 0x1000
	cmpl	%edi, %esi
	movl	%esi, 108(%rsp)                 # 4-byte Spill
	movq	%rdx, 112(%rsp)                 # 8-byte Spill
	movq	%rcx, 120(%rsp)                 # 8-byte Spill
	movq	%rax, 128(%rsp)                 # 8-byte Spill
	jl	.LBB0_9
.LBB0_12:                               # %while.end.9
	movq	96(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %edi
	callq	write@PLT
	movq	96(%rsp), %rcx                  # 8-byte Reload
                                        # kill: def $edx killed $eax
	movl	204(%rsp), %eax                 # 4-byte Reload
	subl	$1, %eax
	movl	%eax, 20(%rsp)                  # 4-byte Spill
	movslq	%eax, %rdx
	movl	(%rcx,%rdx,4), %edi
	cltq
	callq	write@PLT
	movl	20(%rsp), %ecx                  # 4-byte Reload
	movq	spl.global.result@GOTPCREL(%rip), %rax
	movslq	%ecx, %rcx
	shlq	$12, %rcx
	addq	%rcx, %rax
	movq	%rax, 8(%rsp)                   # 8-byte Spill
	movl	(%rax), %edi
	callq	write@PLT
	movq	8(%rsp), %rcx                   # 8-byte Reload
                                        # kill: def $edx killed $eax
	movl	20(%rsp), %eax                  # 4-byte Reload
	movslq	%eax, %rdx
	movl	(%rcx,%rdx,4), %edi
	cltq
	callq	write@PLT
	xorl	%eax, %eax
	addq	$216, %rsp
	.cfi_def_cfa_offset 8
	retq
.LBB0_13:                               # %partial.110
                                        #   in Loop: Header=BB0_10 Depth=2
	.cfi_def_cfa_offset 224
	movl	24(%rsp), %eax                  # 4-byte Reload
	movq	64(%rsp), %rcx                  # 8-byte Reload
	movq	80(%rsp), %rsi                  # 8-byte Reload
	movq	72(%rsp), %rdi                  # 8-byte Reload
	movslq	%eax, %rdx
	movaps	(%rdi,%rdx,4), %xmm4
	movaps	16(%rdi,%rdx,4), %xmm5
	movaps	%xmm4, %xmm0
	movaps	%xmm5, %xmm1
	movaps	(%rsi,%rdx,4), %xmm3
	movaps	16(%rsi,%rdx,4), %xmm2
	paddd	%xmm1, %xmm1
	paddd	%xmm5, %xmm1
	paddd	%xmm0, %xmm0
	paddd	%xmm4, %xmm0
	paddd	%xmm3, %xmm0
	paddd	%xmm2, %xmm1
	movaps	%xmm1, 16(%rcx,%rdx,4)
	movaps	%xmm0, (%rcx,%rdx,4)
	addl	$8, %eax
	movl	%eax, 92(%rsp)                  # 4-byte Spill
	jmp	.LBB0_10
.LBB0_14:                               # %partial.111
                                        #   Parent Loop BB0_9 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movl	204(%rsp), %ecx                 # 4-byte Reload
	movl	28(%rsp), %eax                  # 4-byte Reload
	movl	%eax, 4(%rsp)                   # 4-byte Spill
	cmpl	%ecx, %eax
	jge	.LBB0_11
# %bb.15:                               # %partial.112
                                        #   in Loop: Header=BB0_14 Depth=2
	movl	4(%rsp), %eax                   # 4-byte Reload
	movq	64(%rsp), %rcx                  # 8-byte Reload
	movq	80(%rsp), %rdx                  # 8-byte Reload
	movq	72(%rsp), %rsi                  # 8-byte Reload
	movslq	%eax, %rdi
	imull	$3, (%rsi,%rdi,4), %esi
	movslq	%eax, %rdi
	addl	(%rdx,%rdi,4), %esi
	movslq	%eax, %rdx
	movl	%esi, (%rcx,%rdx,4)
	addl	$1, %eax
	movl	%eax, 28(%rsp)                  # 4-byte Spill
	jmp	.LBB0_14
.LBB0_16:                               # %partial.153
                                        #   in Loop: Header=BB0_2 Depth=2
	movl	176(%rsp), %eax                 # 4-byte Reload
	movq	184(%rsp), %rcx                 # 8-byte Reload
	movl	196(%rsp), %esi                 # 4-byte Reload
	movl	172(%rsp), %edx                 # 4-byte Reload
	movl	%esi, %edi
	addl	%edx, %edi
	movslq	%edx, %rdx
	movl	%edi, (%rcx,%rdx,4)
	addl	%eax, %esi
	movslq	%eax, %rdx
	movl	%esi, (%rcx,%rdx,4)
	addl	$1, %eax
	movl	%eax, 200(%rsp)                 # 4-byte Spill
	jmp	.LBB0_2
.LBB0_17:                               # %partial.154
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	172(%rsp), %eax                 # 4-byte Reload
	movl	204(%rsp), %ecx                 # 4-byte Reload
	cmpl	%ecx, %eax
	jge	.LBB0_3
# %bb.18:                               # %partial.155
                                        #   in Loop: Header=BB0_1 Depth=1
	movq	184(%rsp), %rax                 # 8-byte Reload
	movl	172(%rsp), %ecx                 # 4-byte Reload
	movl	196(%rsp), %edx                 # 4-byte Reload
	addl	%ecx, %edx
	movslq	%ecx, %rcx
	movl	%edx, (%rax,%rcx,4)
	jmp	.LBB0_3
.LBB0_19:                               # %partial.174
                                        #   in Loop: Header=BB0_6 Depth=2
	movl	144(%rsp), %eax                 # 4-byte Reload
	movq	152(%rsp), %rcx                 # 8-byte Reload
	movl	148(%rsp), %esi                 # 4-byte Reload
	movl	140(%rsp), %edx                 # 4-byte Reload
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
	movl	%eax, 164(%rsp)                 # 4-byte Spill
	jmp	.LBB0_6
.LBB0_20:                               # %partial.175
                                        #   in Loop: Header=BB0_5 Depth=1
	movl	140(%rsp), %eax                 # 4-byte Reload
	movl	204(%rsp), %ecx                 # 4-byte Reload
	cmpl	%ecx, %eax
	jge	.LBB0_7
# %bb.21:                               # %partial.176
                                        #   in Loop: Header=BB0_5 Depth=1
	movq	152(%rsp), %rax                 # 8-byte Reload
	movl	140(%rsp), %ecx                 # 4-byte Reload
	movl	148(%rsp), %edx                 # 4-byte Reload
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
