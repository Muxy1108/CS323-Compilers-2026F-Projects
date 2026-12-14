	.text
	.file	"mixed.spl.ll"
	.globl	main0                           # -- Begin function main0
	.p2align	4, 0x90
	.type	main0,@function
main0:                                  # @main0
	.cfi_startproc
# %bb.0:                                # %entry
	subq	$376, %rsp                      # imm = 0x178
	.cfi_def_cfa_offset 384
	callq	read@PLT
	movl	%eax, %ecx
	movl	%ecx, 352(%rsp)                 # 4-byte Spill
	xorl	%eax, %eax
	cmpl	%ecx, %eax
	setl	%cl
	movb	%cl, 359(%rsp)                  # 1-byte Spill
	xorl	%eax, %eax
	testb	$1, %cl
	movl	%eax, 360(%rsp)                 # 4-byte Spill
	jne	.LBB0_1
	jmp	.LBB0_4
.LBB0_1:                                # %while.body.0
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_2 Depth 2
	movb	359(%rsp), %cl                  # 1-byte Reload
	movl	360(%rsp), %eax                 # 4-byte Reload
	movl	%eax, 332(%rsp)                 # 4-byte Spill
	movq	spl.global.left@GOTPCREL(%rip), %rdx
	movslq	%eax, %rsi
	imulq	$768, %rsi, %rsi                # imm = 0x300
	addq	%rsi, %rdx
	movq	%rdx, 336(%rsp)                 # 8-byte Spill
	imull	$10, %eax, %eax
	movl	%eax, 344(%rsp)                 # 4-byte Spill
	xorl	%eax, %eax
	testb	$1, %cl
	movl	%eax, 348(%rsp)                 # 4-byte Spill
	jne	.LBB0_2
	jmp	.LBB0_3
.LBB0_2:                                # %while.body.2
                                        #   Parent Loop BB0_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movl	352(%rsp), %ecx                 # 4-byte Reload
	movl	348(%rsp), %eax                 # 4-byte Reload
	movl	%eax, 324(%rsp)                 # 4-byte Spill
	addl	$1, %eax
	movl	%eax, 328(%rsp)                 # 4-byte Spill
	cmpl	%ecx, %eax
	jl	.LBB0_29
	jmp	.LBB0_30
.LBB0_3:                                # %while.end.3
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	352(%rsp), %ecx                 # 4-byte Reload
	movl	332(%rsp), %eax                 # 4-byte Reload
	addl	$1, %eax
	cmpl	%ecx, %eax
	movl	%eax, 360(%rsp)                 # 4-byte Spill
	jl	.LBB0_1
.LBB0_4:                                # %while.end.1
	movb	359(%rsp), %cl                  # 1-byte Reload
	xorl	%eax, %eax
	testb	$1, %cl
	movl	%eax, 320(%rsp)                 # 4-byte Spill
	jne	.LBB0_5
	jmp	.LBB0_8
.LBB0_5:                                # %while.body.4
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_6 Depth 2
	movb	359(%rsp), %cl                  # 1-byte Reload
	movl	320(%rsp), %edx                 # 4-byte Reload
	movl	%edx, 300(%rsp)                 # 4-byte Spill
	movq	spl.global.right@GOTPCREL(%rip), %rax
	movslq	%edx, %rdx
	imulq	$768, %rdx, %rdx                # imm = 0x300
	addq	%rdx, %rax
	movq	%rax, 304(%rsp)                 # 8-byte Spill
	xorl	%eax, %eax
	testb	$1, %cl
	movl	%eax, 316(%rsp)                 # 4-byte Spill
	jne	.LBB0_6
	jmp	.LBB0_7
.LBB0_6:                                # %while.body.6
                                        #   Parent Loop BB0_5 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movl	352(%rsp), %ecx                 # 4-byte Reload
	movl	316(%rsp), %eax                 # 4-byte Reload
	movl	%eax, 292(%rsp)                 # 4-byte Spill
	addl	$1, %eax
	movl	%eax, 296(%rsp)                 # 4-byte Spill
	cmpl	%ecx, %eax
	jl	.LBB0_32
	jmp	.LBB0_33
.LBB0_7:                                # %while.end.7
                                        #   in Loop: Header=BB0_5 Depth=1
	movl	352(%rsp), %ecx                 # 4-byte Reload
	movl	300(%rsp), %eax                 # 4-byte Reload
	addl	$1, %eax
	cmpl	%ecx, %eax
	movl	%eax, 320(%rsp)                 # 4-byte Spill
	jl	.LBB0_5
.LBB0_8:                                # %while.end.5
	movb	359(%rsp), %cl                  # 1-byte Reload
	movl	$0, 368(%rsp)
	movl	$0, 364(%rsp)
	xorl	%eax, %eax
	testb	$1, %cl
	movl	%eax, 288(%rsp)                 # 4-byte Spill
	jne	.LBB0_9
	jmp	.LBB0_26
.LBB0_9:                                # %matrix.i.8
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_10 Depth 2
                                        #       Child Loop BB0_11 Depth 3
                                        #         Child Loop BB0_12 Depth 4
                                        #       Child Loop BB0_15 Depth 3
                                        #         Child Loop BB0_16 Depth 4
                                        #         Child Loop BB0_18 Depth 4
                                        #         Child Loop BB0_20 Depth 4
                                        #         Child Loop BB0_22 Depth 4
	movb	359(%rsp), %cl                  # 1-byte Reload
	movl	352(%rsp), %esi                 # 4-byte Reload
	movl	288(%rsp), %eax                 # 4-byte Reload
	movl	%eax, 260(%rsp)                 # 4-byte Spill
	movl	%eax, %edx
	addl	$4, %edx
	movl	%edx, 264(%rsp)                 # 4-byte Spill
	cmpl	%esi, %edx
	setl	%dil
	movb	%dil, 271(%rsp)                 # 1-byte Spill
	cmpl	%esi, %edx
	cmovll	%edx, %esi
	movl	%eax, %edi
	addl	$1, %edi
	cmpl	%esi, %edi
	movl	%eax, %edx
	cmovll	%edi, %edx
	movl	%edx, 272(%rsp)                 # 4-byte Spill
	movl	%eax, %edi
	addl	$2, %edi
	cmpl	%esi, %edi
	movl	%eax, %edx
	cmovll	%edi, %edx
	movl	%edx, 276(%rsp)                 # 4-byte Spill
	movl	%eax, %edx
	addl	$3, %edx
	cmpl	%esi, %edx
	cmovll	%edx, %eax
	movl	%eax, 280(%rsp)                 # 4-byte Spill
	xorl	%eax, %eax
	testb	$1, %cl
	movl	%eax, 284(%rsp)                 # 4-byte Spill
	jne	.LBB0_10
	jmp	.LBB0_25
.LBB0_10:                               # %matrix.j.tile.10
                                        #   Parent Loop BB0_9 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB0_11 Depth 3
                                        #         Child Loop BB0_12 Depth 4
                                        #       Child Loop BB0_15 Depth 3
                                        #         Child Loop BB0_16 Depth 4
                                        #         Child Loop BB0_18 Depth 4
                                        #         Child Loop BB0_20 Depth 4
                                        #         Child Loop BB0_22 Depth 4
	movl	352(%rsp), %ecx                 # 4-byte Reload
	movl	284(%rsp), %edx                 # 4-byte Reload
	movl	%edx, 248(%rsp)                 # 4-byte Spill
	movl	%edx, %eax
	addl	$32, %eax
	movl	%eax, 236(%rsp)                 # 4-byte Spill
	cmpl	%ecx, %eax
	setl	%sil
	movb	%sil, 243(%rsp)                 # 1-byte Spill
	cmpl	%ecx, %eax
	cmovll	%eax, %ecx
	movl	%ecx, 244(%rsp)                 # 4-byte Spill
	movl	%ecx, %eax
	subl	%edx, %eax
	movl	$8, %esi
	cltd
	idivl	%esi
	movl	248(%rsp), %eax                 # 4-byte Reload
	subl	%edx, %ecx
	movl	%ecx, 252(%rsp)                 # 4-byte Spill
	movl	%eax, 368(%rsp)
	cmpl	%ecx, %eax
	movl	%eax, 256(%rsp)                 # 4-byte Spill
	jge	.LBB0_14
.LBB0_11:                               # %matrix.vector.j.12
                                        #   Parent Loop BB0_9 Depth=1
                                        #     Parent Loop BB0_10 Depth=2
                                        # =>    This Loop Header: Depth=3
                                        #         Child Loop BB0_12 Depth 4
	movb	359(%rsp), %cl                  # 1-byte Reload
	movl	256(%rsp), %eax                 # 4-byte Reload
	movl	%eax, 368(%rsp)
	addl	$8, %eax
	movl	%eax, 88(%rsp)                  # 4-byte Spill
	movl	$0, 364(%rsp)
	xorps	%xmm1, %xmm1
	movaps	%xmm1, %xmm0
	xorl	%eax, %eax
	testb	$1, %cl
	movl	%eax, 92(%rsp)                  # 4-byte Spill
	movaps	%xmm1, %xmm2
	movaps	%xmm2, 96(%rsp)                 # 16-byte Spill
	movaps	%xmm0, %xmm2
	movaps	%xmm2, 112(%rsp)                # 16-byte Spill
	movaps	%xmm1, %xmm2
	movaps	%xmm2, 128(%rsp)                # 16-byte Spill
	movaps	%xmm0, %xmm2
	movaps	%xmm2, 144(%rsp)                # 16-byte Spill
	movaps	%xmm1, %xmm2
	movaps	%xmm2, 160(%rsp)                # 16-byte Spill
	movaps	%xmm0, %xmm2
	movaps	%xmm2, 176(%rsp)                # 16-byte Spill
	movaps	%xmm1, 192(%rsp)                # 16-byte Spill
	movaps	%xmm0, 208(%rsp)                # 16-byte Spill
	je	.LBB0_13
	jmp	.LBB0_12
.LBB0_12:                               # %matrix.vector.4x8.k.14
                                        #   Parent Loop BB0_9 Depth=1
                                        #     Parent Loop BB0_10 Depth=2
                                        #       Parent Loop BB0_11 Depth=3
                                        # =>      This Inner Loop Header: Depth=4
	movaps	208(%rsp), %xmm0                # 16-byte Reload
	movaps	192(%rsp), %xmm1                # 16-byte Reload
	movaps	176(%rsp), %xmm2                # 16-byte Reload
	movaps	160(%rsp), %xmm3                # 16-byte Reload
	movaps	144(%rsp), %xmm4                # 16-byte Reload
	movaps	128(%rsp), %xmm5                # 16-byte Reload
	movaps	112(%rsp), %xmm6                # 16-byte Reload
	movaps	96(%rsp), %xmm7                 # 16-byte Reload
	movl	92(%rsp), %eax                  # 4-byte Reload
	movl	352(%rsp), %edx                 # 4-byte Reload
	movl	280(%rsp), %edi                 # 4-byte Reload
	movl	276(%rsp), %r8d                 # 4-byte Reload
	movl	272(%rsp), %r9d                 # 4-byte Reload
	movl	260(%rsp), %ecx                 # 4-byte Reload
	movl	%eax, 364(%rsp)
	movslq	%eax, %rsi
	leaq	(%rsi,%rsi,2), %r11
	shlq	$8, %r11
	movq	spl.global.right@GOTPCREL(%rip), %r10
	addq	%r11, %r10
	movslq	368(%rsp), %r11
	movups	(%r10,%r11,4), %xmm13
	movups	16(%r10,%r11,4), %xmm11
	movslq	%ecx, %rcx
	leaq	(%rcx,%rcx,2), %r11
	shlq	$8, %r11
	movq	spl.global.left@GOTPCREL(%rip), %rcx
	movq	%rcx, %r10
	addq	%r11, %r10
	movd	(%r10,%rsi,4), %xmm8            # xmm8 = mem[0],zero,zero,zero
	pshufd	$0, %xmm8, %xmm9                # xmm9 = xmm8[0,0,0,0]
	pshufd	$245, %xmm13, %xmm10            # xmm10 = xmm13[1,1,3,3]
	movaps	%xmm9, %xmm8
	pmuludq	%xmm10, %xmm8
	pshufd	$232, %xmm8, %xmm12             # xmm12 = xmm8[0,2,2,3]
	movaps	%xmm9, %xmm8
	pmuludq	%xmm13, %xmm8
	pshufd	$232, %xmm8, %xmm8              # xmm8 = xmm8[0,2,2,3]
	punpckldq	%xmm12, %xmm8           # xmm8 = xmm8[0],xmm12[0],xmm8[1],xmm12[1]
	pshufd	$245, %xmm11, %xmm12            # xmm12 = xmm11[1,1,3,3]
	movaps	%xmm9, %xmm14
	pmuludq	%xmm12, %xmm14
	pshufd	$232, %xmm14, %xmm14            # xmm14 = xmm14[0,2,2,3]
	pmuludq	%xmm11, %xmm9
	pshufd	$232, %xmm9, %xmm9              # xmm9 = xmm9[0,2,2,3]
	punpckldq	%xmm14, %xmm9           # xmm9 = xmm9[0],xmm14[0],xmm9[1],xmm14[1]
	paddd	%xmm9, %xmm6
	paddd	%xmm8, %xmm7
	movslq	%r9d, %r9
	leaq	(%r9,%r9,2), %r10
	shlq	$8, %r10
	movq	%rcx, %r9
	addq	%r10, %r9
	movd	(%r9,%rsi,4), %xmm8             # xmm8 = mem[0],zero,zero,zero
	pshufd	$0, %xmm8, %xmm9                # xmm9 = xmm8[0,0,0,0]
	movaps	%xmm9, %xmm8
	pmuludq	%xmm10, %xmm8
	pshufd	$232, %xmm8, %xmm14             # xmm14 = xmm8[0,2,2,3]
	movaps	%xmm9, %xmm8
	pmuludq	%xmm13, %xmm8
	pshufd	$232, %xmm8, %xmm8              # xmm8 = xmm8[0,2,2,3]
	punpckldq	%xmm14, %xmm8           # xmm8 = xmm8[0],xmm14[0],xmm8[1],xmm14[1]
	movaps	%xmm9, %xmm14
	pmuludq	%xmm12, %xmm14
	pshufd	$232, %xmm14, %xmm14            # xmm14 = xmm14[0,2,2,3]
	pmuludq	%xmm11, %xmm9
	pshufd	$232, %xmm9, %xmm9              # xmm9 = xmm9[0,2,2,3]
	punpckldq	%xmm14, %xmm9           # xmm9 = xmm9[0],xmm14[0],xmm9[1],xmm14[1]
	paddd	%xmm9, %xmm4
	paddd	%xmm8, %xmm5
	movslq	%r8d, %r8
	leaq	(%r8,%r8,2), %r9
	shlq	$8, %r9
	movq	%rcx, %r8
	addq	%r9, %r8
	movd	(%r8,%rsi,4), %xmm8             # xmm8 = mem[0],zero,zero,zero
	pshufd	$0, %xmm8, %xmm9                # xmm9 = xmm8[0,0,0,0]
	movaps	%xmm9, %xmm8
	pmuludq	%xmm10, %xmm8
	pshufd	$232, %xmm8, %xmm14             # xmm14 = xmm8[0,2,2,3]
	movaps	%xmm9, %xmm8
	pmuludq	%xmm13, %xmm8
	pshufd	$232, %xmm8, %xmm8              # xmm8 = xmm8[0,2,2,3]
	punpckldq	%xmm14, %xmm8           # xmm8 = xmm8[0],xmm14[0],xmm8[1],xmm14[1]
	movaps	%xmm9, %xmm14
	pmuludq	%xmm12, %xmm14
	pshufd	$232, %xmm14, %xmm14            # xmm14 = xmm14[0,2,2,3]
	pmuludq	%xmm11, %xmm9
	pshufd	$232, %xmm9, %xmm9              # xmm9 = xmm9[0,2,2,3]
	punpckldq	%xmm14, %xmm9           # xmm9 = xmm9[0],xmm14[0],xmm9[1],xmm14[1]
	paddd	%xmm9, %xmm2
	paddd	%xmm8, %xmm3
	movl	%edi, 372(%rsp)
	movslq	%edi, %rdi
	leaq	(%rdi,%rdi,2), %rdi
	shlq	$8, %rdi
	addq	%rdi, %rcx
	movd	(%rcx,%rsi,4), %xmm8            # xmm8 = mem[0],zero,zero,zero
	pshufd	$0, %xmm8, %xmm9                # xmm9 = xmm8[0,0,0,0]
	movaps	%xmm9, %xmm8
	pmuludq	%xmm10, %xmm8
	pshufd	$232, %xmm8, %xmm10             # xmm10 = xmm8[0,2,2,3]
	movaps	%xmm9, %xmm8
	pmuludq	%xmm13, %xmm8
	pshufd	$232, %xmm8, %xmm8              # xmm8 = xmm8[0,2,2,3]
	punpckldq	%xmm10, %xmm8           # xmm8 = xmm8[0],xmm10[0],xmm8[1],xmm10[1]
	movaps	%xmm9, %xmm10
	pmuludq	%xmm12, %xmm10
	pshufd	$232, %xmm10, %xmm10            # xmm10 = xmm10[0,2,2,3]
	pmuludq	%xmm11, %xmm9
	pshufd	$232, %xmm9, %xmm9              # xmm9 = xmm9[0,2,2,3]
	punpckldq	%xmm10, %xmm9           # xmm9 = xmm9[0],xmm10[0],xmm9[1],xmm10[1]
	paddd	%xmm9, %xmm0
	paddd	%xmm8, %xmm1
	incl	%eax
	movl	%eax, %ecx
	subl	%edx, %ecx
	movl	%eax, 92(%rsp)                  # 4-byte Spill
	movaps	%xmm7, 96(%rsp)                 # 16-byte Spill
	movaps	%xmm6, 112(%rsp)                # 16-byte Spill
	movaps	%xmm5, 128(%rsp)                # 16-byte Spill
	movaps	%xmm4, 144(%rsp)                # 16-byte Spill
	movaps	%xmm3, 160(%rsp)                # 16-byte Spill
	movaps	%xmm2, 176(%rsp)                # 16-byte Spill
	movaps	%xmm1, 192(%rsp)                # 16-byte Spill
	movaps	%xmm0, 208(%rsp)                # 16-byte Spill
	jl	.LBB0_12
	jmp	.LBB0_13
.LBB0_13:                               # %matrix.vector.4x8.k.exit.15
                                        #   in Loop: Header=BB0_11 Depth=3
	movl	88(%rsp), %eax                  # 4-byte Reload
	movl	252(%rsp), %ecx                 # 4-byte Reload
	movl	280(%rsp), %edi                 # 4-byte Reload
	movl	276(%rsp), %r8d                 # 4-byte Reload
	movl	272(%rsp), %r9d                 # 4-byte Reload
	movl	260(%rsp), %edx                 # 4-byte Reload
	movl	92(%rsp), %esi                  # 4-byte Reload
	movaps	96(%rsp), %xmm6                 # 16-byte Reload
	movaps	112(%rsp), %xmm7                # 16-byte Reload
	movaps	128(%rsp), %xmm4                # 16-byte Reload
	movaps	144(%rsp), %xmm5                # 16-byte Reload
	movaps	160(%rsp), %xmm2                # 16-byte Reload
	movaps	176(%rsp), %xmm3                # 16-byte Reload
	movaps	192(%rsp), %xmm0                # 16-byte Reload
	movaps	208(%rsp), %xmm1                # 16-byte Reload
	movl	%esi, 364(%rsp)
	movslq	%edx, %rdx
	leaq	(%rdx,%rdx,2), %rsi
	shlq	$8, %rsi
	movq	spl.global.product@GOTPCREL(%rip), %rdx
	movq	%rdx, %r10
	addq	%rsi, %r10
	movslq	368(%rsp), %rsi
	movq	%rsi, 80(%rsp)                  # 8-byte Spill
	movups	%xmm7, 16(%r10,%rsi,4)
	movups	%xmm6, (%r10,%rsi,4)
	movslq	%r9d, %r9
	leaq	(%r9,%r9,2), %r10
	shlq	$8, %r10
	movq	%rdx, %r9
	addq	%r10, %r9
	movups	%xmm5, 16(%r9,%rsi,4)
	movups	%xmm4, (%r9,%rsi,4)
	movslq	%r8d, %r8
	leaq	(%r8,%r8,2), %r9
	shlq	$8, %r9
	movq	%rdx, %r8
	addq	%r9, %r8
	movups	%xmm3, 16(%r8,%rsi,4)
	movups	%xmm2, (%r8,%rsi,4)
	movl	%edi, 372(%rsp)
	movslq	%edi, %rdi
	leaq	(%rdi,%rdi,2), %rdi
	shlq	$8, %rdi
	addq	%rdi, %rdx
	movups	%xmm1, 16(%rdx,%rsi,4)
	movups	%xmm0, (%rdx,%rsi,4)
	cmpl	%ecx, %eax
	movl	%eax, 256(%rsp)                 # 4-byte Spill
	jl	.LBB0_11
.LBB0_14:                               # %matrix.vector.j.exit.13
                                        #   in Loop: Header=BB0_10 Depth=2
	movl	252(%rsp), %eax                 # 4-byte Reload
	movl	244(%rsp), %ecx                 # 4-byte Reload
	movl	%eax, 368(%rsp)
	cmpl	%ecx, %eax
	movl	%eax, 76(%rsp)                  # 4-byte Spill
	jge	.LBB0_24
.LBB0_15:                               # %matrix.scalar.j.16
                                        #   Parent Loop BB0_9 Depth=1
                                        #     Parent Loop BB0_10 Depth=2
                                        # =>    This Loop Header: Depth=3
                                        #         Child Loop BB0_16 Depth 4
                                        #         Child Loop BB0_18 Depth 4
                                        #         Child Loop BB0_20 Depth 4
                                        #         Child Loop BB0_22 Depth 4
	movb	359(%rsp), %cl                  # 1-byte Reload
	movl	260(%rsp), %eax                 # 4-byte Reload
	movl	76(%rsp), %edx                  # 4-byte Reload
	movl	%edx, 368(%rsp)
	addl	$1, %edx
	movl	%edx, 64(%rsp)                  # 4-byte Spill
	movl	%eax, 372(%rsp)
	movl	$0, 364(%rsp)
	xorl	%eax, %eax
	testb	$1, %cl
	movl	%eax, %ecx
	movl	%ecx, 68(%rsp)                  # 4-byte Spill
	movl	%eax, 72(%rsp)                  # 4-byte Spill
	jne	.LBB0_16
	jmp	.LBB0_17
.LBB0_16:                               # %matrix.scalar.k.18
                                        #   Parent Loop BB0_9 Depth=1
                                        #     Parent Loop BB0_10 Depth=2
                                        #       Parent Loop BB0_15 Depth=3
                                        # =>      This Inner Loop Header: Depth=4
	movl	72(%rsp), %eax                  # 4-byte Reload
	movl	68(%rsp), %ecx                  # 4-byte Reload
	movl	352(%rsp), %edx                 # 4-byte Reload
	movl	%ecx, 364(%rsp)
	movq	spl.global.left@GOTPCREL(%rip), %rsi
	movslq	372(%rsp), %rdi
	imulq	$768, %rdi, %rdi                # imm = 0x300
	addq	%rdi, %rsi
	movslq	%ecx, %rdi
	movl	(%rsi,%rdi,4), %esi
	movq	spl.global.right@GOTPCREL(%rip), %rdi
	movslq	%ecx, %r8
	imulq	$768, %r8, %r8                  # imm = 0x300
	addq	%r8, %rdi
	movl	368(%rsp), %r8d
	movslq	%r8d, %r8
	imull	(%rdi,%r8,4), %esi
	addl	%esi, %eax
	addl	$1, %ecx
	cmpl	%edx, %ecx
	movl	%ecx, 68(%rsp)                  # 4-byte Spill
	movl	%eax, 72(%rsp)                  # 4-byte Spill
	jl	.LBB0_16
.LBB0_17:                               # %matrix.scalar.k.exit.19
                                        #   in Loop: Header=BB0_15 Depth=3
	movb	359(%rsp), %cl                  # 1-byte Reload
	movl	272(%rsp), %eax                 # 4-byte Reload
	movl	72(%rsp), %edi                  # 4-byte Reload
	movq	spl.global.product@GOTPCREL(%rip), %rdx
	movslq	372(%rsp), %rsi
	imulq	$768, %rsi, %rsi                # imm = 0x300
	addq	%rsi, %rdx
	movslq	368(%rsp), %rsi
	movl	%edi, (%rdx,%rsi,4)
	movl	%eax, 372(%rsp)
	movl	$0, 364(%rsp)
	xorl	%eax, %eax
	testb	$1, %cl
	movl	%eax, %ecx
	movl	%ecx, 56(%rsp)                  # 4-byte Spill
	movl	%eax, 60(%rsp)                  # 4-byte Spill
	jne	.LBB0_18
	jmp	.LBB0_19
.LBB0_18:                               # %matrix.scalar.k.20
                                        #   Parent Loop BB0_9 Depth=1
                                        #     Parent Loop BB0_10 Depth=2
                                        #       Parent Loop BB0_15 Depth=3
                                        # =>      This Inner Loop Header: Depth=4
	movl	60(%rsp), %eax                  # 4-byte Reload
	movl	56(%rsp), %ecx                  # 4-byte Reload
	movl	352(%rsp), %edx                 # 4-byte Reload
	movl	%ecx, 364(%rsp)
	movq	spl.global.left@GOTPCREL(%rip), %rsi
	movslq	372(%rsp), %rdi
	imulq	$768, %rdi, %rdi                # imm = 0x300
	addq	%rdi, %rsi
	movslq	%ecx, %rdi
	movl	(%rsi,%rdi,4), %esi
	movq	spl.global.right@GOTPCREL(%rip), %rdi
	movslq	%ecx, %r8
	imulq	$768, %r8, %r8                  # imm = 0x300
	addq	%r8, %rdi
	movl	368(%rsp), %r8d
	movslq	%r8d, %r8
	imull	(%rdi,%r8,4), %esi
	addl	%esi, %eax
	addl	$1, %ecx
	cmpl	%edx, %ecx
	movl	%ecx, 56(%rsp)                  # 4-byte Spill
	movl	%eax, 60(%rsp)                  # 4-byte Spill
	jl	.LBB0_18
.LBB0_19:                               # %matrix.scalar.k.exit.21
                                        #   in Loop: Header=BB0_15 Depth=3
	movb	359(%rsp), %cl                  # 1-byte Reload
	movl	276(%rsp), %eax                 # 4-byte Reload
	movl	60(%rsp), %edi                  # 4-byte Reload
	movq	spl.global.product@GOTPCREL(%rip), %rdx
	movslq	372(%rsp), %rsi
	imulq	$768, %rsi, %rsi                # imm = 0x300
	addq	%rsi, %rdx
	movslq	368(%rsp), %rsi
	movl	%edi, (%rdx,%rsi,4)
	movl	%eax, 372(%rsp)
	movl	$0, 364(%rsp)
	xorl	%eax, %eax
	testb	$1, %cl
	movl	%eax, %ecx
	movl	%ecx, 48(%rsp)                  # 4-byte Spill
	movl	%eax, 52(%rsp)                  # 4-byte Spill
	jne	.LBB0_20
	jmp	.LBB0_21
.LBB0_20:                               # %matrix.scalar.k.22
                                        #   Parent Loop BB0_9 Depth=1
                                        #     Parent Loop BB0_10 Depth=2
                                        #       Parent Loop BB0_15 Depth=3
                                        # =>      This Inner Loop Header: Depth=4
	movl	52(%rsp), %eax                  # 4-byte Reload
	movl	48(%rsp), %ecx                  # 4-byte Reload
	movl	352(%rsp), %edx                 # 4-byte Reload
	movl	%ecx, 364(%rsp)
	movq	spl.global.left@GOTPCREL(%rip), %rsi
	movslq	372(%rsp), %rdi
	imulq	$768, %rdi, %rdi                # imm = 0x300
	addq	%rdi, %rsi
	movslq	%ecx, %rdi
	movl	(%rsi,%rdi,4), %esi
	movq	spl.global.right@GOTPCREL(%rip), %rdi
	movslq	%ecx, %r8
	imulq	$768, %r8, %r8                  # imm = 0x300
	addq	%r8, %rdi
	movl	368(%rsp), %r8d
	movslq	%r8d, %r8
	imull	(%rdi,%r8,4), %esi
	addl	%esi, %eax
	addl	$1, %ecx
	cmpl	%edx, %ecx
	movl	%ecx, 48(%rsp)                  # 4-byte Spill
	movl	%eax, 52(%rsp)                  # 4-byte Spill
	jl	.LBB0_20
.LBB0_21:                               # %matrix.scalar.k.exit.23
                                        #   in Loop: Header=BB0_15 Depth=3
	movb	359(%rsp), %cl                  # 1-byte Reload
	movl	280(%rsp), %eax                 # 4-byte Reload
	movl	52(%rsp), %edi                  # 4-byte Reload
	movq	spl.global.product@GOTPCREL(%rip), %rdx
	movslq	372(%rsp), %rsi
	imulq	$768, %rsi, %rsi                # imm = 0x300
	addq	%rsi, %rdx
	movslq	368(%rsp), %rsi
	movl	%edi, (%rdx,%rsi,4)
	movl	%eax, 372(%rsp)
	movl	$0, 364(%rsp)
	xorl	%eax, %eax
	testb	$1, %cl
	movl	%eax, %ecx
	movl	%ecx, 40(%rsp)                  # 4-byte Spill
	movl	%eax, 44(%rsp)                  # 4-byte Spill
	jne	.LBB0_22
	jmp	.LBB0_23
.LBB0_22:                               # %matrix.scalar.k.24
                                        #   Parent Loop BB0_9 Depth=1
                                        #     Parent Loop BB0_10 Depth=2
                                        #       Parent Loop BB0_15 Depth=3
                                        # =>      This Inner Loop Header: Depth=4
	movl	44(%rsp), %eax                  # 4-byte Reload
	movl	40(%rsp), %ecx                  # 4-byte Reload
	movl	352(%rsp), %edx                 # 4-byte Reload
	movl	%ecx, 364(%rsp)
	movq	spl.global.left@GOTPCREL(%rip), %rsi
	movslq	372(%rsp), %rdi
	imulq	$768, %rdi, %rdi                # imm = 0x300
	addq	%rdi, %rsi
	movslq	%ecx, %rdi
	movl	(%rsi,%rdi,4), %esi
	movq	spl.global.right@GOTPCREL(%rip), %rdi
	movslq	%ecx, %r8
	imulq	$768, %r8, %r8                  # imm = 0x300
	addq	%r8, %rdi
	movl	368(%rsp), %r8d
	movslq	%r8d, %r8
	imull	(%rdi,%r8,4), %esi
	addl	%esi, %eax
	addl	$1, %ecx
	cmpl	%edx, %ecx
	movl	%ecx, 40(%rsp)                  # 4-byte Spill
	movl	%eax, 44(%rsp)                  # 4-byte Spill
	jl	.LBB0_22
.LBB0_23:                               # %matrix.scalar.k.exit.25
                                        #   in Loop: Header=BB0_15 Depth=3
	movl	64(%rsp), %eax                  # 4-byte Reload
	movl	244(%rsp), %ecx                 # 4-byte Reload
	movl	40(%rsp), %edx                  # 4-byte Reload
	movl	44(%rsp), %edi                  # 4-byte Reload
	movl	%edx, 364(%rsp)
	movq	spl.global.product@GOTPCREL(%rip), %rdx
	movslq	372(%rsp), %rsi
	imulq	$768, %rsi, %rsi                # imm = 0x300
	addq	%rsi, %rdx
	movslq	368(%rsp), %rsi
	movl	%edi, (%rdx,%rsi,4)
	cmpl	%ecx, %eax
	movl	%eax, 76(%rsp)                  # 4-byte Spill
	jl	.LBB0_15
.LBB0_24:                               # %matrix.scalar.j.exit.17
                                        #   in Loop: Header=BB0_10 Depth=2
	movl	236(%rsp), %eax                 # 4-byte Reload
	movb	243(%rsp), %cl                  # 1-byte Reload
	movl	76(%rsp), %edx                  # 4-byte Reload
	movl	%edx, 368(%rsp)
	testb	$1, %cl
	movl	%eax, 284(%rsp)                 # 4-byte Spill
	jne	.LBB0_10
.LBB0_25:                               # %matrix.j.tile.exit.11
                                        #   in Loop: Header=BB0_9 Depth=1
	movl	264(%rsp), %eax                 # 4-byte Reload
	movb	271(%rsp), %cl                  # 1-byte Reload
	testb	$1, %cl
	movl	%eax, 288(%rsp)                 # 4-byte Spill
	jne	.LBB0_9
	jmp	.LBB0_26
.LBB0_26:                               # %matrix.i.exit.9
	movl	352(%rsp), %eax                 # 4-byte Reload
	movl	%eax, 368(%rsp)
	movl	%eax, 364(%rsp)
	movq	spl.global.product@GOTPCREL(%rip), %rax
	movl	4(%rax), %edi
	callq	write@PLT
	movl	352(%rsp), %ecx                 # 4-byte Reload
	subl	$1, %ecx
	movl	%ecx, 24(%rsp)                  # 4-byte Spill
	movq	spl.global.product@GOTPCREL(%rip), %rax
	movslq	%ecx, %rcx
	imulq	$768, %rcx, %rcx                # imm = 0x300
	addq	%rcx, %rax
	movq	%rax, 16(%rsp)                  # 8-byte Spill
	movl	(%rax), %edi
	callq	write@PLT
	movq	16(%rsp), %rcx                  # 8-byte Reload
                                        # kill: def $edx killed $eax
	movl	24(%rsp), %eax                  # 4-byte Reload
	movslq	%eax, %rdx
	movl	(%rcx,%rdx,4), %edi
	cltq
	callq	write@PLT
	xorl	%eax, %eax
	cmpl	$3000000, %eax                  # imm = 0x2DC6C0
	movl	%eax, %ecx
	movl	%ecx, 28(%rsp)                  # 4-byte Spill
	movl	%eax, %ecx
	movl	%ecx, 32(%rsp)                  # 4-byte Spill
	movl	%eax, 36(%rsp)                  # 4-byte Spill
	jge	.LBB0_28
.LBB0_27:                               # %while.body.26
                                        # =>This Inner Loop Header: Depth=1
	movl	28(%rsp), %eax                  # 4-byte Reload
	movl	32(%rsp), %ecx                  # 4-byte Reload
	movl	%ecx, 4(%rsp)                   # 4-byte Spill
	movl	%eax, 8(%rsp)                   # 4-byte Spill
	addl	$1, %eax
	movl	%eax, 12(%rsp)                  # 4-byte Spill
	cmpl	$3000000, %eax                  # imm = 0x2DC6C0
	jl	.LBB0_35
	jmp	.LBB0_36
.LBB0_28:                               # %while.end.27
	movl	36(%rsp), %edi                  # 4-byte Reload
	callq	write@PLT
	xorl	%eax, %eax
	addq	$376, %rsp                      # imm = 0x178
	.cfi_def_cfa_offset 8
	retq
.LBB0_29:                               # %partial.290
                                        #   in Loop: Header=BB0_2 Depth=2
	.cfi_def_cfa_offset 384
	movl	328(%rsp), %eax                 # 4-byte Reload
	movq	336(%rsp), %rcx                 # 8-byte Reload
	movl	344(%rsp), %esi                 # 4-byte Reload
	movl	324(%rsp), %edx                 # 4-byte Reload
	movl	%esi, %edi
	addl	%edx, %edi
	movslq	%edx, %rdx
	movl	%edi, (%rcx,%rdx,4)
	addl	%eax, %esi
	movslq	%eax, %rdx
	movl	%esi, (%rcx,%rdx,4)
	addl	$1, %eax
	movl	%eax, 348(%rsp)                 # 4-byte Spill
	jmp	.LBB0_2
.LBB0_30:                               # %partial.291
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	324(%rsp), %eax                 # 4-byte Reload
	movl	352(%rsp), %ecx                 # 4-byte Reload
	cmpl	%ecx, %eax
	jge	.LBB0_3
# %bb.31:                               # %partial.292
                                        #   in Loop: Header=BB0_1 Depth=1
	movq	336(%rsp), %rax                 # 8-byte Reload
	movl	324(%rsp), %ecx                 # 4-byte Reload
	movl	344(%rsp), %edx                 # 4-byte Reload
	addl	%ecx, %edx
	movslq	%ecx, %rcx
	movl	%edx, (%rax,%rcx,4)
	jmp	.LBB0_3
.LBB0_32:                               # %partial.311
                                        #   in Loop: Header=BB0_6 Depth=2
	movl	296(%rsp), %eax                 # 4-byte Reload
	movq	304(%rsp), %rcx                 # 8-byte Reload
	movl	300(%rsp), %esi                 # 4-byte Reload
	movl	292(%rsp), %edx                 # 4-byte Reload
	movl	%edx, %r8d
	shll	%r8d
	movl	%esi, %edi
	addl	%r8d, %edi
	movslq	%edx, %rdx
	movl	%edi, (%rcx,%rdx,4)
	movl	%eax, %edx
	shll	%edx
	addl	%edx, %esi
	movslq	%eax, %rdx
	movl	%esi, (%rcx,%rdx,4)
	addl	$1, %eax
	movl	%eax, 316(%rsp)                 # 4-byte Spill
	jmp	.LBB0_6
.LBB0_33:                               # %partial.312
                                        #   in Loop: Header=BB0_5 Depth=1
	movl	292(%rsp), %eax                 # 4-byte Reload
	movl	352(%rsp), %ecx                 # 4-byte Reload
	cmpl	%ecx, %eax
	jge	.LBB0_7
# %bb.34:                               # %partial.313
                                        #   in Loop: Header=BB0_5 Depth=1
	movq	304(%rsp), %rax                 # 8-byte Reload
	movl	292(%rsp), %ecx                 # 4-byte Reload
	movl	300(%rsp), %edx                 # 4-byte Reload
	movl	%ecx, %esi
	shll	%esi
	addl	%esi, %edx
	movslq	%ecx, %rcx
	movl	%edx, (%rax,%rcx,4)
	jmp	.LBB0_7
.LBB0_35:                               # %partial.332
                                        #   in Loop: Header=BB0_27 Depth=1
	movl	12(%rsp), %ecx                  # 4-byte Reload
	movl	352(%rsp), %esi                 # 4-byte Reload
	movl	4(%rsp), %eax                   # 4-byte Reload
	movl	8(%rsp), %edx                   # 4-byte Reload
	imull	%esi, %edx
	addl	%edx, %eax
	movl	%ecx, %edx
	imull	%esi, %edx
	addl	%edx, %eax
	addl	$1, %ecx
	movl	%ecx, 28(%rsp)                  # 4-byte Spill
	movl	%eax, 32(%rsp)                  # 4-byte Spill
	jmp	.LBB0_27
.LBB0_36:                               # %partial.333
	movl	4(%rsp), %eax                   # 4-byte Reload
	movl	8(%rsp), %ecx                   # 4-byte Reload
	cmpl	$3000000, %ecx                  # imm = 0x2DC6C0
	movl	%eax, 36(%rsp)                  # 4-byte Spill
	jge	.LBB0_28
# %bb.37:                               # %partial.334
	movl	4(%rsp), %eax                   # 4-byte Reload
	movl	352(%rsp), %edx                 # 4-byte Reload
	movl	8(%rsp), %ecx                   # 4-byte Reload
	imull	%edx, %ecx
	addl	%ecx, %eax
	movl	%eax, 36(%rsp)                  # 4-byte Spill
	jmp	.LBB0_28
.Lfunc_end0:
	.size	main0, .Lfunc_end0-main0
	.cfi_endproc
                                        # -- End function
	.type	spl.global.left,@object         # @spl.global.left
	.bss
	.globl	spl.global.left
	.p2align	4, 0x0
spl.global.left:
	.zero	147456
	.size	spl.global.left, 147456

	.type	spl.global.right,@object        # @spl.global.right
	.globl	spl.global.right
	.p2align	4, 0x0
spl.global.right:
	.zero	147456
	.size	spl.global.right, 147456

	.type	spl.global.product,@object      # @spl.global.product
	.globl	spl.global.product
	.p2align	4, 0x0
spl.global.product:
	.zero	147456
	.size	spl.global.product, 147456

	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
	.addrsig_sym spl.global.left
	.addrsig_sym spl.global.right
	.addrsig_sym spl.global.product
