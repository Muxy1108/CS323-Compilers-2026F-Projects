	.text
	.file	"final.ll"
	.globl	main0                           # -- Begin function main0
	.p2align	4, 0x90
	.type	main0,@function
main0:                                  # @main0
	.cfi_startproc
# %bb.0:                                # %entry
	subq	$40, %rsp
	.cfi_def_cfa_offset 48
	callq	read@PLT
	movl	%eax, %ecx
	movl	%ecx, 24(%rsp)                  # 4-byte Spill
	xorl	%eax, %eax
	cmpl	%ecx, %eax
	movl	%eax, %ecx
	movl	%ecx, 28(%rsp)                  # 4-byte Spill
	movl	%eax, %ecx
	movl	%ecx, 32(%rsp)                  # 4-byte Spill
	movl	%eax, 36(%rsp)                  # 4-byte Spill
	jge	.LBB0_2
.LBB0_1:                                # %while.body.0
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_3 Depth 2
	movl	24(%rsp), %edx                  # 4-byte Reload
	movl	28(%rsp), %ecx                  # 4-byte Reload
	movl	32(%rsp), %eax                  # 4-byte Reload
	movl	%ecx, %edi
	addl	$4, %edi
	cmpl	%edx, %edi
	movl	%edx, %esi
	cmovll	%edi, %esi
	movl	%esi, 12(%rsp)                  # 4-byte Spill
	cmpl	%edx, %ecx
	movl	%eax, %edx
	movl	%edx, 36(%rsp)                  # 4-byte Spill
	movl	%ecx, 16(%rsp)                  # 4-byte Spill
	movl	%eax, 20(%rsp)                  # 4-byte Spill
	jl	.LBB0_3
.LBB0_2:                                # %while.end.1
	movl	36(%rsp), %edi                  # 4-byte Reload
	callq	write@PLT
	movq	spl.global.data@GOTPCREL(%rip), %rax
	movl	(%rax), %edi
	callq	write@PLT
	movq	spl.global.data@GOTPCREL(%rip), %rax
	movl	4(%rax), %edi
	callq	write@PLT
	xorl	%eax, %eax
	addq	$40, %rsp
	.cfi_def_cfa_offset 8
	retq
.LBB0_3:                                # %block.inner.46
                                        #   Parent Loop BB0_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	.cfi_def_cfa_offset 48
	movl	12(%rsp), %ecx                  # 4-byte Reload
	movl	16(%rsp), %edx                  # 4-byte Reload
	movl	20(%rsp), %eax                  # 4-byte Reload
	movl	%eax, 4(%rsp)                   # 4-byte Spill
	movl	%edx, 8(%rsp)                   # 4-byte Spill
	cmpl	%ecx, %edx
	movl	%ecx, 28(%rsp)                  # 4-byte Spill
	movl	%eax, 32(%rsp)                  # 4-byte Spill
	jge	.LBB0_1
# %bb.4:                                # %block.body.47
                                        #   in Loop: Header=BB0_3 Depth=2
	movl	8(%rsp), %ecx                   # 4-byte Reload
	movl	4(%rsp), %eax                   # 4-byte Reload
	movl	%ecx, %esi
	shrl	$31, %esi
	movl	%ecx, %edx
	addl	%esi, %edx
	andl	$-2, %edx
	movl	%ecx, %edi
	subl	%edx, %edi
	movl	%ecx, %edx
	addl	$10, %edx
	movq	spl.global.data@GOTPCREL(%rip), %rsi
	movslq	%edi, %rdi
	movl	%edx, (%rsi,%rdi,4)
	addl	%edx, %eax
	addl	%edx, %eax
	addl	$1, %ecx
	movl	%ecx, 16(%rsp)                  # 4-byte Spill
	movl	%eax, 20(%rsp)                  # 4-byte Spill
	jmp	.LBB0_3
.Lfunc_end0:
	.size	main0, .Lfunc_end0-main0
	.cfi_endproc
                                        # -- End function
	.type	spl.global.data,@object         # @spl.global.data
	.bss
	.globl	spl.global.data
	.p2align	2, 0x0
spl.global.data:
	.zero	8
	.size	spl.global.data, 8

	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
	.addrsig_sym spl.global.data
