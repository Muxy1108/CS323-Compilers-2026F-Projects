	.text
	.file	"termination_compare_value.spl.ll"
	.globl	main0                           # -- Begin function main0
	.p2align	4, 0x90
	.type	main0,@function
main0:                                  # @main0
	.cfi_startproc
# %bb.0:                                # %entry
	subq	$24, %rsp
	.cfi_def_cfa_offset 32
	callq	read@PLT
	movl	%eax, 8(%rsp)                   # 4-byte Spill
	callq	read@PLT
	movl	8(%rsp), %ecx                   # 4-byte Reload
	movl	%eax, 12(%rsp)                  # 4-byte Spill
	xorl	%eax, %eax
	cmpl	%ecx, %eax
	movl	%eax, %ecx
	movl	%ecx, 16(%rsp)                  # 4-byte Spill
	movl	%eax, 20(%rsp)                  # 4-byte Spill
	je	.LBB0_2
.LBB0_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movl	20(%rsp), %edx                  # 4-byte Reload
	movl	16(%rsp), %eax                  # 4-byte Reload
	movl	12(%rsp), %ecx                  # 4-byte Reload
	movq	spl.global.data@GOTPCREL(%rip), %rsi
	movslq	%eax, %rdi
	addl	(%rsi,%rdi,4), %edx
	movl	%edx, 4(%rsp)                   # 4-byte Spill
	addl	$1, %eax
	movl	%eax, (%rsp)                    # 4-byte Spill
	cmpl	%ecx, %eax
	setl	%al
	andb	$1, %al
	movzbl	%al, %edi
	callq	write@PLT
	movl	8(%rsp), %edx                   # 4-byte Reload
	movl	(%rsp), %ecx                    # 4-byte Reload
                                        # kill: def $esi killed $eax
	movl	4(%rsp), %eax                   # 4-byte Reload
	cmpl	%edx, %ecx
	movl	%ecx, 16(%rsp)                  # 4-byte Spill
	movl	%eax, 20(%rsp)                  # 4-byte Spill
	jne	.LBB0_1
.LBB0_2:                                # %while.end.1
	movl	20(%rsp), %edi                  # 4-byte Reload
	callq	write@PLT
	xorl	%eax, %eax
	addq	$24, %rsp
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end0:
	.size	main0, .Lfunc_end0-main0
	.cfi_endproc
                                        # -- End function
	.type	spl.global.data,@object         # @spl.global.data
	.bss
	.globl	spl.global.data
	.p2align	4, 0x0
spl.global.data:
	.zero	32
	.size	spl.global.data, 32

	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
	.addrsig_sym spl.global.data
