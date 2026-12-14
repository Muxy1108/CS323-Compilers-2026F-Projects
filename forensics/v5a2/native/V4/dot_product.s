	.text
	.file	"dot_product.spl.ll"
	.globl	main0                           # -- Begin function main0
	.p2align	4, 0x90
	.type	main0,@function
main0:                                  # @main0
	.cfi_startproc
# %bb.0:                                # %entry
	subq	$344, %rsp                      # imm = 0x158
	.cfi_def_cfa_offset 352
	callq	read@PLT
	movl	%eax, 288(%rsp)                 # 4-byte Spill
	callq	read@PLT
	movl	%eax, 292(%rsp)                 # 4-byte Spill
	movq	spl.global.left@GOTPCREL(%rip), %rcx
	movq	%rcx, 296(%rsp)                 # 8-byte Spill
	movq	%rcx, %rax
	addq	$16384, %rax                    # imm = 0x4000
	movq	%rax, 304(%rsp)                 # 8-byte Spill
	movq	spl.global.right@GOTPCREL(%rip), %rax
	movq	%rax, 312(%rsp)                 # 8-byte Spill
	xorl	%edx, %edx
	movl	%edx, 324(%rsp)                 # 4-byte Spill
	movq	%rcx, 328(%rsp)                 # 8-byte Spill
	movq	%rax, 336(%rsp)                 # 8-byte Spill
.LBB0_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movq	336(%rsp), %rax                 # 8-byte Reload
	movq	328(%rsp), %rcx                 # 8-byte Reload
	movl	324(%rsp), %edx                 # 4-byte Reload
	movq	304(%rsp), %rsi                 # 8-byte Reload
	movl	%edx, (%rcx)
	movl	%edx, (%rax)
	addl	$1, %edx
	addq	$4, %rcx
	addq	$4, %rax
	cmpq	%rsi, %rcx
	movl	%edx, 324(%rsp)                 # 4-byte Spill
	movq	%rcx, 328(%rsp)                 # 8-byte Spill
	movq	%rax, 336(%rsp)                 # 8-byte Spill
	jne	.LBB0_1
# %bb.2:                                # %while.end.1
	movl	288(%rsp), %ecx                 # 4-byte Reload
	movq	spl.global.left@GOTPCREL(%rip), %rax
	addq	$4, %rax
	movq	%rax, 184(%rsp)                 # 8-byte Spill
	movq	spl.global.right@GOTPCREL(%rip), %rax
	addq	$4, %rax
	movq	%rax, 192(%rsp)                 # 8-byte Spill
	movq	spl.global.left@GOTPCREL(%rip), %rax
	addq	$8, %rax
	movq	%rax, 200(%rsp)                 # 8-byte Spill
	movq	spl.global.right@GOTPCREL(%rip), %rax
	addq	$8, %rax
	movq	%rax, 208(%rsp)                 # 8-byte Spill
	movq	spl.global.left@GOTPCREL(%rip), %rax
	addq	$12, %rax
	movq	%rax, 216(%rsp)                 # 8-byte Spill
	movq	spl.global.right@GOTPCREL(%rip), %rax
	addq	$12, %rax
	movq	%rax, 224(%rsp)                 # 8-byte Spill
	movq	spl.global.left@GOTPCREL(%rip), %rax
	addq	$16, %rax
	movq	%rax, 232(%rsp)                 # 8-byte Spill
	movq	spl.global.right@GOTPCREL(%rip), %rax
	addq	$16, %rax
	movq	%rax, 240(%rsp)                 # 8-byte Spill
	movq	spl.global.left@GOTPCREL(%rip), %rax
	addq	$20, %rax
	movq	%rax, 248(%rsp)                 # 8-byte Spill
	movq	spl.global.right@GOTPCREL(%rip), %rax
	addq	$20, %rax
	movq	%rax, 256(%rsp)                 # 8-byte Spill
	movq	spl.global.left@GOTPCREL(%rip), %rax
	addq	$24, %rax
	movq	%rax, 264(%rsp)                 # 8-byte Spill
	movq	spl.global.right@GOTPCREL(%rip), %rax
	addq	$24, %rax
	movq	%rax, 272(%rsp)                 # 8-byte Spill
	xorl	%eax, %eax
	cmpl	%ecx, %eax
	movl	%eax, 284(%rsp)                 # 4-byte Spill
	jl	.LBB0_4
.LBB0_3:                                # %while.end.3
	movl	284(%rsp), %edi                 # 4-byte Reload
	callq	write@PLT
	xorl	%eax, %eax
	addq	$344, %rsp                      # imm = 0x158
	.cfi_def_cfa_offset 8
	retq
.LBB0_4:                                # %guard.positive.162
	.cfi_def_cfa_offset 352
	movl	292(%rsp), %ecx                 # 4-byte Reload
	xorl	%eax, %eax
	cmpl	%ecx, %eax
	movl	%eax, 180(%rsp)                 # 4-byte Spill
	jge	.LBB0_19
# %bb.5:                                # %guard.dispatch.160
	movl	292(%rsp), %ecx                 # 4-byte Reload
	movq	312(%rsp), %rdx                 # 8-byte Reload
	movq	296(%rsp), %rax                 # 8-byte Reload
	movl	(%rax), %eax
	movl	(%rdx), %edx
	movl	$1, %esi
	cmpl	%ecx, %esi
	setl	%sil
	movb	%sil, 159(%rsp)                 # 1-byte Spill
	imull	%edx, %eax
	movl	%eax, 160(%rsp)                 # 4-byte Spill
	xorl	%eax, %eax
	cmpl	$8, %ecx
	movl	%eax, %ecx
	movl	%ecx, 164(%rsp)                 # 4-byte Spill
	movl	%eax, %ecx
	movl	%ecx, 168(%rsp)                 # 4-byte Spill
	movl	%eax, %ecx
	movl	%ecx, 172(%rsp)                 # 4-byte Spill
	movl	%eax, 176(%rsp)                 # 4-byte Spill
	jl	.LBB0_11
.LBB0_6:                                # %while.body.2.guard.163
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_8 Depth 2
                                        #     Child Loop BB0_10 Depth 2
	movl	164(%rsp), %eax                 # 4-byte Reload
	movl	168(%rsp), %ecx                 # 4-byte Reload
	movl	%ecx, 100(%rsp)                 # 4-byte Spill
	movl	%eax, 104(%rsp)                 # 4-byte Spill
	xorps	%xmm1, %xmm1
	movaps	%xmm1, %xmm0
	xorl	%eax, %eax
	movl	%eax, 108(%rsp)                 # 4-byte Spill
	movaps	%xmm1, 112(%rsp)                # 16-byte Spill
	movaps	%xmm0, 128(%rsp)                # 16-byte Spill
	jmp	.LBB0_8
.LBB0_7:                                # %while.end.5.guard.168
                                        #   in Loop: Header=BB0_6 Depth=1
	movl	288(%rsp), %edx                 # 4-byte Reload
	movl	104(%rsp), %ecx                 # 4-byte Reload
	movl	96(%rsp), %eax                  # 4-byte Reload
	addl	$1, %ecx
	cmpl	%edx, %ecx
	movl	%eax, %edx
	movl	%edx, 284(%rsp)                 # 4-byte Spill
	movl	%ecx, 164(%rsp)                 # 4-byte Spill
	movl	%eax, 168(%rsp)                 # 4-byte Spill
	jl	.LBB0_6
	jmp	.LBB0_3
.LBB0_8:                                # %partial.46.guard.173
                                        #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movaps	128(%rsp), %xmm0                # 16-byte Reload
	movaps	112(%rsp), %xmm1                # 16-byte Reload
	movl	108(%rsp), %eax                 # 4-byte Reload
	movl	292(%rsp), %ecx                 # 4-byte Reload
	movslq	%eax, %rsi
	movq	spl.global.left@GOTPCREL(%rip), %rdi
	movq	spl.global.right@GOTPCREL(%rip), %rdx
	movups	(%rdi,%rsi,4), %xmm3
	movups	16(%rdi,%rsi,4), %xmm4
	movups	(%rdx,%rsi,4), %xmm6
	movups	16(%rdx,%rsi,4), %xmm5
	movaps	%xmm3, %xmm2
	pmuludq	%xmm6, %xmm2
	pshufd	$232, %xmm2, %xmm2              # xmm2 = xmm2[0,2,2,3]
	pshufd	$245, %xmm6, %xmm6              # xmm6 = xmm6[1,1,3,3]
	pshufd	$245, %xmm3, %xmm3              # xmm3 = xmm3[1,1,3,3]
	pmuludq	%xmm6, %xmm3
	pshufd	$232, %xmm3, %xmm3              # xmm3 = xmm3[0,2,2,3]
	punpckldq	%xmm3, %xmm2            # xmm2 = xmm2[0],xmm3[0],xmm2[1],xmm3[1]
	movaps	%xmm4, %xmm3
	pmuludq	%xmm5, %xmm3
	pshufd	$232, %xmm3, %xmm3              # xmm3 = xmm3[0,2,2,3]
	pshufd	$245, %xmm5, %xmm5              # xmm5 = xmm5[1,1,3,3]
	pshufd	$245, %xmm4, %xmm4              # xmm4 = xmm4[1,1,3,3]
	pmuludq	%xmm5, %xmm4
	pshufd	$232, %xmm4, %xmm4              # xmm4 = xmm4[0,2,2,3]
	punpckldq	%xmm4, %xmm3            # xmm3 = xmm3[0],xmm4[0],xmm3[1],xmm4[1]
	paddd	%xmm3, %xmm0
	movaps	%xmm0, 48(%rsp)                 # 16-byte Spill
	paddd	%xmm2, %xmm1
	movaps	%xmm1, 64(%rsp)                 # 16-byte Spill
	addl	$8, %eax
	movl	%eax, 92(%rsp)                  # 4-byte Spill
	subl	%eax, %ecx
	subl	$7, %ecx
	movl	%eax, 108(%rsp)                 # 4-byte Spill
	movaps	%xmm1, 112(%rsp)                # 16-byte Spill
	movaps	%xmm0, 128(%rsp)                # 16-byte Spill
	jg	.LBB0_8
	jmp	.LBB0_9
.LBB0_9:                                # %partial.48.guard.185
                                        #   in Loop: Header=BB0_6 Depth=1
	movl	92(%rsp), %eax                  # 4-byte Reload
	movl	292(%rsp), %edx                 # 4-byte Reload
	movaps	48(%rsp), %xmm0                 # 16-byte Reload
	movaps	64(%rsp), %xmm1                 # 16-byte Reload
	movl	100(%rsp), %ecx                 # 4-byte Reload
	movd	%xmm1, %esi
	addl	%esi, %ecx
	pshufd	$85, %xmm1, %xmm2               # xmm2 = xmm1[1,1,1,1]
	movd	%xmm2, %esi
	addl	%esi, %ecx
	pshufd	$238, %xmm1, %xmm2              # xmm2 = xmm1[2,3,2,3]
	movd	%xmm2, %esi
	addl	%esi, %ecx
	pshufd	$255, %xmm1, %xmm1              # xmm1 = xmm1[3,3,3,3]
	movd	%xmm1, %esi
	addl	%esi, %ecx
	movd	%xmm0, %esi
	addl	%esi, %ecx
	pshufd	$85, %xmm0, %xmm1               # xmm1 = xmm0[1,1,1,1]
	movd	%xmm1, %esi
	addl	%esi, %ecx
	pshufd	$238, %xmm0, %xmm1              # xmm1 = xmm0[2,3,2,3]
	movd	%xmm1, %esi
	addl	%esi, %ecx
	pshufd	$255, %xmm0, %xmm0              # xmm0 = xmm0[3,3,3,3]
	movd	%xmm0, %esi
	addl	%esi, %ecx
	cmpl	%edx, %eax
	movl	%ecx, 96(%rsp)                  # 4-byte Spill
	movl	%eax, 44(%rsp)                  # 4-byte Spill
	jge	.LBB0_7
.LBB0_10:                               # %simd.tail.53.guard.203
                                        #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movl	44(%rsp), %eax                  # 4-byte Reload
	movl	96(%rsp), %ecx                  # 4-byte Reload
	movl	292(%rsp), %edx                 # 4-byte Reload
	movq	spl.global.left@GOTPCREL(%rip), %rsi
	movslq	%eax, %rdi
	movl	(%rsi,%rdi,4), %esi
	movq	spl.global.right@GOTPCREL(%rip), %rdi
	movslq	%eax, %r8
	imull	(%rdi,%r8,4), %esi
	addl	%esi, %ecx
	addl	$1, %eax
	cmpl	%edx, %eax
	movl	%ecx, 96(%rsp)                  # 4-byte Spill
	movl	%eax, 44(%rsp)                  # 4-byte Spill
	jl	.LBB0_10
	jmp	.LBB0_7
.LBB0_11:                               # %while.body.2.guard.214
                                        # =>This Inner Loop Header: Depth=1
	movb	159(%rsp), %cl                  # 1-byte Reload
	movl	160(%rsp), %edx                 # 4-byte Reload
	movl	172(%rsp), %esi                 # 4-byte Reload
	movl	176(%rsp), %eax                 # 4-byte Reload
	movl	%esi, 32(%rsp)                  # 4-byte Spill
	addl	%edx, %eax
	movl	%eax, 36(%rsp)                  # 4-byte Spill
	testb	$1, %cl
	movl	%eax, 40(%rsp)                  # 4-byte Spill
	jne	.LBB0_13
.LBB0_12:                               # %while.end.5.guard.219
                                        #   in Loop: Header=BB0_11 Depth=1
	movl	288(%rsp), %edx                 # 4-byte Reload
	movl	32(%rsp), %ecx                  # 4-byte Reload
	movl	40(%rsp), %eax                  # 4-byte Reload
	addl	$1, %ecx
	cmpl	%edx, %ecx
	movl	%eax, %edx
	movl	%edx, 284(%rsp)                 # 4-byte Spill
	movl	%ecx, 172(%rsp)                 # 4-byte Spill
	movl	%eax, 176(%rsp)                 # 4-byte Spill
	jl	.LBB0_11
	jmp	.LBB0_3
.LBB0_13:                               # %simd.short.98.guard.230
                                        #   in Loop: Header=BB0_11 Depth=1
	movl	292(%rsp), %edx                 # 4-byte Reload
	movl	36(%rsp), %eax                  # 4-byte Reload
	movq	192(%rsp), %rsi                 # 8-byte Reload
	movq	184(%rsp), %rcx                 # 8-byte Reload
	movl	(%rcx), %ecx
	imull	(%rsi), %ecx
	addl	%ecx, %eax
	movl	%eax, 28(%rsp)                  # 4-byte Spill
	movl	$2, %ecx
	cmpl	%edx, %ecx
	movl	%eax, 40(%rsp)                  # 4-byte Spill
	jge	.LBB0_12
# %bb.14:                               # %simd.short.107.guard.237
                                        #   in Loop: Header=BB0_11 Depth=1
	movl	292(%rsp), %edx                 # 4-byte Reload
	movl	28(%rsp), %eax                  # 4-byte Reload
	movq	208(%rsp), %rsi                 # 8-byte Reload
	movq	200(%rsp), %rcx                 # 8-byte Reload
	movl	(%rcx), %ecx
	imull	(%rsi), %ecx
	addl	%ecx, %eax
	movl	%eax, 24(%rsp)                  # 4-byte Spill
	movl	$3, %ecx
	cmpl	%edx, %ecx
	movl	%eax, 40(%rsp)                  # 4-byte Spill
	jge	.LBB0_12
# %bb.15:                               # %simd.short.116.guard.244
                                        #   in Loop: Header=BB0_11 Depth=1
	movl	292(%rsp), %edx                 # 4-byte Reload
	movl	24(%rsp), %eax                  # 4-byte Reload
	movq	224(%rsp), %rsi                 # 8-byte Reload
	movq	216(%rsp), %rcx                 # 8-byte Reload
	movl	(%rcx), %ecx
	imull	(%rsi), %ecx
	addl	%ecx, %eax
	movl	%eax, 20(%rsp)                  # 4-byte Spill
	movl	$4, %ecx
	cmpl	%edx, %ecx
	movl	%eax, 40(%rsp)                  # 4-byte Spill
	jge	.LBB0_12
# %bb.16:                               # %simd.short.125.guard.251
                                        #   in Loop: Header=BB0_11 Depth=1
	movl	292(%rsp), %edx                 # 4-byte Reload
	movl	20(%rsp), %eax                  # 4-byte Reload
	movq	240(%rsp), %rsi                 # 8-byte Reload
	movq	232(%rsp), %rcx                 # 8-byte Reload
	movl	(%rcx), %ecx
	imull	(%rsi), %ecx
	addl	%ecx, %eax
	movl	%eax, 16(%rsp)                  # 4-byte Spill
	movl	$5, %ecx
	cmpl	%edx, %ecx
	movl	%eax, 40(%rsp)                  # 4-byte Spill
	jge	.LBB0_12
# %bb.17:                               # %simd.short.134.guard.258
                                        #   in Loop: Header=BB0_11 Depth=1
	movl	292(%rsp), %edx                 # 4-byte Reload
	movl	16(%rsp), %eax                  # 4-byte Reload
	movq	256(%rsp), %rsi                 # 8-byte Reload
	movq	248(%rsp), %rcx                 # 8-byte Reload
	movl	(%rcx), %ecx
	imull	(%rsi), %ecx
	addl	%ecx, %eax
	movl	%eax, 12(%rsp)                  # 4-byte Spill
	movl	$6, %ecx
	cmpl	%edx, %ecx
	movl	%eax, 40(%rsp)                  # 4-byte Spill
	jge	.LBB0_12
# %bb.18:                               # %simd.short.143.guard.265
                                        #   in Loop: Header=BB0_11 Depth=1
	movl	12(%rsp), %eax                  # 4-byte Reload
	movq	272(%rsp), %rdx                 # 8-byte Reload
	movq	264(%rsp), %rcx                 # 8-byte Reload
	movl	(%rcx), %ecx
	imull	(%rdx), %ecx
	addl	%ecx, %eax
	movl	%eax, 40(%rsp)                  # 4-byte Spill
	jmp	.LBB0_12
.LBB0_19:                               # %while.body.2.guard.271
                                        # =>This Inner Loop Header: Depth=1
	movl	180(%rsp), %eax                 # 4-byte Reload
	movl	288(%rsp), %edx                 # 4-byte Reload
	addl	$1, %eax
	xorl	%ecx, %ecx
	cmpl	%edx, %eax
	movl	%ecx, 284(%rsp)                 # 4-byte Spill
	movl	%eax, 180(%rsp)                 # 4-byte Spill
	jl	.LBB0_19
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

	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
	.addrsig_sym spl.global.left
	.addrsig_sym spl.global.right
