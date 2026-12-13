	.text
	.file	"program.ll"
	.globl	main0                           # -- Begin function main0
	.p2align	4, 0x90
	.type	main0,@function
main0:                                  # @main0
	.cfi_startproc
# %bb.0:                                # %entry
	subq	$504, %rsp                      # imm = 0x1F8
	.cfi_def_cfa_offset 512
	callq	read@PLT
	movl	%eax, 448(%rsp)                 # 4-byte Spill
	callq	read@PLT
	movl	%eax, 452(%rsp)                 # 4-byte Spill
	movq	spl.global.left@GOTPCREL(%rip), %rcx
	movq	%rcx, 456(%rsp)                 # 8-byte Spill
	movq	%rcx, %rax
	addq	$16384, %rax                    # imm = 0x4000
	movq	%rax, 464(%rsp)                 # 8-byte Spill
	movq	spl.global.right@GOTPCREL(%rip), %rax
	movq	%rax, 472(%rsp)                 # 8-byte Spill
	xorl	%edx, %edx
	movl	%edx, 484(%rsp)                 # 4-byte Spill
	movq	%rcx, 488(%rsp)                 # 8-byte Spill
	movq	%rax, 496(%rsp)                 # 8-byte Spill
.LBB0_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movq	496(%rsp), %rax                 # 8-byte Reload
	movq	488(%rsp), %rcx                 # 8-byte Reload
	movl	484(%rsp), %edx                 # 4-byte Reload
	movq	464(%rsp), %rsi                 # 8-byte Reload
	movl	%edx, (%rcx)
	movl	%edx, (%rax)
	addl	$1, %edx
	addq	$4, %rcx
	addq	$4, %rax
	cmpq	%rsi, %rcx
	movl	%edx, 484(%rsp)                 # 4-byte Spill
	movq	%rcx, 488(%rsp)                 # 8-byte Spill
	movq	%rax, 496(%rsp)                 # 8-byte Spill
	jne	.LBB0_1
# %bb.2:                                # %while.end.1
	movl	448(%rsp), %ecx                 # 4-byte Reload
	movq	spl.global.left@GOTPCREL(%rip), %rax
	addq	$4, %rax
	movq	%rax, 216(%rsp)                 # 8-byte Spill
	movq	spl.global.right@GOTPCREL(%rip), %rax
	addq	$4, %rax
	movq	%rax, 224(%rsp)                 # 8-byte Spill
	movq	spl.global.left@GOTPCREL(%rip), %rax
	addq	$8, %rax
	movq	%rax, 232(%rsp)                 # 8-byte Spill
	movq	spl.global.right@GOTPCREL(%rip), %rax
	addq	$8, %rax
	movq	%rax, 240(%rsp)                 # 8-byte Spill
	movq	spl.global.left@GOTPCREL(%rip), %rax
	addq	$12, %rax
	movq	%rax, 248(%rsp)                 # 8-byte Spill
	movq	spl.global.right@GOTPCREL(%rip), %rax
	addq	$12, %rax
	movq	%rax, 256(%rsp)                 # 8-byte Spill
	movq	spl.global.left@GOTPCREL(%rip), %rax
	addq	$16, %rax
	movq	%rax, 264(%rsp)                 # 8-byte Spill
	movq	spl.global.right@GOTPCREL(%rip), %rax
	addq	$16, %rax
	movq	%rax, 272(%rsp)                 # 8-byte Spill
	movq	spl.global.left@GOTPCREL(%rip), %rax
	addq	$20, %rax
	movq	%rax, 280(%rsp)                 # 8-byte Spill
	movq	spl.global.right@GOTPCREL(%rip), %rax
	addq	$20, %rax
	movq	%rax, 288(%rsp)                 # 8-byte Spill
	movq	spl.global.left@GOTPCREL(%rip), %rax
	addq	$24, %rax
	movq	%rax, 296(%rsp)                 # 8-byte Spill
	movq	spl.global.right@GOTPCREL(%rip), %rax
	addq	$24, %rax
	movq	%rax, 304(%rsp)                 # 8-byte Spill
	movq	spl.global.left@GOTPCREL(%rip), %rax
	addq	$28, %rax
	movq	%rax, 312(%rsp)                 # 8-byte Spill
	movq	spl.global.right@GOTPCREL(%rip), %rax
	addq	$28, %rax
	movq	%rax, 320(%rsp)                 # 8-byte Spill
	movq	spl.global.left@GOTPCREL(%rip), %rax
	addq	$32, %rax
	movq	%rax, 328(%rsp)                 # 8-byte Spill
	movq	spl.global.right@GOTPCREL(%rip), %rax
	addq	$32, %rax
	movq	%rax, 336(%rsp)                 # 8-byte Spill
	movq	spl.global.left@GOTPCREL(%rip), %rax
	addq	$36, %rax
	movq	%rax, 344(%rsp)                 # 8-byte Spill
	movq	spl.global.right@GOTPCREL(%rip), %rax
	addq	$36, %rax
	movq	%rax, 352(%rsp)                 # 8-byte Spill
	movq	spl.global.left@GOTPCREL(%rip), %rax
	addq	$40, %rax
	movq	%rax, 360(%rsp)                 # 8-byte Spill
	movq	spl.global.right@GOTPCREL(%rip), %rax
	addq	$40, %rax
	movq	%rax, 368(%rsp)                 # 8-byte Spill
	movq	spl.global.left@GOTPCREL(%rip), %rax
	addq	$44, %rax
	movq	%rax, 376(%rsp)                 # 8-byte Spill
	movq	spl.global.right@GOTPCREL(%rip), %rax
	addq	$44, %rax
	movq	%rax, 384(%rsp)                 # 8-byte Spill
	movq	spl.global.left@GOTPCREL(%rip), %rax
	addq	$48, %rax
	movq	%rax, 392(%rsp)                 # 8-byte Spill
	movq	spl.global.right@GOTPCREL(%rip), %rax
	addq	$48, %rax
	movq	%rax, 400(%rsp)                 # 8-byte Spill
	movq	spl.global.left@GOTPCREL(%rip), %rax
	addq	$52, %rax
	movq	%rax, 408(%rsp)                 # 8-byte Spill
	movq	spl.global.right@GOTPCREL(%rip), %rax
	addq	$52, %rax
	movq	%rax, 416(%rsp)                 # 8-byte Spill
	movq	spl.global.left@GOTPCREL(%rip), %rax
	addq	$56, %rax
	movq	%rax, 424(%rsp)                 # 8-byte Spill
	movq	spl.global.right@GOTPCREL(%rip), %rax
	addq	$56, %rax
	movq	%rax, 432(%rsp)                 # 8-byte Spill
	xorl	%eax, %eax
	cmpl	%ecx, %eax
	movl	%eax, 444(%rsp)                 # 4-byte Spill
	jl	.LBB0_4
.LBB0_3:                                # %while.end.3
	movl	444(%rsp), %edi                 # 4-byte Reload
	callq	write@PLT
	xorl	%eax, %eax
	addq	$504, %rsp                      # imm = 0x1F8
	.cfi_def_cfa_offset 8
	retq
.LBB0_4:                                # %guard.positive.234
	.cfi_def_cfa_offset 512
	movl	452(%rsp), %ecx                 # 4-byte Reload
	xorl	%eax, %eax
	cmpl	%ecx, %eax
	movl	%eax, 212(%rsp)                 # 4-byte Spill
	jge	.LBB0_27
# %bb.5:                                # %guard.dispatch.232
	movl	452(%rsp), %ecx                 # 4-byte Reload
	movq	472(%rsp), %rdx                 # 8-byte Reload
	movq	456(%rsp), %rax                 # 8-byte Reload
	movl	(%rax), %eax
	movl	(%rdx), %edx
	movl	$1, %esi
	cmpl	%ecx, %esi
	setl	%sil
	movb	%sil, 191(%rsp)                 # 1-byte Spill
	imull	%edx, %eax
	movl	%eax, 192(%rsp)                 # 4-byte Spill
	xorl	%eax, %eax
	cmpl	$16, %ecx
	movl	%eax, %ecx
	movl	%ecx, 196(%rsp)                 # 4-byte Spill
	movl	%eax, %ecx
	movl	%ecx, 200(%rsp)                 # 4-byte Spill
	movl	%eax, %ecx
	movl	%ecx, 204(%rsp)                 # 4-byte Spill
	movl	%eax, 208(%rsp)                 # 4-byte Spill
	jl	.LBB0_11
.LBB0_6:                                # %while.body.2.guard.235
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_8 Depth 2
                                        #     Child Loop BB0_10 Depth 2
	movl	196(%rsp), %eax                 # 4-byte Reload
	movl	200(%rsp), %ecx                 # 4-byte Reload
	movl	%ecx, 132(%rsp)                 # 4-byte Spill
	movl	%eax, 136(%rsp)                 # 4-byte Spill
	xorps	%xmm1, %xmm1
	movaps	%xmm1, %xmm0
	xorl	%eax, %eax
	movl	%eax, 140(%rsp)                 # 4-byte Spill
	movaps	%xmm1, 144(%rsp)                # 16-byte Spill
	movaps	%xmm0, 160(%rsp)                # 16-byte Spill
	jmp	.LBB0_8
.LBB0_7:                                # %while.end.5.guard.240
                                        #   in Loop: Header=BB0_6 Depth=1
	movl	448(%rsp), %edx                 # 4-byte Reload
	movl	136(%rsp), %ecx                 # 4-byte Reload
	movl	128(%rsp), %eax                 # 4-byte Reload
	addl	$1, %ecx
	cmpl	%edx, %ecx
	movl	%eax, %edx
	movl	%edx, 444(%rsp)                 # 4-byte Spill
	movl	%ecx, 196(%rsp)                 # 4-byte Spill
	movl	%eax, 200(%rsp)                 # 4-byte Spill
	jl	.LBB0_6
	jmp	.LBB0_3
.LBB0_8:                                # %partial.46.guard.245
                                        #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movaps	160(%rsp), %xmm0                # 16-byte Reload
	movaps	144(%rsp), %xmm1                # 16-byte Reload
	movl	140(%rsp), %eax                 # 4-byte Reload
	movl	452(%rsp), %ecx                 # 4-byte Reload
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
	movaps	%xmm0, 80(%rsp)                 # 16-byte Spill
	paddd	%xmm2, %xmm1
	movaps	%xmm1, 96(%rsp)                 # 16-byte Spill
	addl	$8, %eax
	movl	%eax, 124(%rsp)                 # 4-byte Spill
	subl	%eax, %ecx
	subl	$7, %ecx
	movl	%eax, 140(%rsp)                 # 4-byte Spill
	movaps	%xmm1, 144(%rsp)                # 16-byte Spill
	movaps	%xmm0, 160(%rsp)                # 16-byte Spill
	jg	.LBB0_8
	jmp	.LBB0_9
.LBB0_9:                                # %partial.48.guard.257
                                        #   in Loop: Header=BB0_6 Depth=1
	movl	124(%rsp), %eax                 # 4-byte Reload
	movl	452(%rsp), %edx                 # 4-byte Reload
	movaps	80(%rsp), %xmm0                 # 16-byte Reload
	movaps	96(%rsp), %xmm1                 # 16-byte Reload
	movl	132(%rsp), %ecx                 # 4-byte Reload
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
	movl	%ecx, 128(%rsp)                 # 4-byte Spill
	movl	%eax, 76(%rsp)                  # 4-byte Spill
	jge	.LBB0_7
.LBB0_10:                               # %simd.tail.53.guard.275
                                        #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movl	76(%rsp), %eax                  # 4-byte Reload
	movl	128(%rsp), %ecx                 # 4-byte Reload
	movl	452(%rsp), %edx                 # 4-byte Reload
	movq	spl.global.left@GOTPCREL(%rip), %rsi
	movslq	%eax, %rdi
	movl	(%rsi,%rdi,4), %esi
	movq	spl.global.right@GOTPCREL(%rip), %rdi
	movslq	%eax, %r8
	imull	(%rdi,%r8,4), %esi
	addl	%esi, %ecx
	addl	$1, %eax
	cmpl	%edx, %eax
	movl	%ecx, 128(%rsp)                 # 4-byte Spill
	movl	%eax, 76(%rsp)                  # 4-byte Spill
	jl	.LBB0_10
	jmp	.LBB0_7
.LBB0_11:                               # %while.body.2.guard.286
                                        # =>This Inner Loop Header: Depth=1
	movb	191(%rsp), %cl                  # 1-byte Reload
	movl	192(%rsp), %edx                 # 4-byte Reload
	movl	204(%rsp), %esi                 # 4-byte Reload
	movl	208(%rsp), %eax                 # 4-byte Reload
	movl	%esi, 64(%rsp)                  # 4-byte Spill
	addl	%edx, %eax
	movl	%eax, 68(%rsp)                  # 4-byte Spill
	testb	$1, %cl
	movl	%eax, 72(%rsp)                  # 4-byte Spill
	jne	.LBB0_13
.LBB0_12:                               # %while.end.5.guard.291
                                        #   in Loop: Header=BB0_11 Depth=1
	movl	448(%rsp), %edx                 # 4-byte Reload
	movl	64(%rsp), %ecx                  # 4-byte Reload
	movl	72(%rsp), %eax                  # 4-byte Reload
	addl	$1, %ecx
	cmpl	%edx, %ecx
	movl	%eax, %edx
	movl	%edx, 444(%rsp)                 # 4-byte Spill
	movl	%ecx, 204(%rsp)                 # 4-byte Spill
	movl	%eax, 208(%rsp)                 # 4-byte Spill
	jl	.LBB0_11
	jmp	.LBB0_3
.LBB0_13:                               # %simd.short.98.guard.302
                                        #   in Loop: Header=BB0_11 Depth=1
	movl	452(%rsp), %edx                 # 4-byte Reload
	movl	68(%rsp), %eax                  # 4-byte Reload
	movq	224(%rsp), %rsi                 # 8-byte Reload
	movq	216(%rsp), %rcx                 # 8-byte Reload
	movl	(%rcx), %ecx
	imull	(%rsi), %ecx
	addl	%ecx, %eax
	movl	%eax, 60(%rsp)                  # 4-byte Spill
	movl	$2, %ecx
	cmpl	%edx, %ecx
	movl	%eax, 72(%rsp)                  # 4-byte Spill
	jge	.LBB0_12
# %bb.14:                               # %simd.short.107.guard.309
                                        #   in Loop: Header=BB0_11 Depth=1
	movl	452(%rsp), %edx                 # 4-byte Reload
	movl	60(%rsp), %eax                  # 4-byte Reload
	movq	240(%rsp), %rsi                 # 8-byte Reload
	movq	232(%rsp), %rcx                 # 8-byte Reload
	movl	(%rcx), %ecx
	imull	(%rsi), %ecx
	addl	%ecx, %eax
	movl	%eax, 56(%rsp)                  # 4-byte Spill
	movl	$3, %ecx
	cmpl	%edx, %ecx
	movl	%eax, 72(%rsp)                  # 4-byte Spill
	jge	.LBB0_12
# %bb.15:                               # %simd.short.116.guard.316
                                        #   in Loop: Header=BB0_11 Depth=1
	movl	452(%rsp), %edx                 # 4-byte Reload
	movl	56(%rsp), %eax                  # 4-byte Reload
	movq	256(%rsp), %rsi                 # 8-byte Reload
	movq	248(%rsp), %rcx                 # 8-byte Reload
	movl	(%rcx), %ecx
	imull	(%rsi), %ecx
	addl	%ecx, %eax
	movl	%eax, 52(%rsp)                  # 4-byte Spill
	movl	$4, %ecx
	cmpl	%edx, %ecx
	movl	%eax, 72(%rsp)                  # 4-byte Spill
	jge	.LBB0_12
# %bb.16:                               # %simd.short.125.guard.323
                                        #   in Loop: Header=BB0_11 Depth=1
	movl	452(%rsp), %edx                 # 4-byte Reload
	movl	52(%rsp), %eax                  # 4-byte Reload
	movq	272(%rsp), %rsi                 # 8-byte Reload
	movq	264(%rsp), %rcx                 # 8-byte Reload
	movl	(%rcx), %ecx
	imull	(%rsi), %ecx
	addl	%ecx, %eax
	movl	%eax, 48(%rsp)                  # 4-byte Spill
	movl	$5, %ecx
	cmpl	%edx, %ecx
	movl	%eax, 72(%rsp)                  # 4-byte Spill
	jge	.LBB0_12
# %bb.17:                               # %simd.short.134.guard.330
                                        #   in Loop: Header=BB0_11 Depth=1
	movl	452(%rsp), %edx                 # 4-byte Reload
	movl	48(%rsp), %eax                  # 4-byte Reload
	movq	288(%rsp), %rsi                 # 8-byte Reload
	movq	280(%rsp), %rcx                 # 8-byte Reload
	movl	(%rcx), %ecx
	imull	(%rsi), %ecx
	addl	%ecx, %eax
	movl	%eax, 44(%rsp)                  # 4-byte Spill
	movl	$6, %ecx
	cmpl	%edx, %ecx
	movl	%eax, 72(%rsp)                  # 4-byte Spill
	jge	.LBB0_12
# %bb.18:                               # %simd.short.143.guard.337
                                        #   in Loop: Header=BB0_11 Depth=1
	movl	452(%rsp), %edx                 # 4-byte Reload
	movl	44(%rsp), %eax                  # 4-byte Reload
	movq	304(%rsp), %rsi                 # 8-byte Reload
	movq	296(%rsp), %rcx                 # 8-byte Reload
	movl	(%rcx), %ecx
	imull	(%rsi), %ecx
	addl	%ecx, %eax
	movl	%eax, 40(%rsp)                  # 4-byte Spill
	movl	$7, %ecx
	cmpl	%edx, %ecx
	movl	%eax, 72(%rsp)                  # 4-byte Spill
	jge	.LBB0_12
# %bb.19:                               # %simd.short.152.guard.344
                                        #   in Loop: Header=BB0_11 Depth=1
	movl	452(%rsp), %edx                 # 4-byte Reload
	movl	40(%rsp), %eax                  # 4-byte Reload
	movq	320(%rsp), %rsi                 # 8-byte Reload
	movq	312(%rsp), %rcx                 # 8-byte Reload
	movl	(%rcx), %ecx
	imull	(%rsi), %ecx
	addl	%ecx, %eax
	movl	%eax, 36(%rsp)                  # 4-byte Spill
	movl	$8, %ecx
	cmpl	%edx, %ecx
	movl	%eax, 72(%rsp)                  # 4-byte Spill
	jge	.LBB0_12
# %bb.20:                               # %simd.short.161.guard.351
                                        #   in Loop: Header=BB0_11 Depth=1
	movl	452(%rsp), %edx                 # 4-byte Reload
	movl	36(%rsp), %eax                  # 4-byte Reload
	movq	336(%rsp), %rsi                 # 8-byte Reload
	movq	328(%rsp), %rcx                 # 8-byte Reload
	movl	(%rcx), %ecx
	imull	(%rsi), %ecx
	addl	%ecx, %eax
	movl	%eax, 32(%rsp)                  # 4-byte Spill
	movl	$9, %ecx
	cmpl	%edx, %ecx
	movl	%eax, 72(%rsp)                  # 4-byte Spill
	jge	.LBB0_12
# %bb.21:                               # %simd.short.170.guard.358
                                        #   in Loop: Header=BB0_11 Depth=1
	movl	452(%rsp), %edx                 # 4-byte Reload
	movl	32(%rsp), %eax                  # 4-byte Reload
	movq	352(%rsp), %rsi                 # 8-byte Reload
	movq	344(%rsp), %rcx                 # 8-byte Reload
	movl	(%rcx), %ecx
	imull	(%rsi), %ecx
	addl	%ecx, %eax
	movl	%eax, 28(%rsp)                  # 4-byte Spill
	movl	$10, %ecx
	cmpl	%edx, %ecx
	movl	%eax, 72(%rsp)                  # 4-byte Spill
	jge	.LBB0_12
# %bb.22:                               # %simd.short.179.guard.365
                                        #   in Loop: Header=BB0_11 Depth=1
	movl	452(%rsp), %edx                 # 4-byte Reload
	movl	28(%rsp), %eax                  # 4-byte Reload
	movq	368(%rsp), %rsi                 # 8-byte Reload
	movq	360(%rsp), %rcx                 # 8-byte Reload
	movl	(%rcx), %ecx
	imull	(%rsi), %ecx
	addl	%ecx, %eax
	movl	%eax, 24(%rsp)                  # 4-byte Spill
	movl	$11, %ecx
	cmpl	%edx, %ecx
	movl	%eax, 72(%rsp)                  # 4-byte Spill
	jge	.LBB0_12
# %bb.23:                               # %simd.short.188.guard.372
                                        #   in Loop: Header=BB0_11 Depth=1
	movl	452(%rsp), %edx                 # 4-byte Reload
	movl	24(%rsp), %eax                  # 4-byte Reload
	movq	384(%rsp), %rsi                 # 8-byte Reload
	movq	376(%rsp), %rcx                 # 8-byte Reload
	movl	(%rcx), %ecx
	imull	(%rsi), %ecx
	addl	%ecx, %eax
	movl	%eax, 20(%rsp)                  # 4-byte Spill
	movl	$12, %ecx
	cmpl	%edx, %ecx
	movl	%eax, 72(%rsp)                  # 4-byte Spill
	jge	.LBB0_12
# %bb.24:                               # %simd.short.197.guard.379
                                        #   in Loop: Header=BB0_11 Depth=1
	movl	452(%rsp), %edx                 # 4-byte Reload
	movl	20(%rsp), %eax                  # 4-byte Reload
	movq	400(%rsp), %rsi                 # 8-byte Reload
	movq	392(%rsp), %rcx                 # 8-byte Reload
	movl	(%rcx), %ecx
	imull	(%rsi), %ecx
	addl	%ecx, %eax
	movl	%eax, 16(%rsp)                  # 4-byte Spill
	movl	$13, %ecx
	cmpl	%edx, %ecx
	movl	%eax, 72(%rsp)                  # 4-byte Spill
	jge	.LBB0_12
# %bb.25:                               # %simd.short.206.guard.386
                                        #   in Loop: Header=BB0_11 Depth=1
	movl	452(%rsp), %edx                 # 4-byte Reload
	movl	16(%rsp), %eax                  # 4-byte Reload
	movq	416(%rsp), %rsi                 # 8-byte Reload
	movq	408(%rsp), %rcx                 # 8-byte Reload
	movl	(%rcx), %ecx
	imull	(%rsi), %ecx
	addl	%ecx, %eax
	movl	%eax, 12(%rsp)                  # 4-byte Spill
	movl	$14, %ecx
	cmpl	%edx, %ecx
	movl	%eax, 72(%rsp)                  # 4-byte Spill
	jge	.LBB0_12
# %bb.26:                               # %simd.short.215.guard.393
                                        #   in Loop: Header=BB0_11 Depth=1
	movl	12(%rsp), %eax                  # 4-byte Reload
	movq	432(%rsp), %rdx                 # 8-byte Reload
	movq	424(%rsp), %rcx                 # 8-byte Reload
	movl	(%rcx), %ecx
	imull	(%rdx), %ecx
	addl	%ecx, %eax
	movl	%eax, 72(%rsp)                  # 4-byte Spill
	jmp	.LBB0_12
.LBB0_27:                               # %while.body.2.guard.399
                                        # =>This Inner Loop Header: Depth=1
	movl	212(%rsp), %eax                 # 4-byte Reload
	movl	448(%rsp), %edx                 # 4-byte Reload
	addl	$1, %eax
	xorl	%ecx, %ecx
	cmpl	%edx, %eax
	movl	%ecx, 444(%rsp)                 # 4-byte Spill
	movl	%eax, 212(%rsp)                 # 4-byte Spill
	jl	.LBB0_27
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
