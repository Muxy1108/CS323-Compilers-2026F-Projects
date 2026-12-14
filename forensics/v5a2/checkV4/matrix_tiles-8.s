	.text
	.file	"matrix_tiles-8.ll"
	.globl	main0                           # -- Begin function main0
	.p2align	4, 0x90
	.type	main0,@function
main0:                                  # @main0
	.cfi_startproc
# %bb.0:                                # %entry
	subq	$344, %rsp                      # imm = 0x158
	.cfi_def_cfa_offset 352
	callq	read@PLT
	movl	%eax, 308(%rsp)                 # 4-byte Spill
	callq	read@PLT
	movl	%eax, 312(%rsp)                 # 4-byte Spill
	callq	read@PLT
	movl	312(%rsp), %ecx                 # 4-byte Reload
	movl	%eax, 316(%rsp)                 # 4-byte Spill
	movl	%ecx, %eax
	addl	$1, %eax
	movl	%eax, 320(%rsp)                 # 4-byte Spill
	xorl	%eax, %eax
	cmpl	%ecx, %eax
	setl	%cl
	movb	%cl, 327(%rsp)                  # 1-byte Spill
	xorl	%eax, %eax
	testb	$1, %cl
	movl	%eax, 328(%rsp)                 # 4-byte Spill
	jne	.LBB0_1
	jmp	.LBB0_4
.LBB0_1:                                # %while.body.0
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_2 Depth 2
	movb	327(%rsp), %cl                  # 1-byte Reload
	movl	328(%rsp), %edx                 # 4-byte Reload
	movl	%edx, 276(%rsp)                 # 4-byte Spill
	movq	spl.global.left@GOTPCREL(%rip), %rax
	movslq	%edx, %rsi
	shlq	$8, %rsi
	addq	%rsi, %rax
	movq	%rax, 280(%rsp)                 # 8-byte Spill
	imull	$0, %edx, %eax
	movl	%eax, 292(%rsp)                 # 4-byte Spill
	movq	spl.global.right@GOTPCREL(%rip), %rax
	movslq	%edx, %rdx
	shlq	$8, %rdx
	addq	%rdx, %rax
	movq	%rax, 296(%rsp)                 # 8-byte Spill
	xorl	%eax, %eax
	testb	$1, %cl
	movl	%eax, 304(%rsp)                 # 4-byte Spill
	jne	.LBB0_2
	jmp	.LBB0_3
.LBB0_2:                                # %while.body.2
                                        #   Parent Loop BB0_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movl	312(%rsp), %ecx                 # 4-byte Reload
	movl	304(%rsp), %eax                 # 4-byte Reload
	movl	%eax, 268(%rsp)                 # 4-byte Spill
	addl	$1, %eax
	movl	%eax, 272(%rsp)                 # 4-byte Spill
	cmpl	%ecx, %eax
	jl	.LBB0_25
	jmp	.LBB0_26
.LBB0_3:                                # %while.end.3
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	312(%rsp), %ecx                 # 4-byte Reload
	movl	276(%rsp), %eax                 # 4-byte Reload
	addl	$1, %eax
	cmpl	%ecx, %eax
	movl	%eax, 328(%rsp)                 # 4-byte Spill
	jl	.LBB0_1
.LBB0_4:                                # %while.end.1
	movl	308(%rsp), %ecx                 # 4-byte Reload
	xorl	%eax, %eax
	cmpl	%ecx, %eax
	movl	%eax, %ecx
	movl	%ecx, 260(%rsp)                 # 4-byte Spill
	movl	%eax, 264(%rsp)                 # 4-byte Spill
	jge	.LBB0_24
.LBB0_5:                                # %while.body.4
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_6 Depth 2
                                        #       Child Loop BB0_7 Depth 3
                                        #         Child Loop BB0_8 Depth 4
                                        #           Child Loop BB0_9 Depth 5
                                        #         Child Loop BB0_12 Depth 4
                                        #           Child Loop BB0_13 Depth 5
                                        #           Child Loop BB0_15 Depth 5
                                        #           Child Loop BB0_17 Depth 5
                                        #           Child Loop BB0_19 Depth 5
	movb	327(%rsp), %cl                  # 1-byte Reload
	movl	312(%rsp), %edi                 # 4-byte Reload
	movl	260(%rsp), %esi                 # 4-byte Reload
	movl	264(%rsp), %eax                 # 4-byte Reload
	movl	%eax, 244(%rsp)                 # 4-byte Spill
	movl	%esi, 248(%rsp)                 # 4-byte Spill
	movl	%esi, %eax
	cltd
	idivl	%edi
	movl	316(%rsp), %eax                 # 4-byte Reload
	movl	%edx, 252(%rsp)                 # 4-byte Spill
	subl	%eax, %esi
	movq	spl.global.right@GOTPCREL(%rip), %rax
	movslq	%edx, %rdx
	movl	%esi, (%rax,%rdx,4)
	movl	$0, 336(%rsp)
	movl	$0, 332(%rsp)
	xorl	%eax, %eax
	testb	$1, %cl
	movl	%eax, 256(%rsp)                 # 4-byte Spill
	jne	.LBB0_6
	jmp	.LBB0_23
.LBB0_6:                                # %matrix.i.6
                                        #   Parent Loop BB0_5 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB0_7 Depth 3
                                        #         Child Loop BB0_8 Depth 4
                                        #           Child Loop BB0_9 Depth 5
                                        #         Child Loop BB0_12 Depth 4
                                        #           Child Loop BB0_13 Depth 5
                                        #           Child Loop BB0_15 Depth 5
                                        #           Child Loop BB0_17 Depth 5
                                        #           Child Loop BB0_19 Depth 5
	movb	327(%rsp), %cl                  # 1-byte Reload
	movl	312(%rsp), %esi                 # 4-byte Reload
	movl	256(%rsp), %eax                 # 4-byte Reload
	movl	%eax, 216(%rsp)                 # 4-byte Spill
	movl	%eax, %edx
	addl	$4, %edx
	movl	%edx, 220(%rsp)                 # 4-byte Spill
	cmpl	%esi, %edx
	setl	%dil
	movb	%dil, 227(%rsp)                 # 1-byte Spill
	cmpl	%esi, %edx
	cmovll	%edx, %esi
	movl	%eax, %edi
	addl	$1, %edi
	cmpl	%esi, %edi
	movl	%eax, %edx
	cmovll	%edi, %edx
	movl	%edx, 228(%rsp)                 # 4-byte Spill
	movl	%eax, %edi
	addl	$2, %edi
	cmpl	%esi, %edi
	movl	%eax, %edx
	cmovll	%edi, %edx
	movl	%edx, 232(%rsp)                 # 4-byte Spill
	movl	%eax, %edx
	addl	$3, %edx
	cmpl	%esi, %edx
	cmovll	%edx, %eax
	movl	%eax, 236(%rsp)                 # 4-byte Spill
	xorl	%eax, %eax
	testb	$1, %cl
	movl	%eax, 240(%rsp)                 # 4-byte Spill
	jne	.LBB0_7
	jmp	.LBB0_22
.LBB0_7:                                # %matrix.j.tile.8
                                        #   Parent Loop BB0_5 Depth=1
                                        #     Parent Loop BB0_6 Depth=2
                                        # =>    This Loop Header: Depth=3
                                        #         Child Loop BB0_8 Depth 4
                                        #           Child Loop BB0_9 Depth 5
                                        #         Child Loop BB0_12 Depth 4
                                        #           Child Loop BB0_13 Depth 5
                                        #           Child Loop BB0_15 Depth 5
                                        #           Child Loop BB0_17 Depth 5
                                        #           Child Loop BB0_19 Depth 5
	movl	312(%rsp), %ecx                 # 4-byte Reload
	movl	240(%rsp), %edx                 # 4-byte Reload
	movl	%edx, 204(%rsp)                 # 4-byte Spill
	movl	%edx, %eax
	addl	$32, %eax
	movl	%eax, 192(%rsp)                 # 4-byte Spill
	cmpl	%ecx, %eax
	setl	%sil
	movb	%sil, 199(%rsp)                 # 1-byte Spill
	cmpl	%ecx, %eax
	cmovll	%eax, %ecx
	movl	%ecx, 200(%rsp)                 # 4-byte Spill
	movl	%ecx, %eax
	subl	%edx, %eax
	movl	$8, %esi
	cltd
	idivl	%esi
	movl	204(%rsp), %eax                 # 4-byte Reload
	subl	%edx, %ecx
	movl	%ecx, 208(%rsp)                 # 4-byte Spill
	movl	%eax, 336(%rsp)
	cmpl	%ecx, %eax
	movl	%eax, 212(%rsp)                 # 4-byte Spill
	jge	.LBB0_11
.LBB0_8:                                # %matrix.vector.j.10
                                        #   Parent Loop BB0_5 Depth=1
                                        #     Parent Loop BB0_6 Depth=2
                                        #       Parent Loop BB0_7 Depth=3
                                        # =>      This Loop Header: Depth=4
                                        #           Child Loop BB0_9 Depth 5
	movl	320(%rsp), %ecx                 # 4-byte Reload
	movl	212(%rsp), %eax                 # 4-byte Reload
	movl	%eax, 336(%rsp)
	addl	$8, %eax
	movl	%eax, 56(%rsp)                  # 4-byte Spill
	movl	$0, 332(%rsp)
	xorps	%xmm1, %xmm1
	movaps	%xmm1, %xmm0
	xorl	%eax, %eax
	testl	%ecx, %ecx
	movl	%eax, 60(%rsp)                  # 4-byte Spill
	movaps	%xmm1, %xmm2
	movaps	%xmm2, 64(%rsp)                 # 16-byte Spill
	movaps	%xmm0, %xmm2
	movaps	%xmm2, 80(%rsp)                 # 16-byte Spill
	movaps	%xmm1, %xmm2
	movaps	%xmm2, 96(%rsp)                 # 16-byte Spill
	movaps	%xmm0, %xmm2
	movaps	%xmm2, 112(%rsp)                # 16-byte Spill
	movaps	%xmm1, %xmm2
	movaps	%xmm2, 128(%rsp)                # 16-byte Spill
	movaps	%xmm0, %xmm2
	movaps	%xmm2, 144(%rsp)                # 16-byte Spill
	movaps	%xmm1, 160(%rsp)                # 16-byte Spill
	movaps	%xmm0, 176(%rsp)                # 16-byte Spill
	jle	.LBB0_10
	jmp	.LBB0_9
.LBB0_9:                                # %matrix.vector.4x8.k.12
                                        #   Parent Loop BB0_5 Depth=1
                                        #     Parent Loop BB0_6 Depth=2
                                        #       Parent Loop BB0_7 Depth=3
                                        #         Parent Loop BB0_8 Depth=4
                                        # =>        This Inner Loop Header: Depth=5
	movaps	176(%rsp), %xmm0                # 16-byte Reload
	movaps	160(%rsp), %xmm1                # 16-byte Reload
	movaps	144(%rsp), %xmm2                # 16-byte Reload
	movaps	128(%rsp), %xmm3                # 16-byte Reload
	movaps	112(%rsp), %xmm4                # 16-byte Reload
	movaps	96(%rsp), %xmm5                 # 16-byte Reload
	movaps	80(%rsp), %xmm6                 # 16-byte Reload
	movaps	64(%rsp), %xmm7                 # 16-byte Reload
	movl	60(%rsp), %eax                  # 4-byte Reload
	movl	320(%rsp), %edx                 # 4-byte Reload
	movl	236(%rsp), %edi                 # 4-byte Reload
	movl	232(%rsp), %r8d                 # 4-byte Reload
	movl	228(%rsp), %r9d                 # 4-byte Reload
	movl	216(%rsp), %ecx                 # 4-byte Reload
	movl	%eax, 332(%rsp)
	movslq	%eax, %rsi
	movq	%rsi, %r11
	shlq	$8, %r11
	movq	spl.global.right@GOTPCREL(%rip), %r10
	addq	%r11, %r10
	movslq	336(%rsp), %r11
	movups	(%r10,%r11,4), %xmm13
	movups	16(%r10,%r11,4), %xmm11
	movslq	%ecx, %r11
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
	movslq	%r9d, %r10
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
	movslq	%r8d, %r9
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
	movl	%edi, 340(%rsp)
	movslq	%edi, %rdi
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
	movl	%eax, 60(%rsp)                  # 4-byte Spill
	movaps	%xmm7, 64(%rsp)                 # 16-byte Spill
	movaps	%xmm6, 80(%rsp)                 # 16-byte Spill
	movaps	%xmm5, 96(%rsp)                 # 16-byte Spill
	movaps	%xmm4, 112(%rsp)                # 16-byte Spill
	movaps	%xmm3, 128(%rsp)                # 16-byte Spill
	movaps	%xmm2, 144(%rsp)                # 16-byte Spill
	movaps	%xmm1, 160(%rsp)                # 16-byte Spill
	movaps	%xmm0, 176(%rsp)                # 16-byte Spill
	jl	.LBB0_9
	jmp	.LBB0_10
.LBB0_10:                               # %matrix.vector.4x8.k.exit.13
                                        #   in Loop: Header=BB0_8 Depth=4
	movl	56(%rsp), %eax                  # 4-byte Reload
	movl	208(%rsp), %ecx                 # 4-byte Reload
	movl	236(%rsp), %edi                 # 4-byte Reload
	movl	232(%rsp), %r8d                 # 4-byte Reload
	movl	228(%rsp), %r9d                 # 4-byte Reload
	movl	216(%rsp), %edx                 # 4-byte Reload
	movl	60(%rsp), %esi                  # 4-byte Reload
	movaps	64(%rsp), %xmm6                 # 16-byte Reload
	movaps	80(%rsp), %xmm7                 # 16-byte Reload
	movaps	96(%rsp), %xmm4                 # 16-byte Reload
	movaps	112(%rsp), %xmm5                # 16-byte Reload
	movaps	128(%rsp), %xmm2                # 16-byte Reload
	movaps	144(%rsp), %xmm3                # 16-byte Reload
	movaps	160(%rsp), %xmm0                # 16-byte Reload
	movaps	176(%rsp), %xmm1                # 16-byte Reload
	movl	%esi, 332(%rsp)
	movslq	%edx, %rsi
	shlq	$8, %rsi
	movq	spl.global.out@GOTPCREL(%rip), %rdx
	movq	%rdx, %r10
	addq	%rsi, %r10
	movslq	336(%rsp), %rsi
	movq	%rsi, 48(%rsp)                  # 8-byte Spill
	movups	%xmm7, 16(%r10,%rsi,4)
	movups	%xmm6, (%r10,%rsi,4)
	movslq	%r9d, %r10
	shlq	$8, %r10
	movq	%rdx, %r9
	addq	%r10, %r9
	movups	%xmm5, 16(%r9,%rsi,4)
	movups	%xmm4, (%r9,%rsi,4)
	movslq	%r8d, %r9
	shlq	$8, %r9
	movq	%rdx, %r8
	addq	%r9, %r8
	movups	%xmm3, 16(%r8,%rsi,4)
	movups	%xmm2, (%r8,%rsi,4)
	movl	%edi, 340(%rsp)
	movslq	%edi, %rdi
	shlq	$8, %rdi
	addq	%rdi, %rdx
	movups	%xmm1, 16(%rdx,%rsi,4)
	movups	%xmm0, (%rdx,%rsi,4)
	cmpl	%ecx, %eax
	movl	%eax, 212(%rsp)                 # 4-byte Spill
	jl	.LBB0_8
.LBB0_11:                               # %matrix.vector.j.exit.11
                                        #   in Loop: Header=BB0_7 Depth=3
	movl	208(%rsp), %eax                 # 4-byte Reload
	movl	200(%rsp), %ecx                 # 4-byte Reload
	movl	%eax, 336(%rsp)
	cmpl	%ecx, %eax
	movl	%eax, 44(%rsp)                  # 4-byte Spill
	jge	.LBB0_21
.LBB0_12:                               # %matrix.scalar.j.14
                                        #   Parent Loop BB0_5 Depth=1
                                        #     Parent Loop BB0_6 Depth=2
                                        #       Parent Loop BB0_7 Depth=3
                                        # =>      This Loop Header: Depth=4
                                        #           Child Loop BB0_13 Depth 5
                                        #           Child Loop BB0_15 Depth 5
                                        #           Child Loop BB0_17 Depth 5
                                        #           Child Loop BB0_19 Depth 5
	movl	320(%rsp), %ecx                 # 4-byte Reload
	movl	216(%rsp), %eax                 # 4-byte Reload
	movl	44(%rsp), %edx                  # 4-byte Reload
	movl	%edx, 336(%rsp)
	addl	$1, %edx
	movl	%edx, 28(%rsp)                  # 4-byte Spill
	movl	%eax, 340(%rsp)
	movl	$0, 332(%rsp)
	xorl	%eax, %eax
	cmpl	%ecx, %eax
	setl	%cl
	movb	%cl, 35(%rsp)                   # 1-byte Spill
	xorl	%eax, %eax
	testb	$1, %cl
	movl	%eax, %ecx
	movl	%ecx, 36(%rsp)                  # 4-byte Spill
	movl	%eax, 40(%rsp)                  # 4-byte Spill
	jne	.LBB0_13
	jmp	.LBB0_14
.LBB0_13:                               # %matrix.scalar.k.16
                                        #   Parent Loop BB0_5 Depth=1
                                        #     Parent Loop BB0_6 Depth=2
                                        #       Parent Loop BB0_7 Depth=3
                                        #         Parent Loop BB0_12 Depth=4
                                        # =>        This Inner Loop Header: Depth=5
	movl	40(%rsp), %eax                  # 4-byte Reload
	movl	36(%rsp), %ecx                  # 4-byte Reload
	movl	320(%rsp), %edx                 # 4-byte Reload
	movl	%ecx, 332(%rsp)
	movq	spl.global.left@GOTPCREL(%rip), %rsi
	movslq	340(%rsp), %rdi
	shlq	$8, %rdi
	addq	%rdi, %rsi
	movslq	%ecx, %rdi
	movl	(%rsi,%rdi,4), %esi
	movq	spl.global.right@GOTPCREL(%rip), %rdi
	movslq	%ecx, %r8
	shlq	$8, %r8
	addq	%r8, %rdi
	movl	336(%rsp), %r8d
	movslq	%r8d, %r8
	imull	(%rdi,%r8,4), %esi
	addl	%esi, %eax
	addl	$1, %ecx
	cmpl	%edx, %ecx
	movl	%ecx, 36(%rsp)                  # 4-byte Spill
	movl	%eax, 40(%rsp)                  # 4-byte Spill
	jl	.LBB0_13
.LBB0_14:                               # %matrix.scalar.k.exit.17
                                        #   in Loop: Header=BB0_12 Depth=4
	movb	35(%rsp), %cl                   # 1-byte Reload
	movl	228(%rsp), %eax                 # 4-byte Reload
	movl	40(%rsp), %edi                  # 4-byte Reload
	movq	spl.global.out@GOTPCREL(%rip), %rdx
	movslq	340(%rsp), %rsi
	shlq	$8, %rsi
	addq	%rsi, %rdx
	movslq	336(%rsp), %rsi
	movl	%edi, (%rdx,%rsi,4)
	movl	%eax, 340(%rsp)
	movl	$0, 332(%rsp)
	xorl	%eax, %eax
	testb	$1, %cl
	movl	%eax, %ecx
	movl	%ecx, 20(%rsp)                  # 4-byte Spill
	movl	%eax, 24(%rsp)                  # 4-byte Spill
	jne	.LBB0_15
	jmp	.LBB0_16
.LBB0_15:                               # %matrix.scalar.k.18
                                        #   Parent Loop BB0_5 Depth=1
                                        #     Parent Loop BB0_6 Depth=2
                                        #       Parent Loop BB0_7 Depth=3
                                        #         Parent Loop BB0_12 Depth=4
                                        # =>        This Inner Loop Header: Depth=5
	movl	24(%rsp), %eax                  # 4-byte Reload
	movl	20(%rsp), %ecx                  # 4-byte Reload
	movl	320(%rsp), %edx                 # 4-byte Reload
	movl	%ecx, 332(%rsp)
	movq	spl.global.left@GOTPCREL(%rip), %rsi
	movslq	340(%rsp), %rdi
	shlq	$8, %rdi
	addq	%rdi, %rsi
	movslq	%ecx, %rdi
	movl	(%rsi,%rdi,4), %esi
	movq	spl.global.right@GOTPCREL(%rip), %rdi
	movslq	%ecx, %r8
	shlq	$8, %r8
	addq	%r8, %rdi
	movl	336(%rsp), %r8d
	movslq	%r8d, %r8
	imull	(%rdi,%r8,4), %esi
	addl	%esi, %eax
	addl	$1, %ecx
	cmpl	%edx, %ecx
	movl	%ecx, 20(%rsp)                  # 4-byte Spill
	movl	%eax, 24(%rsp)                  # 4-byte Spill
	jl	.LBB0_15
.LBB0_16:                               # %matrix.scalar.k.exit.19
                                        #   in Loop: Header=BB0_12 Depth=4
	movb	35(%rsp), %cl                   # 1-byte Reload
	movl	232(%rsp), %eax                 # 4-byte Reload
	movl	24(%rsp), %edi                  # 4-byte Reload
	movq	spl.global.out@GOTPCREL(%rip), %rdx
	movslq	340(%rsp), %rsi
	shlq	$8, %rsi
	addq	%rsi, %rdx
	movslq	336(%rsp), %rsi
	movl	%edi, (%rdx,%rsi,4)
	movl	%eax, 340(%rsp)
	movl	$0, 332(%rsp)
	xorl	%eax, %eax
	testb	$1, %cl
	movl	%eax, %ecx
	movl	%ecx, 12(%rsp)                  # 4-byte Spill
	movl	%eax, 16(%rsp)                  # 4-byte Spill
	jne	.LBB0_17
	jmp	.LBB0_18
.LBB0_17:                               # %matrix.scalar.k.20
                                        #   Parent Loop BB0_5 Depth=1
                                        #     Parent Loop BB0_6 Depth=2
                                        #       Parent Loop BB0_7 Depth=3
                                        #         Parent Loop BB0_12 Depth=4
                                        # =>        This Inner Loop Header: Depth=5
	movl	16(%rsp), %eax                  # 4-byte Reload
	movl	12(%rsp), %ecx                  # 4-byte Reload
	movl	320(%rsp), %edx                 # 4-byte Reload
	movl	%ecx, 332(%rsp)
	movq	spl.global.left@GOTPCREL(%rip), %rsi
	movslq	340(%rsp), %rdi
	shlq	$8, %rdi
	addq	%rdi, %rsi
	movslq	%ecx, %rdi
	movl	(%rsi,%rdi,4), %esi
	movq	spl.global.right@GOTPCREL(%rip), %rdi
	movslq	%ecx, %r8
	shlq	$8, %r8
	addq	%r8, %rdi
	movl	336(%rsp), %r8d
	movslq	%r8d, %r8
	imull	(%rdi,%r8,4), %esi
	addl	%esi, %eax
	addl	$1, %ecx
	cmpl	%edx, %ecx
	movl	%ecx, 12(%rsp)                  # 4-byte Spill
	movl	%eax, 16(%rsp)                  # 4-byte Spill
	jl	.LBB0_17
.LBB0_18:                               # %matrix.scalar.k.exit.21
                                        #   in Loop: Header=BB0_12 Depth=4
	movb	35(%rsp), %cl                   # 1-byte Reload
	movl	236(%rsp), %eax                 # 4-byte Reload
	movl	16(%rsp), %edi                  # 4-byte Reload
	movq	spl.global.out@GOTPCREL(%rip), %rdx
	movslq	340(%rsp), %rsi
	shlq	$8, %rsi
	addq	%rsi, %rdx
	movslq	336(%rsp), %rsi
	movl	%edi, (%rdx,%rsi,4)
	movl	%eax, 340(%rsp)
	movl	$0, 332(%rsp)
	xorl	%eax, %eax
	testb	$1, %cl
	movl	%eax, %ecx
	movl	%ecx, 4(%rsp)                   # 4-byte Spill
	movl	%eax, 8(%rsp)                   # 4-byte Spill
	jne	.LBB0_19
	jmp	.LBB0_20
.LBB0_19:                               # %matrix.scalar.k.22
                                        #   Parent Loop BB0_5 Depth=1
                                        #     Parent Loop BB0_6 Depth=2
                                        #       Parent Loop BB0_7 Depth=3
                                        #         Parent Loop BB0_12 Depth=4
                                        # =>        This Inner Loop Header: Depth=5
	movl	8(%rsp), %eax                   # 4-byte Reload
	movl	4(%rsp), %ecx                   # 4-byte Reload
	movl	320(%rsp), %edx                 # 4-byte Reload
	movl	%ecx, 332(%rsp)
	movq	spl.global.left@GOTPCREL(%rip), %rsi
	movslq	340(%rsp), %rdi
	shlq	$8, %rdi
	addq	%rdi, %rsi
	movslq	%ecx, %rdi
	movl	(%rsi,%rdi,4), %esi
	movq	spl.global.right@GOTPCREL(%rip), %rdi
	movslq	%ecx, %r8
	shlq	$8, %r8
	addq	%r8, %rdi
	movl	336(%rsp), %r8d
	movslq	%r8d, %r8
	imull	(%rdi,%r8,4), %esi
	addl	%esi, %eax
	addl	$1, %ecx
	cmpl	%edx, %ecx
	movl	%ecx, 4(%rsp)                   # 4-byte Spill
	movl	%eax, 8(%rsp)                   # 4-byte Spill
	jl	.LBB0_19
.LBB0_20:                               # %matrix.scalar.k.exit.23
                                        #   in Loop: Header=BB0_12 Depth=4
	movl	28(%rsp), %eax                  # 4-byte Reload
	movl	200(%rsp), %ecx                 # 4-byte Reload
	movl	4(%rsp), %edx                   # 4-byte Reload
	movl	8(%rsp), %edi                   # 4-byte Reload
	movl	%edx, 332(%rsp)
	movq	spl.global.out@GOTPCREL(%rip), %rdx
	movslq	340(%rsp), %rsi
	shlq	$8, %rsi
	addq	%rsi, %rdx
	movslq	336(%rsp), %rsi
	movl	%edi, (%rdx,%rsi,4)
	cmpl	%ecx, %eax
	movl	%eax, 44(%rsp)                  # 4-byte Spill
	jl	.LBB0_12
.LBB0_21:                               # %matrix.scalar.j.exit.15
                                        #   in Loop: Header=BB0_7 Depth=3
	movl	192(%rsp), %eax                 # 4-byte Reload
	movb	199(%rsp), %cl                  # 1-byte Reload
	movl	44(%rsp), %edx                  # 4-byte Reload
	movl	%edx, 336(%rsp)
	testb	$1, %cl
	movl	%eax, 240(%rsp)                 # 4-byte Spill
	jne	.LBB0_7
.LBB0_22:                               # %matrix.j.tile.exit.9
                                        #   in Loop: Header=BB0_6 Depth=2
	movl	220(%rsp), %eax                 # 4-byte Reload
	movb	227(%rsp), %cl                  # 1-byte Reload
	testb	$1, %cl
	movl	%eax, 256(%rsp)                 # 4-byte Spill
	jne	.LBB0_6
	jmp	.LBB0_23
.LBB0_23:                               # %matrix.i.exit.7
                                        #   in Loop: Header=BB0_5 Depth=1
	movl	248(%rsp), %ecx                 # 4-byte Reload
	movl	312(%rsp), %edi                 # 4-byte Reload
	movl	316(%rsp), %edx                 # 4-byte Reload
	movl	252(%rsp), %eax                 # 4-byte Reload
	movl	320(%rsp), %esi                 # 4-byte Reload
	movl	%edi, 336(%rsp)
	movl	%esi, 332(%rsp)
	movq	spl.global.out@GOTPCREL(%rip), %rsi
	cltq
	shlq	$8, %rax
	addq	%rax, %rsi
	movl	%ecx, %eax
	addl	%edx, %eax
	cltd
	idivl	%edi
	movl	244(%rsp), %eax                 # 4-byte Reload
	movl	%edx, %edi
	movl	308(%rsp), %edx                 # 4-byte Reload
	movslq	%edi, %rdi
	addl	(%rsi,%rdi,4), %eax
	addl	$1, %ecx
	cmpl	%edx, %ecx
	movl	%ecx, 260(%rsp)                 # 4-byte Spill
	movl	%eax, 264(%rsp)                 # 4-byte Spill
	jl	.LBB0_5
.LBB0_24:                               # %while.end.5
	movl	264(%rsp), %edi                 # 4-byte Reload
	callq	write@PLT
	movq	spl.global.out@GOTPCREL(%rip), %rax
	movl	(%rax), %edi
	callq	write@PLT
                                        # kill: def $ecx killed $eax
	movl	312(%rsp), %eax                 # 4-byte Reload
	subl	$1, %eax
	movq	spl.global.out@GOTPCREL(%rip), %rcx
	movslq	%eax, %rdx
	shlq	$8, %rdx
	addq	%rdx, %rcx
	movslq	%eax, %rdx
	movl	(%rcx,%rdx,4), %edi
	cltq
	callq	write@PLT
	xorl	%eax, %eax
	addq	$344, %rsp                      # imm = 0x158
	.cfi_def_cfa_offset 8
	retq
.LBB0_25:                               # %partial.297
                                        #   in Loop: Header=BB0_2 Depth=2
	.cfi_def_cfa_offset 352
	movl	272(%rsp), %eax                 # 4-byte Reload
	movq	296(%rsp), %rcx                 # 8-byte Reload
	movl	276(%rsp), %esi                 # 4-byte Reload
	movq	280(%rsp), %rdx                 # 8-byte Reload
	movl	292(%rsp), %r8d                 # 4-byte Reload
	movl	268(%rsp), %edi                 # 4-byte Reload
	movl	%r8d, %r10d
	addl	%edi, %r10d
	movslq	%edi, %r9
	movl	%r10d, (%rdx,%r9,4)
	imull	$17, %edi, %r10d
	movl	%esi, %r9d
	addl	%r10d, %r9d
	addl	$0, %r9d
	movslq	%edi, %rdi
	movl	%r9d, (%rcx,%rdi,4)
	addl	%eax, %r8d
	movslq	%eax, %rdi
	movl	%r8d, (%rdx,%rdi,4)
	imull	$17, %eax, %edx
	addl	%edx, %esi
	addl	$0, %esi
	movslq	%eax, %rdx
	movl	%esi, (%rcx,%rdx,4)
	addl	$1, %eax
	movl	%eax, 304(%rsp)                 # 4-byte Spill
	jmp	.LBB0_2
.LBB0_26:                               # %partial.298
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	268(%rsp), %eax                 # 4-byte Reload
	movl	312(%rsp), %ecx                 # 4-byte Reload
	cmpl	%ecx, %eax
	jge	.LBB0_3
# %bb.27:                               # %partial.299
                                        #   in Loop: Header=BB0_1 Depth=1
	movq	296(%rsp), %rax                 # 8-byte Reload
	movl	268(%rsp), %ecx                 # 4-byte Reload
	movl	276(%rsp), %edx                 # 4-byte Reload
	movq	280(%rsp), %rsi                 # 8-byte Reload
	movl	292(%rsp), %r8d                 # 4-byte Reload
	addl	%ecx, %r8d
	movslq	%ecx, %rdi
	movl	%r8d, (%rsi,%rdi,4)
	imull	$17, %ecx, %esi
	addl	%esi, %edx
	addl	$0, %edx
	movslq	%ecx, %rcx
	movl	%edx, (%rax,%rcx,4)
	jmp	.LBB0_3
.Lfunc_end0:
	.size	main0, .Lfunc_end0-main0
	.cfi_endproc
                                        # -- End function
	.type	spl.global.left,@object         # @spl.global.left
	.bss
	.globl	spl.global.left
	.p2align	4, 0x0
spl.global.left:
	.zero	16384
	.size	spl.global.left, 16384

	.type	spl.global.right,@object        # @spl.global.right
	.globl	spl.global.right
	.p2align	4, 0x0
spl.global.right:
	.zero	16384
	.size	spl.global.right, 16384

	.type	spl.global.out,@object          # @spl.global.out
	.globl	spl.global.out
	.p2align	4, 0x0
spl.global.out:
	.zero	16384
	.size	spl.global.out, 16384

	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
	.addrsig_sym spl.global.left
	.addrsig_sym spl.global.right
	.addrsig_sym spl.global.out
