	.text
	.file	"offset_wrap.spl.ll"
	.globl	main0                           # -- Begin function main0
	.p2align	4, 0x90
	.type	main0,@function
main0:                                  # @main0
	.cfi_startproc
# %bb.0:                                # %entry
	subq	$24, %rsp
	.cfi_def_cfa_offset 32
	callq	read@PLT
	movl	%eax, 4(%rsp)                   # 4-byte Spill
	callq	read@PLT
	movl	4(%rsp), %edx                   # 4-byte Reload
	movl	%eax, %ecx
	movl	%ecx, 8(%rsp)                   # 4-byte Spill
	xorl	%eax, %eax
	cmpl	%edx, %eax
	movl	%ecx, 12(%rsp)                  # 4-byte Spill
	movl	%eax, %ecx
	movl	%ecx, 16(%rsp)                  # 4-byte Spill
	movl	%eax, 20(%rsp)                  # 4-byte Spill
	jge	.LBB0_2
.LBB0_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movl	20(%rsp), %eax                  # 4-byte Reload
	movl	16(%rsp), %ecx                  # 4-byte Reload
	movl	12(%rsp), %edx                  # 4-byte Reload
	movl	4(%rsp), %esi                   # 4-byte Reload
	movl	8(%rsp), %edi                   # 4-byte Reload
	movl	%edx, %r9d
	subl	%edi, %r9d
	imull	$3, %ecx, %edi
	movq	spl.global.a@GOTPCREL(%rip), %r8
	movslq	%r9d, %r9
	movl	%edi, (%r8,%r9,4)
	addl	%edi, %eax
	addl	$1, %edx
	addl	$1, %ecx
	cmpl	%esi, %ecx
	movl	%edx, 12(%rsp)                  # 4-byte Spill
	movl	%ecx, 16(%rsp)                  # 4-byte Spill
	movl	%eax, 20(%rsp)                  # 4-byte Spill
	jl	.LBB0_1
.LBB0_2:                                # %while.end.1
	movl	12(%rsp), %eax                  # 4-byte Reload
	movl	20(%rsp), %edi                  # 4-byte Reload
	movl	%eax, (%rsp)                    # 4-byte Spill
	callq	write@PLT
	movl	(%rsp), %edi                    # 4-byte Reload
	callq	write@PLT
	xorl	%eax, %eax
	addq	$24, %rsp
	.cfi_def_cfa_offset 8
	retq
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
