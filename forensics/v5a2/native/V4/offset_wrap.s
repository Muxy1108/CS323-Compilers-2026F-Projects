	.text
	.file	"offset_wrap.spl.ll"
	.globl	main0                           # -- Begin function main0
	.p2align	4, 0x90
	.type	main0,@function
main0:                                  # @main0
	.cfi_startproc
# %bb.0:                                # %entry
	subq	$56, %rsp
	.cfi_def_cfa_offset 64
	callq	read@PLT
	movl	%eax, 28(%rsp)                  # 4-byte Spill
	callq	read@PLT
	movl	28(%rsp), %edx                  # 4-byte Reload
	movl	%eax, %ecx
	movl	%ecx, 32(%rsp)                  # 4-byte Spill
	xorl	%eax, %eax
	cmpl	%edx, %eax
	movl	%ecx, %edx
	movl	%edx, 36(%rsp)                  # 4-byte Spill
	movl	%eax, %edx
	movl	%edx, 40(%rsp)                  # 4-byte Spill
	movl	%eax, %edx
	movl	%edx, 44(%rsp)                  # 4-byte Spill
	movl	%ecx, 48(%rsp)                  # 4-byte Spill
	movl	%eax, 52(%rsp)                  # 4-byte Spill
	jge	.LBB0_2
.LBB0_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movl	28(%rsp), %ecx                  # 4-byte Reload
	movl	36(%rsp), %edx                  # 4-byte Reload
	movl	40(%rsp), %eax                  # 4-byte Reload
	movl	44(%rsp), %esi                  # 4-byte Reload
	movl	%esi, 12(%rsp)                  # 4-byte Spill
	movl	%eax, 16(%rsp)                  # 4-byte Spill
	movl	%edx, 20(%rsp)                  # 4-byte Spill
	addl	$1, %eax
	movl	%eax, 24(%rsp)                  # 4-byte Spill
	cmpl	%ecx, %eax
	jl	.LBB0_3
	jmp	.LBB0_4
.LBB0_2:                                # %while.end.1
	movl	48(%rsp), %eax                  # 4-byte Reload
	movl	52(%rsp), %edi                  # 4-byte Reload
	movl	%eax, 8(%rsp)                   # 4-byte Spill
	callq	write@PLT
	movl	8(%rsp), %edi                   # 4-byte Reload
	callq	write@PLT
	xorl	%eax, %eax
	addq	$56, %rsp
	.cfi_def_cfa_offset 8
	retq
.LBB0_3:                                # %partial.35
                                        #   in Loop: Header=BB0_1 Depth=1
	.cfi_def_cfa_offset 64
	movl	24(%rsp), %ecx                  # 4-byte Reload
	movl	32(%rsp), %esi                  # 4-byte Reload
	movl	20(%rsp), %edx                  # 4-byte Reload
	movl	12(%rsp), %eax                  # 4-byte Reload
	movl	16(%rsp), %edi                  # 4-byte Reload
	movl	%edx, %r9d
	subl	%esi, %r9d
	imull	$3, %edi, %edi
	movq	spl.global.a@GOTPCREL(%rip), %r8
	movslq	%r9d, %r9
	movl	%edi, (%r8,%r9,4)
	addl	%edi, %eax
	addl	$1, %edx
	movl	%edx, %r8d
	subl	%esi, %r8d
	imull	$3, %ecx, %esi
	movq	spl.global.a@GOTPCREL(%rip), %rdi
	movslq	%r8d, %r8
	movl	%esi, (%rdi,%r8,4)
	addl	%esi, %eax
	addl	$1, %edx
	addl	$1, %ecx
	movl	%edx, 36(%rsp)                  # 4-byte Spill
	movl	%ecx, 40(%rsp)                  # 4-byte Spill
	movl	%eax, 44(%rsp)                  # 4-byte Spill
	jmp	.LBB0_1
.LBB0_4:                                # %partial.36
	movl	12(%rsp), %eax                  # 4-byte Reload
	movl	20(%rsp), %ecx                  # 4-byte Reload
	movl	16(%rsp), %edx                  # 4-byte Reload
	movl	28(%rsp), %esi                  # 4-byte Reload
	cmpl	%esi, %edx
	movl	%ecx, 48(%rsp)                  # 4-byte Spill
	movl	%eax, 52(%rsp)                  # 4-byte Spill
	jge	.LBB0_2
# %bb.5:                                # %partial.37
	movl	20(%rsp), %ecx                  # 4-byte Reload
	movl	12(%rsp), %eax                  # 4-byte Reload
	movl	16(%rsp), %edx                  # 4-byte Reload
	movl	32(%rsp), %esi                  # 4-byte Reload
	movl	%ecx, %edi
	subl	%esi, %edi
	imull	$3, %edx, %edx
	movq	spl.global.a@GOTPCREL(%rip), %rsi
	movslq	%edi, %rdi
	movl	%edx, (%rsi,%rdi,4)
	addl	%edx, %eax
	addl	$1, %ecx
	movl	%ecx, 48(%rsp)                  # 4-byte Spill
	movl	%eax, 52(%rsp)                  # 4-byte Spill
	jmp	.LBB0_2
.Lfunc_end0:
	.size	main0, .Lfunc_end0-main0
	.cfi_endproc
                                        # -- End function
	.type	spl.global.a,@object            # @spl.global.a
	.bss
	.globl	spl.global.a
	.p2align	4, 0x0
spl.global.a:
	.zero	512
	.size	spl.global.a, 512

	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
	.addrsig_sym spl.global.a
