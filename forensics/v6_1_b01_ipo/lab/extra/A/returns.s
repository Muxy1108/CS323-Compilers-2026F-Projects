	.text
	.file	"returns.ll"
	.globl	spl.fn.choose                   # -- Begin function spl.fn.choose
	.p2align	4, 0x90
	.type	spl.fn.choose,@function
spl.fn.choose:                          # @spl.fn.choose
	.cfi_startproc
# %bb.0:                                # %entry
	movl	%edi, -8(%rsp)                  # 4-byte Spill
	movl	%esi, -4(%rsp)                  # 4-byte Spill
	cmpl	%esi, %edi
	jge	.LBB0_2
# %bb.1:                                # %if.then.0
	movl	-4(%rsp), %ecx                  # 4-byte Reload
	movl	-8(%rsp), %eax                  # 4-byte Reload
	shll	%eax
	addl	%ecx, %eax
	retq
.LBB0_2:                                # %if.end.1
	movl	-8(%rsp), %eax                  # 4-byte Reload
	movl	-4(%rsp), %ecx                  # 4-byte Reload
	shll	%ecx
	subl	%ecx, %eax
	retq
.Lfunc_end0:
	.size	spl.fn.choose, .Lfunc_end0-spl.fn.choose
	.cfi_endproc
                                        # -- End function
	.globl	main0                           # -- Begin function main0
	.p2align	4, 0x90
	.type	main0,@function
main0:                                  # @main0
	.cfi_startproc
# %bb.0:                                # %entry
	subq	$24, %rsp
	.cfi_def_cfa_offset 32
	callq	read@PLT
	movl	%eax, 16(%rsp)                  # 4-byte Spill
	callq	read@PLT
	movl	16(%rsp), %edi                  # 4-byte Reload
	movl	%eax, %esi
	movl	%esi, 12(%rsp)                  # 4-byte Spill
	callq	spl.fn.choose@PLT
	movl	%eax, %edi
	callq	write@PLT
	movl	12(%rsp), %edi                  # 4-byte Reload
	movl	16(%rsp), %esi                  # 4-byte Reload
	callq	spl.fn.choose@PLT
	movl	%eax, %edi
	callq	write@PLT
	movl	12(%rsp), %esi                  # 4-byte Reload
	movl	16(%rsp), %edi                  # 4-byte Reload
	callq	spl.fn.choose@PLT
	movl	12(%rsp), %edi                  # 4-byte Reload
	movl	16(%rsp), %esi                  # 4-byte Reload
	movl	%eax, 20(%rsp)                  # 4-byte Spill
	callq	spl.fn.choose@PLT
	movl	20(%rsp), %edi                  # 4-byte Reload
	movl	%eax, %esi
	callq	spl.fn.choose@PLT
	movl	%eax, %edi
	callq	write@PLT
	xorl	%eax, %eax
	addq	$24, %rsp
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end1:
	.size	main0, .Lfunc_end1-main0
	.cfi_endproc
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
	.addrsig_sym spl.fn.choose
