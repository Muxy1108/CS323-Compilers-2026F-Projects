	.text
	.file	"no-short-dot-dot_product.ll"
	.globl	main0                           # -- Begin function main0
	.p2align	4, 0x90
	.type	main0,@function
main0:                                  # @main0
	.cfi_startproc
# %bb.0:                                # %entry
	subq	$152, %rsp
	.cfi_def_cfa_offset 160
	callq	read@PLT
	movl	%eax, 112(%rsp)                 # 4-byte Spill
	callq	read@PLT
	movl	%eax, 116(%rsp)                 # 4-byte Spill
	movq	spl.global.left@GOTPCREL(%rip), %rcx
	movq	%rcx, %rax
	addq	$16384, %rax                    # imm = 0x4000
	movq	%rax, 120(%rsp)                 # 8-byte Spill
	movq	spl.global.right@GOTPCREL(%rip), %rax
	xorl	%edx, %edx
	movl	%edx, 132(%rsp)                 # 4-byte Spill
	movq	%rcx, 136(%rsp)                 # 8-byte Spill
	movq	%rax, 144(%rsp)                 # 8-byte Spill
.LBB0_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movq	144(%rsp), %rax                 # 8-byte Reload
	movq	136(%rsp), %rcx                 # 8-byte Reload
	movl	132(%rsp), %edx                 # 4-byte Reload
	movq	120(%rsp), %rsi                 # 8-byte Reload
	movl	%edx, (%rcx)
	movl	%edx, (%rax)
	addl	$1, %edx
	addq	$4, %rcx
	addq	$4, %rax
	cmpq	%rsi, %rcx
	movl	%edx, 132(%rsp)                 # 4-byte Spill
	movq	%rcx, 136(%rsp)                 # 8-byte Spill
	movq	%rax, 144(%rsp)                 # 8-byte Spill
	jne	.LBB0_1
# %bb.2:                                # %while.end.1
	movl	112(%rsp), %ecx                 # 4-byte Reload
	movl	116(%rsp), %edx                 # 4-byte Reload
	xorl	%eax, %eax
	cmpl	%edx, %eax
	setl	%al
	movb	%al, 103(%rsp)                  # 1-byte Spill
	xorl	%eax, %eax
	cmpl	%ecx, %eax
	movl	%eax, %ecx
	movl	%ecx, 104(%rsp)                 # 4-byte Spill
	movl	%eax, 108(%rsp)                 # 4-byte Spill
	jge	.LBB0_6
.LBB0_3:                                # %while.body.2
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_8 Depth 2
                                        #     Child Loop BB0_10 Depth 2
	movb	103(%rsp), %cl                  # 1-byte Reload
	movl	104(%rsp), %edx                 # 4-byte Reload
	movl	108(%rsp), %eax                 # 4-byte Reload
	movl	%eax, 88(%rsp)                  # 4-byte Spill
	movl	%edx, 92(%rsp)                  # 4-byte Spill
	testb	$1, %cl
	movl	%eax, 96(%rsp)                  # 4-byte Spill
	jne	.LBB0_4
	jmp	.LBB0_5
.LBB0_4:                                # %while.body.4
                                        #   in Loop: Header=BB0_3 Depth=1
	movl	88(%rsp), %ecx                  # 4-byte Reload
	movl	116(%rsp), %edx                 # 4-byte Reload
	xorl	%eax, %eax
	cmpl	$8, %edx
	movl	%ecx, 80(%rsp)                  # 4-byte Spill
	movl	%eax, 84(%rsp)                  # 4-byte Spill
	jge	.LBB0_7
	jmp	.LBB0_10
.LBB0_5:                                # %while.end.5
                                        #   in Loop: Header=BB0_3 Depth=1
	movl	112(%rsp), %edx                 # 4-byte Reload
	movl	92(%rsp), %ecx                  # 4-byte Reload
	movl	96(%rsp), %eax                  # 4-byte Reload
	addl	$1, %ecx
	cmpl	%edx, %ecx
	movl	%ecx, 104(%rsp)                 # 4-byte Spill
	movl	%eax, 108(%rsp)                 # 4-byte Spill
	jl	.LBB0_3
.LBB0_6:                                # %while.end.3
	movl	108(%rsp), %edi                 # 4-byte Reload
	callq	write@PLT
	xorl	%eax, %eax
	addq	$152, %rsp
	.cfi_def_cfa_offset 8
	retq
.LBB0_7:                                # %simd.init.47
                                        #   in Loop: Header=BB0_3 Depth=1
	.cfi_def_cfa_offset 160
	xorps	%xmm1, %xmm1
	movaps	%xmm1, %xmm0
	xorl	%eax, %eax
	movl	%eax, 44(%rsp)                  # 4-byte Spill
	movaps	%xmm1, 48(%rsp)                 # 16-byte Spill
	movaps	%xmm0, 64(%rsp)                 # 16-byte Spill
	jmp	.LBB0_8
.LBB0_8:                                # %partial.46
                                        #   Parent Loop BB0_3 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movaps	64(%rsp), %xmm0                 # 16-byte Reload
	movaps	48(%rsp), %xmm1                 # 16-byte Reload
	movl	44(%rsp), %eax                  # 4-byte Reload
	movl	116(%rsp), %ecx                 # 4-byte Reload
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
	movaps	%xmm0, (%rsp)                   # 16-byte Spill
	paddd	%xmm2, %xmm1
	movaps	%xmm1, 16(%rsp)                 # 16-byte Spill
	addl	$8, %eax
	movl	%eax, 40(%rsp)                  # 4-byte Spill
	subl	%eax, %ecx
	subl	$7, %ecx
	movl	%eax, 44(%rsp)                  # 4-byte Spill
	movaps	%xmm1, 48(%rsp)                 # 16-byte Spill
	movaps	%xmm0, 64(%rsp)                 # 16-byte Spill
	jg	.LBB0_8
	jmp	.LBB0_9
.LBB0_9:                                # %partial.48
                                        #   in Loop: Header=BB0_3 Depth=1
	movl	40(%rsp), %eax                  # 4-byte Reload
	movl	116(%rsp), %edx                 # 4-byte Reload
	movaps	(%rsp), %xmm0                   # 16-byte Reload
	movaps	16(%rsp), %xmm1                 # 16-byte Reload
	movl	88(%rsp), %ecx                  # 4-byte Reload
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
	movl	%edx, 96(%rsp)                  # 4-byte Spill
	movl	%ecx, 80(%rsp)                  # 4-byte Spill
	movl	%eax, 84(%rsp)                  # 4-byte Spill
	jge	.LBB0_5
.LBB0_10:                               # %partial.49
                                        #   Parent Loop BB0_3 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movl	84(%rsp), %eax                  # 4-byte Reload
	movl	80(%rsp), %ecx                  # 4-byte Reload
	movl	116(%rsp), %edx                 # 4-byte Reload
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
	movl	%edx, 96(%rsp)                  # 4-byte Spill
	movl	%ecx, 80(%rsp)                  # 4-byte Spill
	movl	%eax, 84(%rsp)                  # 4-byte Spill
	jl	.LBB0_10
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
