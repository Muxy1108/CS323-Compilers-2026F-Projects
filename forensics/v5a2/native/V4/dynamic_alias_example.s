	.text
	.file	"dynamic_alias_example.spl.ll"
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
                                        # =>This Inner Loop Header: Depth=1
	movl	24(%rsp), %ecx                  # 4-byte Reload
	movl	28(%rsp), %eax                  # 4-byte Reload
	movl	32(%rsp), %edx                  # 4-byte Reload
	movl	%edx, 12(%rsp)                  # 4-byte Spill
	movl	%eax, 16(%rsp)                  # 4-byte Spill
	addl	$1, %eax
	movl	%eax, 20(%rsp)                  # 4-byte Spill
	cmpl	%ecx, %eax
	jl	.LBB0_3
	jmp	.LBB0_4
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
.LBB0_3:                                # %partial.46
                                        #   in Loop: Header=BB0_1 Depth=1
	.cfi_def_cfa_offset 48
	movl	20(%rsp), %ecx                  # 4-byte Reload
	movl	12(%rsp), %eax                  # 4-byte Reload
	movl	16(%rsp), %edx                  # 4-byte Reload
	movl	%edx, %edi
	shrl	$31, %edi
	movl	%edx, %esi
	addl	%edi, %esi
	andl	$-2, %esi
	movl	%edx, %edi
	subl	%esi, %edi
	addl	$10, %edx
	movq	spl.global.data@GOTPCREL(%rip), %rsi
	movslq	%edi, %rdi
	movl	%edx, (%rsi,%rdi,4)
	addl	%edx, %eax
	addl	%edx, %eax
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
	movl	%ecx, 28(%rsp)                  # 4-byte Spill
	movl	%eax, 32(%rsp)                  # 4-byte Spill
	jmp	.LBB0_1
.LBB0_4:                                # %partial.47
	movl	12(%rsp), %eax                  # 4-byte Reload
	movl	16(%rsp), %ecx                  # 4-byte Reload
	movl	24(%rsp), %edx                  # 4-byte Reload
	cmpl	%edx, %ecx
	movl	%eax, 36(%rsp)                  # 4-byte Spill
	jge	.LBB0_2
# %bb.5:                                # %partial.48
	movl	12(%rsp), %eax                  # 4-byte Reload
	movl	16(%rsp), %ecx                  # 4-byte Reload
	movl	%ecx, %esi
	shrl	$31, %esi
	movl	%ecx, %edx
	addl	%esi, %edx
	andl	$-2, %edx
	movl	%ecx, %esi
	subl	%edx, %esi
	addl	$10, %ecx
	movq	spl.global.data@GOTPCREL(%rip), %rdx
	movslq	%esi, %rsi
	movl	%ecx, (%rdx,%rsi,4)
	addl	%ecx, %eax
	addl	%ecx, %eax
	movl	%eax, 36(%rsp)                  # 4-byte Spill
	jmp	.LBB0_2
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
