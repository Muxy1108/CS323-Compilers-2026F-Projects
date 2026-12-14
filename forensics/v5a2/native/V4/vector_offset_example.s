	.text
	.file	"vector_offset_example.spl.ll"
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0                          # -- Begin function main0
.LCPI0_0:
	.long	1                               # 0x1
	.long	1                               # 0x1
	.long	1                               # 0x1
	.long	1                               # 0x1
	.text
	.globl	main0
	.p2align	4, 0x90
	.type	main0,@function
main0:                                  # @main0
	.cfi_startproc
# %bb.0:                                # %entry
	subq	$136, %rsp
	.cfi_def_cfa_offset 144
	callq	read@PLT
	movl	%eax, 120(%rsp)                 # 4-byte Spill
	callq	read@PLT
	movl	%eax, %ecx
	movl	120(%rsp), %eax                 # 4-byte Reload
	movl	%ecx, 124(%rsp)                 # 4-byte Spill
	cmpl	%ecx, %eax
	setl	%cl
	movb	%cl, 131(%rsp)                  # 1-byte Spill
	testb	$1, %cl
	movl	%eax, 132(%rsp)                 # 4-byte Spill
	jne	.LBB0_1
	jmp	.LBB0_2
.LBB0_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movl	132(%rsp), %eax                 # 4-byte Reload
	movl	124(%rsp), %ecx                 # 4-byte Reload
	movq	spl.global.data@GOTPCREL(%rip), %rdx
	movslq	%eax, %rsi
	movl	%eax, (%rdx,%rsi,4)
	addl	$1, %eax
	cmpl	%ecx, %eax
	movl	%eax, 132(%rsp)                 # 4-byte Spill
	jl	.LBB0_1
.LBB0_2:                                # %while.end.1
	movb	131(%rsp), %cl                  # 1-byte Reload
	xorl	%eax, %eax
	testb	$1, %cl
	movl	%eax, 116(%rsp)                 # 4-byte Spill
	jne	.LBB0_3
	jmp	.LBB0_4
.LBB0_3:                                # %while.body.2
	movl	120(%rsp), %eax                 # 4-byte Reload
	movl	124(%rsp), %edx                 # 4-byte Reload
	subl	%eax, %edx
	xorl	%ecx, %ecx
	cmpl	$8, %edx
	movl	%ecx, 108(%rsp)                 # 4-byte Spill
	movl	%eax, 112(%rsp)                 # 4-byte Spill
	jge	.LBB0_7
	jmp	.LBB0_10
.LBB0_4:                                # %while.end.3
	movb	131(%rsp), %al                  # 1-byte Reload
	movl	116(%rsp), %ecx                 # 4-byte Reload
	movl	%ecx, 104(%rsp)                 # 4-byte Spill
	testb	$1, %al
	jne	.LBB0_5
	jmp	.LBB0_6
.LBB0_5:                                # %while.body.4
	movl	120(%rsp), %eax                 # 4-byte Reload
	movl	124(%rsp), %ecx                 # 4-byte Reload
	subl	%eax, %ecx
	cmpl	$16, %ecx
	movl	%eax, %ecx
	movl	%ecx, 96(%rsp)                  # 4-byte Spill
	movl	%eax, 100(%rsp)                 # 4-byte Spill
	jge	.LBB0_11
	jmp	.LBB0_13
.LBB0_6:                                # %while.end.5
	movl	104(%rsp), %edi                 # 4-byte Reload
	callq	write@PLT
	movq	spl.global.result@GOTPCREL(%rip), %rax
	movl	4(%rax), %edi
	callq	write@PLT
	movq	spl.global.result@GOTPCREL(%rip), %rax
	movl	64(%rax), %edi
	callq	write@PLT
	xorl	%eax, %eax
	addq	$136, %rsp
	.cfi_def_cfa_offset 8
	retq
.LBB0_7:                                # %simd.init.58
	.cfi_def_cfa_offset 144
	movl	120(%rsp), %eax                 # 4-byte Reload
	xorps	%xmm1, %xmm1
	movaps	%xmm1, %xmm0
	movl	%eax, 60(%rsp)                  # 4-byte Spill
	movaps	%xmm1, 64(%rsp)                 # 16-byte Spill
	movaps	%xmm0, 80(%rsp)                 # 16-byte Spill
	jmp	.LBB0_8
.LBB0_8:                                # %partial.57
                                        # =>This Inner Loop Header: Depth=1
	movaps	80(%rsp), %xmm0                 # 16-byte Reload
	movaps	64(%rsp), %xmm1                 # 16-byte Reload
	movl	60(%rsp), %eax                  # 4-byte Reload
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
	jg	.LBB0_8
	jmp	.LBB0_9
.LBB0_9:                                # %partial.59
	movl	56(%rsp), %eax                  # 4-byte Reload
	movl	124(%rsp), %edx                 # 4-byte Reload
	movaps	16(%rsp), %xmm0                 # 16-byte Reload
	movaps	32(%rsp), %xmm1                 # 16-byte Reload
	movd	%xmm1, %ecx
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
	movl	%edx, 116(%rsp)                 # 4-byte Spill
	movl	%ecx, 108(%rsp)                 # 4-byte Spill
	movl	%eax, 112(%rsp)                 # 4-byte Spill
	jge	.LBB0_4
.LBB0_10:                               # %partial.60
                                        # =>This Inner Loop Header: Depth=1
	movl	112(%rsp), %eax                 # 4-byte Reload
	movl	108(%rsp), %ecx                 # 4-byte Reload
	movl	124(%rsp), %edx                 # 4-byte Reload
	movq	spl.global.data@GOTPCREL(%rip), %rsi
	movslq	%eax, %rdi
	imull	$3, (%rsi,%rdi,4), %esi
	addl	%esi, %ecx
	addl	$1, %eax
	cmpl	%edx, %eax
	movl	%ecx, %edx
	movl	%edx, 116(%rsp)                 # 4-byte Spill
	movl	%ecx, 108(%rsp)                 # 4-byte Spill
	movl	%eax, 112(%rsp)                 # 4-byte Spill
	jl	.LBB0_10
	jmp	.LBB0_4
.LBB0_11:                               # %partial.97
                                        # =>This Inner Loop Header: Depth=1
	movl	96(%rsp), %eax                  # 4-byte Reload
	movl	124(%rsp), %ecx                 # 4-byte Reload
	movslq	%eax, %rsi
	movq	spl.global.result@GOTPCREL(%rip), %rdx
	movq	spl.global.data@GOTPCREL(%rip), %rdi
	movups	(%rdi,%rsi,4), %xmm0
	movups	16(%rdi,%rsi,4), %xmm1
	paddd	%xmm1, %xmm1
	paddd	%xmm0, %xmm0
	movaps	.LCPI0_0(%rip), %xmm2           # xmm2 = [1,1,1,1]
	por	%xmm2, %xmm0
	por	%xmm2, %xmm1
	movups	%xmm1, 16(%rdx,%rsi,4)
	movups	%xmm0, (%rdx,%rsi,4)
	addl	$8, %eax
	movl	%eax, 12(%rsp)                  # 4-byte Spill
	subl	%eax, %ecx
	cmpl	$8, %ecx
	movl	%eax, 96(%rsp)                  # 4-byte Spill
	jge	.LBB0_11
# %bb.12:                               # %simd.tail.98
	movl	12(%rsp), %eax                  # 4-byte Reload
	movl	124(%rsp), %ecx                 # 4-byte Reload
	cmpl	%ecx, %eax
	movl	%eax, 100(%rsp)                 # 4-byte Spill
	jge	.LBB0_6
.LBB0_13:                               # %simd.tail.99
                                        # =>This Inner Loop Header: Depth=1
	movl	100(%rsp), %eax                 # 4-byte Reload
	movl	124(%rsp), %ecx                 # 4-byte Reload
	movq	spl.global.data@GOTPCREL(%rip), %rdx
	movslq	%eax, %rsi
	movl	(%rdx,%rsi,4), %edi
	movslq	%eax, %rdx
	shll	%edi
	addl	$1, %edi
	movq	spl.global.result@GOTPCREL(%rip), %rdx
	movslq	%eax, %rsi
	movl	%edi, (%rdx,%rsi,4)
	addl	$1, %eax
	cmpl	%ecx, %eax
	movl	%eax, 100(%rsp)                 # 4-byte Spill
	jl	.LBB0_13
	jmp	.LBB0_6
.Lfunc_end0:
	.size	main0, .Lfunc_end0-main0
	.cfi_endproc
                                        # -- End function
	.type	spl.global.data,@object         # @spl.global.data
	.bss
	.globl	spl.global.data
	.p2align	4, 0x0
spl.global.data:
	.zero	256
	.size	spl.global.data, 256

	.type	spl.global.result,@object       # @spl.global.result
	.globl	spl.global.result
	.p2align	4, 0x0
spl.global.result:
	.zero	256
	.size	spl.global.result, 256

	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
	.addrsig_sym spl.global.data
	.addrsig_sym spl.global.result
