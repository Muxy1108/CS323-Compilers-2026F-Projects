	.text
	.file	"no-guard-hoist-dot_product.ll"
	.globl	main0                           # -- Begin function main0
	.p2align	4, 0x90
	.type	main0,@function
main0:                                  # @main0
	.cfi_startproc
# %bb.0:                                # %entry
	subq	$200, %rsp
	.cfi_def_cfa_offset 208
	callq	read@PLT
	movl	%eax, 144(%rsp)                 # 4-byte Spill
	callq	read@PLT
	movl	%eax, 148(%rsp)                 # 4-byte Spill
	movq	spl.global.left@GOTPCREL(%rip), %rcx
	movq	%rcx, 152(%rsp)                 # 8-byte Spill
	movq	%rcx, %rax
	addq	$16384, %rax                    # imm = 0x4000
	movq	%rax, 160(%rsp)                 # 8-byte Spill
	movq	spl.global.right@GOTPCREL(%rip), %rax
	movq	%rax, 168(%rsp)                 # 8-byte Spill
	xorl	%edx, %edx
	movl	%edx, 180(%rsp)                 # 4-byte Spill
	movq	%rcx, 184(%rsp)                 # 8-byte Spill
	movq	%rax, 192(%rsp)                 # 8-byte Spill
.LBB0_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movq	192(%rsp), %rax                 # 8-byte Reload
	movq	184(%rsp), %rcx                 # 8-byte Reload
	movl	180(%rsp), %edx                 # 4-byte Reload
	movq	160(%rsp), %rsi                 # 8-byte Reload
	movl	%edx, (%rcx)
	movl	%edx, (%rax)
	addl	$1, %edx
	addq	$4, %rcx
	addq	$4, %rax
	cmpq	%rsi, %rcx
	movl	%edx, 180(%rsp)                 # 4-byte Spill
	movq	%rcx, 184(%rsp)                 # 8-byte Spill
	movq	%rax, 192(%rsp)                 # 8-byte Spill
	jne	.LBB0_1
# %bb.2:                                # %while.end.1
	movl	144(%rsp), %ecx                 # 4-byte Reload
	movl	148(%rsp), %edx                 # 4-byte Reload
	xorl	%eax, %eax
	cmpl	%edx, %eax
	setl	%al
	movb	%al, 135(%rsp)                  # 1-byte Spill
	xorl	%eax, %eax
	cmpl	%ecx, %eax
	movl	%eax, %ecx
	movl	%ecx, 136(%rsp)                 # 4-byte Spill
	movl	%eax, 140(%rsp)                 # 4-byte Spill
	jge	.LBB0_6
.LBB0_3:                                # %while.body.2
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_15 Depth 2
                                        #     Child Loop BB0_17 Depth 2
	movb	135(%rsp), %cl                  # 1-byte Reload
	movl	136(%rsp), %edx                 # 4-byte Reload
	movl	140(%rsp), %eax                 # 4-byte Reload
	movl	%eax, 120(%rsp)                 # 4-byte Spill
	movl	%edx, 124(%rsp)                 # 4-byte Spill
	testb	$1, %cl
	movl	%eax, 128(%rsp)                 # 4-byte Spill
	jne	.LBB0_4
	jmp	.LBB0_5
.LBB0_4:                                # %while.body.4
                                        #   in Loop: Header=BB0_3 Depth=1
	movl	148(%rsp), %eax                 # 4-byte Reload
	cmpl	$8, %eax
	jge	.LBB0_14
	jmp	.LBB0_7
.LBB0_5:                                # %while.end.5
                                        #   in Loop: Header=BB0_3 Depth=1
	movl	144(%rsp), %edx                 # 4-byte Reload
	movl	124(%rsp), %ecx                 # 4-byte Reload
	movl	128(%rsp), %eax                 # 4-byte Reload
	addl	$1, %ecx
	cmpl	%edx, %ecx
	movl	%ecx, 136(%rsp)                 # 4-byte Spill
	movl	%eax, 140(%rsp)                 # 4-byte Spill
	jl	.LBB0_3
.LBB0_6:                                # %while.end.3
	movl	140(%rsp), %edi                 # 4-byte Reload
	callq	write@PLT
	xorl	%eax, %eax
	addq	$200, %rsp
	.cfi_def_cfa_offset 8
	retq
.LBB0_7:                                # %simd.short.52
                                        #   in Loop: Header=BB0_3 Depth=1
	.cfi_def_cfa_offset 208
	movl	148(%rsp), %edx                 # 4-byte Reload
	movl	120(%rsp), %eax                 # 4-byte Reload
	movq	168(%rsp), %rsi                 # 8-byte Reload
	movq	152(%rsp), %rcx                 # 8-byte Reload
	movl	(%rcx), %ecx
	imull	(%rsi), %ecx
	addl	%ecx, %eax
	movl	%eax, 116(%rsp)                 # 4-byte Spill
	movl	$1, %ecx
	cmpl	%edx, %ecx
	movl	%eax, 128(%rsp)                 # 4-byte Spill
	jge	.LBB0_5
# %bb.8:                                # %simd.short.98
                                        #   in Loop: Header=BB0_3 Depth=1
	movl	148(%rsp), %edx                 # 4-byte Reload
	movl	116(%rsp), %eax                 # 4-byte Reload
	movq	spl.global.left@GOTPCREL(%rip), %rcx
	movl	4(%rcx), %ecx
	movq	spl.global.right@GOTPCREL(%rip), %rsi
	imull	4(%rsi), %ecx
	addl	%ecx, %eax
	movl	%eax, 112(%rsp)                 # 4-byte Spill
	movl	$2, %ecx
	cmpl	%edx, %ecx
	movl	%eax, 128(%rsp)                 # 4-byte Spill
	jge	.LBB0_5
# %bb.9:                                # %simd.short.107
                                        #   in Loop: Header=BB0_3 Depth=1
	movl	148(%rsp), %edx                 # 4-byte Reload
	movl	112(%rsp), %eax                 # 4-byte Reload
	movq	spl.global.left@GOTPCREL(%rip), %rcx
	movl	8(%rcx), %ecx
	movq	spl.global.right@GOTPCREL(%rip), %rsi
	imull	8(%rsi), %ecx
	addl	%ecx, %eax
	movl	%eax, 108(%rsp)                 # 4-byte Spill
	movl	$3, %ecx
	cmpl	%edx, %ecx
	movl	%eax, 128(%rsp)                 # 4-byte Spill
	jge	.LBB0_5
# %bb.10:                               # %simd.short.116
                                        #   in Loop: Header=BB0_3 Depth=1
	movl	148(%rsp), %edx                 # 4-byte Reload
	movl	108(%rsp), %eax                 # 4-byte Reload
	movq	spl.global.left@GOTPCREL(%rip), %rcx
	movl	12(%rcx), %ecx
	movq	spl.global.right@GOTPCREL(%rip), %rsi
	imull	12(%rsi), %ecx
	addl	%ecx, %eax
	movl	%eax, 104(%rsp)                 # 4-byte Spill
	movl	$4, %ecx
	cmpl	%edx, %ecx
	movl	%eax, 128(%rsp)                 # 4-byte Spill
	jge	.LBB0_5
# %bb.11:                               # %simd.short.125
                                        #   in Loop: Header=BB0_3 Depth=1
	movl	148(%rsp), %edx                 # 4-byte Reload
	movl	104(%rsp), %eax                 # 4-byte Reload
	movq	spl.global.left@GOTPCREL(%rip), %rcx
	movl	16(%rcx), %ecx
	movq	spl.global.right@GOTPCREL(%rip), %rsi
	imull	16(%rsi), %ecx
	addl	%ecx, %eax
	movl	%eax, 100(%rsp)                 # 4-byte Spill
	movl	$5, %ecx
	cmpl	%edx, %ecx
	movl	%eax, 128(%rsp)                 # 4-byte Spill
	jge	.LBB0_5
# %bb.12:                               # %simd.short.134
                                        #   in Loop: Header=BB0_3 Depth=1
	movl	148(%rsp), %edx                 # 4-byte Reload
	movl	100(%rsp), %eax                 # 4-byte Reload
	movq	spl.global.left@GOTPCREL(%rip), %rcx
	movl	20(%rcx), %ecx
	movq	spl.global.right@GOTPCREL(%rip), %rsi
	imull	20(%rsi), %ecx
	addl	%ecx, %eax
	movl	%eax, 96(%rsp)                  # 4-byte Spill
	movl	$6, %ecx
	cmpl	%edx, %ecx
	movl	%eax, 128(%rsp)                 # 4-byte Spill
	jge	.LBB0_5
# %bb.13:                               # %simd.short.143
                                        #   in Loop: Header=BB0_3 Depth=1
	movl	96(%rsp), %eax                  # 4-byte Reload
	movq	spl.global.left@GOTPCREL(%rip), %rcx
	movl	24(%rcx), %ecx
	movq	spl.global.right@GOTPCREL(%rip), %rdx
	imull	24(%rdx), %ecx
	addl	%ecx, %eax
	movl	%eax, 128(%rsp)                 # 4-byte Spill
	jmp	.LBB0_5
.LBB0_14:                               # %simd.init.47
                                        #   in Loop: Header=BB0_3 Depth=1
	xorps	%xmm1, %xmm1
	movaps	%xmm1, %xmm0
	xorl	%eax, %eax
	movl	%eax, 60(%rsp)                  # 4-byte Spill
	movaps	%xmm1, 64(%rsp)                 # 16-byte Spill
	movaps	%xmm0, 80(%rsp)                 # 16-byte Spill
	jmp	.LBB0_15
.LBB0_15:                               # %partial.46
                                        #   Parent Loop BB0_3 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movaps	80(%rsp), %xmm0                 # 16-byte Reload
	movaps	64(%rsp), %xmm1                 # 16-byte Reload
	movl	60(%rsp), %eax                  # 4-byte Reload
	movl	148(%rsp), %ecx                 # 4-byte Reload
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
	movaps	%xmm0, 16(%rsp)                 # 16-byte Spill
	paddd	%xmm2, %xmm1
	movaps	%xmm1, 32(%rsp)                 # 16-byte Spill
	addl	$8, %eax
	movl	%eax, 56(%rsp)                  # 4-byte Spill
	subl	%eax, %ecx
	subl	$7, %ecx
	movl	%eax, 60(%rsp)                  # 4-byte Spill
	movaps	%xmm1, 64(%rsp)                 # 16-byte Spill
	movaps	%xmm0, 80(%rsp)                 # 16-byte Spill
	jg	.LBB0_15
	jmp	.LBB0_16
.LBB0_16:                               # %partial.48
                                        #   in Loop: Header=BB0_3 Depth=1
	movl	56(%rsp), %eax                  # 4-byte Reload
	movl	148(%rsp), %edx                 # 4-byte Reload
	movaps	16(%rsp), %xmm0                 # 16-byte Reload
	movaps	32(%rsp), %xmm1                 # 16-byte Reload
	movl	120(%rsp), %ecx                 # 4-byte Reload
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
	movl	%ecx, %edx
	movl	%edx, 128(%rsp)                 # 4-byte Spill
	movl	%ecx, 8(%rsp)                   # 4-byte Spill
	movl	%eax, 12(%rsp)                  # 4-byte Spill
	jge	.LBB0_5
.LBB0_17:                               # %simd.tail.53
                                        #   Parent Loop BB0_3 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movl	12(%rsp), %eax                  # 4-byte Reload
	movl	8(%rsp), %ecx                   # 4-byte Reload
	movl	148(%rsp), %edx                 # 4-byte Reload
	movq	spl.global.left@GOTPCREL(%rip), %rsi
	movslq	%eax, %rdi
	movl	(%rsi,%rdi,4), %esi
	movq	spl.global.right@GOTPCREL(%rip), %rdi
	movslq	%eax, %r8
	imull	(%rdi,%r8,4), %esi
	addl	%esi, %ecx
	addl	$1, %eax
	cmpl	%edx, %eax
	movl	%ecx, %edx
	movl	%edx, 128(%rsp)                 # 4-byte Spill
	movl	%ecx, 8(%rsp)                   # 4-byte Spill
	movl	%eax, 12(%rsp)                  # 4-byte Spill
	jl	.LBB0_17
	jmp	.LBB0_5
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
