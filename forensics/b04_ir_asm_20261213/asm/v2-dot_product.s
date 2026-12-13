	.text
	.file	"v2-dot_product.spl.ll"
	.globl	main0                           # -- Begin function main0
	.p2align	4, 0x90
	.type	main0,@function
main0:                                  # @main0
	.cfi_startproc
# %bb.0:                                # %entry
	subq	$184, %rsp
	.cfi_def_cfa_offset 192
	callq	read@PLT
	movl	%eax, 144(%rsp)                 # 4-byte Spill
	callq	read@PLT
	movl	%eax, 148(%rsp)                 # 4-byte Spill
	movq	spl.global.left@GOTPCREL(%rip), %rcx
	movq	%rcx, %rax
	addq	$16384, %rax                    # imm = 0x4000
	movq	%rax, 152(%rsp)                 # 8-byte Spill
	movq	spl.global.right@GOTPCREL(%rip), %rax
	xorl	%edx, %edx
	movl	%edx, 164(%rsp)                 # 4-byte Spill
	movq	%rcx, 168(%rsp)                 # 8-byte Spill
	movq	%rax, 176(%rsp)                 # 8-byte Spill
.LBB0_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movq	176(%rsp), %rax                 # 8-byte Reload
	movq	168(%rsp), %rcx                 # 8-byte Reload
	movl	164(%rsp), %edx                 # 4-byte Reload
	movq	152(%rsp), %rsi                 # 8-byte Reload
	movl	%edx, (%rcx)
	movl	%edx, (%rax)
	addl	$1, %edx
	addq	$4, %rcx
	addq	$4, %rax
	cmpq	%rsi, %rcx
	movl	%edx, 164(%rsp)                 # 4-byte Spill
	movq	%rcx, 168(%rsp)                 # 8-byte Spill
	movq	%rax, 176(%rsp)                 # 8-byte Spill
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
                                        #     Child Loop BB0_4 Depth 2
                                        #     Child Loop BB0_9 Depth 2
	movb	135(%rsp), %dl                  # 1-byte Reload
	movl	136(%rsp), %ecx                 # 4-byte Reload
	movl	140(%rsp), %eax                 # 4-byte Reload
	movl	%eax, 72(%rsp)                  # 4-byte Spill
	movl	%ecx, 76(%rsp)                  # 4-byte Spill
	xorps	%xmm1, %xmm1
	movaps	%xmm1, %xmm0
	xorl	%ecx, %ecx
	testb	$1, %dl
	movaps	%xmm1, 80(%rsp)                 # 16-byte Spill
	movaps	%xmm0, 96(%rsp)                 # 16-byte Spill
	movl	%ecx, 124(%rsp)                 # 4-byte Spill
	movl	%eax, 128(%rsp)                 # 4-byte Spill
	je	.LBB0_5
	jmp	.LBB0_4
.LBB0_4:                                # %while.body.4
                                        #   Parent Loop BB0_3 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movl	148(%rsp), %eax                 # 4-byte Reload
	movaps	80(%rsp), %xmm0                 # 16-byte Reload
	movaps	96(%rsp), %xmm1                 # 16-byte Reload
	movl	124(%rsp), %ecx                 # 4-byte Reload
	movl	%ecx, 28(%rsp)                  # 4-byte Spill
	movaps	%xmm1, 32(%rsp)                 # 16-byte Spill
	movaps	%xmm0, 48(%rsp)                 # 16-byte Spill
	subl	%ecx, %eax
	cmpl	$8, %eax
	setge	%al
	movq	spl.global.left@GOTPCREL(%rip), %rcx
	andq	$15, %rcx
	cmpq	$0, %rcx
	sete	%cl
	movq	spl.global.right@GOTPCREL(%rip), %rdx
	andq	$15, %rdx
	cmpq	$0, %rdx
	sete	%dl
	andb	%dl, %cl
	andb	%cl, %al
	testb	$1, %al
	jne	.LBB0_7
	jmp	.LBB0_8
.LBB0_5:                                # %while.end.5
                                        #   in Loop: Header=BB0_3 Depth=1
	movl	144(%rsp), %edx                 # 4-byte Reload
	movl	76(%rsp), %ecx                  # 4-byte Reload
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
	addq	$184, %rsp
	.cfi_def_cfa_offset 8
	retq
.LBB0_7:                                # %partial.46
                                        #   in Loop: Header=BB0_4 Depth=2
	.cfi_def_cfa_offset 192
	movl	28(%rsp), %eax                  # 4-byte Reload
	movaps	48(%rsp), %xmm1                 # 16-byte Reload
	movaps	32(%rsp), %xmm0                 # 16-byte Reload
	movslq	%eax, %rdx
	movq	spl.global.left@GOTPCREL(%rip), %rsi
	movq	spl.global.right@GOTPCREL(%rip), %rcx
	movaps	(%rsi,%rdx,4), %xmm3
	movaps	16(%rsi,%rdx,4), %xmm4
	movaps	(%rcx,%rdx,4), %xmm6
	movaps	16(%rcx,%rdx,4), %xmm5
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
	paddd	%xmm2, %xmm1
	addl	$8, %eax
	movaps	%xmm1, 80(%rsp)                 # 16-byte Spill
	movaps	%xmm0, 96(%rsp)                 # 16-byte Spill
	movl	%eax, 124(%rsp)                 # 4-byte Spill
	jmp	.LBB0_4
.LBB0_8:                                # %partial.47
                                        #   in Loop: Header=BB0_3 Depth=1
	movl	28(%rsp), %eax                  # 4-byte Reload
	movaps	32(%rsp), %xmm0                 # 16-byte Reload
	movaps	48(%rsp), %xmm1                 # 16-byte Reload
	movl	72(%rsp), %ecx                  # 4-byte Reload
	movd	%xmm1, %edx
	addl	%edx, %ecx
	pshufd	$85, %xmm1, %xmm2               # xmm2 = xmm1[1,1,1,1]
	movd	%xmm2, %edx
	addl	%edx, %ecx
	pshufd	$238, %xmm1, %xmm2              # xmm2 = xmm1[2,3,2,3]
	movd	%xmm2, %edx
	addl	%edx, %ecx
	pshufd	$255, %xmm1, %xmm1              # xmm1 = xmm1[3,3,3,3]
	movd	%xmm1, %edx
	addl	%edx, %ecx
	movd	%xmm0, %edx
	addl	%edx, %ecx
	pshufd	$85, %xmm0, %xmm1               # xmm1 = xmm0[1,1,1,1]
	movd	%xmm1, %edx
	addl	%edx, %ecx
	pshufd	$238, %xmm0, %xmm1              # xmm1 = xmm0[2,3,2,3]
	movd	%xmm1, %edx
	addl	%edx, %ecx
	pshufd	$255, %xmm0, %xmm0              # xmm0 = xmm0[3,3,3,3]
	movd	%xmm0, %edx
	addl	%edx, %ecx
	movl	%ecx, 20(%rsp)                  # 4-byte Spill
	movl	%eax, 24(%rsp)                  # 4-byte Spill
.LBB0_9:                                # %partial.48
                                        #   Parent Loop BB0_3 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movl	148(%rsp), %edx                 # 4-byte Reload
	movl	20(%rsp), %eax                  # 4-byte Reload
	movl	24(%rsp), %ecx                  # 4-byte Reload
	movl	%ecx, 12(%rsp)                  # 4-byte Spill
	movl	%eax, 16(%rsp)                  # 4-byte Spill
	cmpl	%edx, %ecx
	movl	%eax, 128(%rsp)                 # 4-byte Spill
	jge	.LBB0_5
# %bb.10:                               # %partial.49
                                        #   in Loop: Header=BB0_9 Depth=2
	movl	12(%rsp), %eax                  # 4-byte Reload
	movl	16(%rsp), %ecx                  # 4-byte Reload
	movq	spl.global.left@GOTPCREL(%rip), %rdx
	movslq	%eax, %rsi
	movl	(%rdx,%rsi,4), %edx
	movq	spl.global.right@GOTPCREL(%rip), %rsi
	movslq	%eax, %rdi
	imull	(%rsi,%rdi,4), %edx
	addl	%edx, %ecx
	addl	$1, %eax
	movl	%ecx, 20(%rsp)                  # 4-byte Spill
	movl	%eax, 24(%rsp)                  # 4-byte Spill
	jmp	.LBB0_9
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
