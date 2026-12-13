	.text
	.file	"v3-loop_vector.spl.ll"
	.globl	main0                           # -- Begin function main0
	.p2align	4, 0x90
	.type	main0,@function
main0:                                  # @main0
	.cfi_startproc
# %bb.0:                                # %entry
	subq	$152, %rsp
	.cfi_def_cfa_offset 160
	callq	read@PLT
	movl	%eax, 120(%rsp)                 # 4-byte Spill
	callq	read@PLT
	movl	%eax, 124(%rsp)                 # 4-byte Spill
	movq	spl.global.data@GOTPCREL(%rip), %rax
	movq	%rax, %rcx
	addq	$16384, %rcx                    # imm = 0x4000
	movq	%rcx, 128(%rsp)                 # 8-byte Spill
	xorl	%ecx, %ecx
	movl	%ecx, 140(%rsp)                 # 4-byte Spill
	movq	%rax, 144(%rsp)                 # 8-byte Spill
.LBB0_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movq	144(%rsp), %rax                 # 8-byte Reload
	movl	140(%rsp), %ecx                 # 4-byte Reload
	movq	128(%rsp), %rdx                 # 8-byte Reload
	movl	%ecx, (%rax)
	addl	$1, %ecx
	addq	$4, %rax
	cmpq	%rdx, %rax
	movl	%ecx, 140(%rsp)                 # 4-byte Spill
	movq	%rax, 144(%rsp)                 # 8-byte Spill
	jne	.LBB0_1
# %bb.2:                                # %while.end.1
	movl	120(%rsp), %ecx                 # 4-byte Reload
	movl	124(%rsp), %edx                 # 4-byte Reload
	xorl	%eax, %eax
	cmpl	%edx, %eax
	setl	%al
	movb	%al, 111(%rsp)                  # 1-byte Spill
	xorl	%eax, %eax
	cmpl	%ecx, %eax
	movl	%eax, %ecx
	movl	%ecx, 112(%rsp)                 # 4-byte Spill
	movl	%eax, 116(%rsp)                 # 4-byte Spill
	jge	.LBB0_6
.LBB0_3:                                # %while.body.2
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_8 Depth 2
                                        #     Child Loop BB0_10 Depth 2
	movb	111(%rsp), %cl                  # 1-byte Reload
	movl	112(%rsp), %edx                 # 4-byte Reload
	movl	116(%rsp), %eax                 # 4-byte Reload
	movl	%eax, 96(%rsp)                  # 4-byte Spill
	movl	%edx, 100(%rsp)                 # 4-byte Spill
	testb	$1, %cl
	movl	%eax, 104(%rsp)                 # 4-byte Spill
	jne	.LBB0_4
	jmp	.LBB0_5
.LBB0_4:                                # %while.body.4
                                        #   in Loop: Header=BB0_3 Depth=1
	movl	96(%rsp), %ecx                  # 4-byte Reload
	movl	124(%rsp), %edx                 # 4-byte Reload
	xorl	%eax, %eax
	cmpl	$8, %edx
	movl	%ecx, 88(%rsp)                  # 4-byte Spill
	movl	%eax, 92(%rsp)                  # 4-byte Spill
	jge	.LBB0_7
	jmp	.LBB0_10
.LBB0_5:                                # %while.end.5
                                        #   in Loop: Header=BB0_3 Depth=1
	movl	120(%rsp), %edx                 # 4-byte Reload
	movl	100(%rsp), %ecx                 # 4-byte Reload
	movl	104(%rsp), %eax                 # 4-byte Reload
	addl	$1, %ecx
	cmpl	%edx, %ecx
	movl	%ecx, 112(%rsp)                 # 4-byte Spill
	movl	%eax, 116(%rsp)                 # 4-byte Spill
	jl	.LBB0_3
.LBB0_6:                                # %while.end.3
	movl	116(%rsp), %edi                 # 4-byte Reload
	callq	write@PLT
	xorl	%eax, %eax
	addq	$152, %rsp
	.cfi_def_cfa_offset 8
	retq
.LBB0_7:                                # %simd.init.42
                                        #   in Loop: Header=BB0_3 Depth=1
	.cfi_def_cfa_offset 160
	xorps	%xmm1, %xmm1
	movaps	%xmm1, %xmm0
	xorl	%eax, %eax
	movl	%eax, 44(%rsp)                  # 4-byte Spill
	movaps	%xmm1, 48(%rsp)                 # 16-byte Spill
	movaps	%xmm0, 64(%rsp)                 # 16-byte Spill
	jmp	.LBB0_8
.LBB0_8:                                # %partial.41
                                        #   Parent Loop BB0_3 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movaps	64(%rsp), %xmm0                 # 16-byte Reload
	movaps	48(%rsp), %xmm1                 # 16-byte Reload
	movl	44(%rsp), %eax                  # 4-byte Reload
	movl	124(%rsp), %ecx                 # 4-byte Reload
	movslq	%eax, %rsi
	movq	spl.global.data@GOTPCREL(%rip), %rdx
	movups	(%rdx,%rsi,4), %xmm5
	movups	16(%rdx,%rsi,4), %xmm4
	movaps	%xmm4, %xmm3
	movaps	%xmm5, %xmm2
	paddd	%xmm2, %xmm2
	paddd	%xmm5, %xmm2
	paddd	%xmm3, %xmm3
	paddd	%xmm4, %xmm3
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
.LBB0_9:                                # %partial.43
                                        #   in Loop: Header=BB0_3 Depth=1
	movl	40(%rsp), %eax                  # 4-byte Reload
	movl	124(%rsp), %edx                 # 4-byte Reload
	movaps	(%rsp), %xmm0                   # 16-byte Reload
	movaps	16(%rsp), %xmm1                 # 16-byte Reload
	movl	96(%rsp), %ecx                  # 4-byte Reload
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
	movl	%edx, 104(%rsp)                 # 4-byte Spill
	movl	%ecx, 88(%rsp)                  # 4-byte Spill
	movl	%eax, 92(%rsp)                  # 4-byte Spill
	jge	.LBB0_5
.LBB0_10:                               # %partial.44
                                        #   Parent Loop BB0_3 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movl	92(%rsp), %eax                  # 4-byte Reload
	movl	88(%rsp), %ecx                  # 4-byte Reload
	movl	124(%rsp), %edx                 # 4-byte Reload
	movq	spl.global.data@GOTPCREL(%rip), %rsi
	movslq	%eax, %rdi
	imull	$3, (%rsi,%rdi,4), %esi
	addl	%esi, %ecx
	addl	$1, %eax
	cmpl	%edx, %eax
	movl	%ecx, %edx
	movl	%edx, 104(%rsp)                 # 4-byte Spill
	movl	%ecx, 88(%rsp)                  # 4-byte Spill
	movl	%eax, 92(%rsp)                  # 4-byte Spill
	jl	.LBB0_10
	jmp	.LBB0_5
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
