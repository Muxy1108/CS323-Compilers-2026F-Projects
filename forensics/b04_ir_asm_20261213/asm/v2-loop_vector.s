	.text
	.file	"v2-loop_vector.spl.ll"
	.globl	main0                           # -- Begin function main0
	.p2align	4, 0x90
	.type	main0,@function
main0:                                  # @main0
	.cfi_startproc
# %bb.0:                                # %entry
	subq	$168, %rsp
	.cfi_def_cfa_offset 176
	callq	read@PLT
	movl	%eax, 136(%rsp)                 # 4-byte Spill
	callq	read@PLT
	movl	%eax, 140(%rsp)                 # 4-byte Spill
	movq	spl.global.data@GOTPCREL(%rip), %rax
	movq	%rax, %rcx
	addq	$16384, %rcx                    # imm = 0x4000
	movq	%rcx, 144(%rsp)                 # 8-byte Spill
	xorl	%ecx, %ecx
	movl	%ecx, 156(%rsp)                 # 4-byte Spill
	movq	%rax, 160(%rsp)                 # 8-byte Spill
.LBB0_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movq	160(%rsp), %rax                 # 8-byte Reload
	movl	156(%rsp), %ecx                 # 4-byte Reload
	movq	144(%rsp), %rdx                 # 8-byte Reload
	movl	%ecx, (%rax)
	addl	$1, %ecx
	addq	$4, %rax
	cmpq	%rdx, %rax
	movl	%ecx, 156(%rsp)                 # 4-byte Spill
	movq	%rax, 160(%rsp)                 # 8-byte Spill
	jne	.LBB0_1
# %bb.2:                                # %while.end.1
	movl	136(%rsp), %ecx                 # 4-byte Reload
	movl	140(%rsp), %edx                 # 4-byte Reload
	xorl	%eax, %eax
	cmpl	%edx, %eax
	setl	%al
	movb	%al, 127(%rsp)                  # 1-byte Spill
	xorl	%eax, %eax
	cmpl	%ecx, %eax
	movl	%eax, %ecx
	movl	%ecx, 128(%rsp)                 # 4-byte Spill
	movl	%eax, 132(%rsp)                 # 4-byte Spill
	jge	.LBB0_6
.LBB0_3:                                # %while.body.2
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_4 Depth 2
                                        #     Child Loop BB0_9 Depth 2
	movb	127(%rsp), %dl                  # 1-byte Reload
	movl	128(%rsp), %ecx                 # 4-byte Reload
	movl	132(%rsp), %eax                 # 4-byte Reload
	movl	%eax, 72(%rsp)                  # 4-byte Spill
	movl	%ecx, 76(%rsp)                  # 4-byte Spill
	xorps	%xmm1, %xmm1
	movaps	%xmm1, %xmm0
	xorl	%ecx, %ecx
	testb	$1, %dl
	movaps	%xmm1, 80(%rsp)                 # 16-byte Spill
	movaps	%xmm0, 96(%rsp)                 # 16-byte Spill
	movl	%ecx, 116(%rsp)                 # 4-byte Spill
	movl	%eax, 120(%rsp)                 # 4-byte Spill
	je	.LBB0_5
	jmp	.LBB0_4
.LBB0_4:                                # %while.body.4
                                        #   Parent Loop BB0_3 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movl	140(%rsp), %eax                 # 4-byte Reload
	movaps	80(%rsp), %xmm0                 # 16-byte Reload
	movaps	96(%rsp), %xmm1                 # 16-byte Reload
	movl	116(%rsp), %ecx                 # 4-byte Reload
	movl	%ecx, 28(%rsp)                  # 4-byte Spill
	movaps	%xmm1, 32(%rsp)                 # 16-byte Spill
	movaps	%xmm0, 48(%rsp)                 # 16-byte Spill
	subl	%ecx, %eax
	cmpl	$8, %eax
	setge	%al
	movq	spl.global.data@GOTPCREL(%rip), %rcx
	andq	$15, %rcx
	cmpq	$0, %rcx
	sete	%cl
	andb	%cl, %al
	testb	$1, %al
	jne	.LBB0_7
	jmp	.LBB0_8
.LBB0_5:                                # %while.end.5
                                        #   in Loop: Header=BB0_3 Depth=1
	movl	136(%rsp), %edx                 # 4-byte Reload
	movl	76(%rsp), %ecx                  # 4-byte Reload
	movl	120(%rsp), %eax                 # 4-byte Reload
	addl	$1, %ecx
	cmpl	%edx, %ecx
	movl	%ecx, 128(%rsp)                 # 4-byte Spill
	movl	%eax, 132(%rsp)                 # 4-byte Spill
	jl	.LBB0_3
.LBB0_6:                                # %while.end.3
	movl	132(%rsp), %edi                 # 4-byte Reload
	callq	write@PLT
	xorl	%eax, %eax
	addq	$168, %rsp
	.cfi_def_cfa_offset 8
	retq
.LBB0_7:                                # %partial.41
                                        #   in Loop: Header=BB0_4 Depth=2
	.cfi_def_cfa_offset 176
	movl	28(%rsp), %eax                  # 4-byte Reload
	movaps	48(%rsp), %xmm1                 # 16-byte Reload
	movaps	32(%rsp), %xmm0                 # 16-byte Reload
	movslq	%eax, %rdx
	movq	spl.global.data@GOTPCREL(%rip), %rcx
	movaps	(%rcx,%rdx,4), %xmm5
	movaps	16(%rcx,%rdx,4), %xmm4
	movaps	%xmm4, %xmm3
	movaps	%xmm5, %xmm2
	paddd	%xmm2, %xmm2
	paddd	%xmm5, %xmm2
	paddd	%xmm3, %xmm3
	paddd	%xmm4, %xmm3
	paddd	%xmm3, %xmm0
	paddd	%xmm2, %xmm1
	addl	$8, %eax
	movaps	%xmm1, 80(%rsp)                 # 16-byte Spill
	movaps	%xmm0, 96(%rsp)                 # 16-byte Spill
	movl	%eax, 116(%rsp)                 # 4-byte Spill
	jmp	.LBB0_4
.LBB0_8:                                # %partial.42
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
.LBB0_9:                                # %partial.43
                                        #   Parent Loop BB0_3 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movl	140(%rsp), %edx                 # 4-byte Reload
	movl	20(%rsp), %eax                  # 4-byte Reload
	movl	24(%rsp), %ecx                  # 4-byte Reload
	movl	%ecx, 12(%rsp)                  # 4-byte Spill
	movl	%eax, 16(%rsp)                  # 4-byte Spill
	cmpl	%edx, %ecx
	movl	%eax, 120(%rsp)                 # 4-byte Spill
	jge	.LBB0_5
# %bb.10:                               # %partial.44
                                        #   in Loop: Header=BB0_9 Depth=2
	movl	12(%rsp), %eax                  # 4-byte Reload
	movl	16(%rsp), %ecx                  # 4-byte Reload
	movq	spl.global.data@GOTPCREL(%rip), %rdx
	movslq	%eax, %rsi
	imull	$3, (%rdx,%rsi,4), %edx
	addl	%edx, %ecx
	addl	$1, %eax
	movl	%ecx, 20(%rsp)                  # 4-byte Spill
	movl	%eax, 24(%rsp)                  # 4-byte Spill
	jmp	.LBB0_9
.Lfunc_end0:
	.size	main0, .Lfunc_end0-main0
	.cfi_endproc
                                        # -- End function
	.type	spl.global.data,@object         # @spl.global.data
	.bss
	.globl	spl.global.data
	.p2align	4, 0x0
spl.global.data:
	.zero	16384
	.size	spl.global.data, 16384

	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
	.addrsig_sym spl.global.data
