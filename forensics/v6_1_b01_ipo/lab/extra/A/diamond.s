	.text
	.file	"diamond.ll"
	.globl	spl.fn.score                    # -- Begin function spl.fn.score
	.p2align	4, 0x90
	.type	spl.fn.score,@function
spl.fn.score:                           # @spl.fn.score
	.cfi_startproc
# %bb.0:                                # %entry
	movl	%edi, -4(%rsp)                  # 4-byte Spill
	cmpl	$5, %edi
	jle	.LBB0_2
# %bb.1:                                # %if.then.0
	movl	-4(%rsp), %eax                  # 4-byte Reload
	subl	$3, %eax
	retq
.LBB0_2:                                # %if.end.1
	movl	-4(%rsp), %eax                  # 4-byte Reload
	addl	$4, %eax
	retq
.Lfunc_end0:
	.size	spl.fn.score, .Lfunc_end0-spl.fn.score
	.cfi_endproc
                                        # -- End function
	.globl	spl.fn.run                      # -- Begin function spl.fn.run
	.p2align	4, 0x90
	.type	spl.fn.run,@function
spl.fn.run:                             # @spl.fn.run
	.cfi_startproc
# %bb.0:                                # %entry
	subq	$24, %rsp
	.cfi_def_cfa_offset 32
	movl	%edi, 16(%rsp)                  # 4-byte Spill
	movl	%esi, 20(%rsp)                  # 4-byte Spill
	cmpl	%esi, %edi
	jge	.LBB1_2
# %bb.1:                                # %if.then.0
	movl	20(%rsp), %edi                  # 4-byte Reload
	callq	spl.fn.score@PLT
	movl	16(%rsp), %edi                  # 4-byte Reload
	movl	%eax, 8(%rsp)                   # 4-byte Spill
	callq	spl.fn.score@PLT
	movl	%eax, %ecx
	movl	8(%rsp), %eax                   # 4-byte Reload
	addl	%ecx, %eax
	movl	%eax, 12(%rsp)                  # 4-byte Spill
	jmp	.LBB1_3
.LBB1_2:                                # %if.else.2
	movl	16(%rsp), %edi                  # 4-byte Reload
	callq	spl.fn.score@PLT
	movl	20(%rsp), %edi                  # 4-byte Reload
	movl	%eax, 4(%rsp)                   # 4-byte Spill
	callq	spl.fn.score@PLT
	movl	%eax, %ecx
	movl	4(%rsp), %eax                   # 4-byte Reload
	subl	%ecx, %eax
	movl	%eax, 12(%rsp)                  # 4-byte Spill
.LBB1_3:                                # %if.end.1
	movl	12(%rsp), %eax                  # 4-byte Reload
	shll	%eax
	addq	$24, %rsp
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end1:
	.size	spl.fn.run, .Lfunc_end1-spl.fn.run
	.cfi_endproc
                                        # -- End function
	.globl	main0                           # -- Begin function main0
	.p2align	4, 0x90
	.type	main0,@function
main0:                                  # @main0
	.cfi_startproc
# %bb.0:                                # %entry
	pushq	%rax
	.cfi_def_cfa_offset 16
	callq	read@PLT
	movl	%eax, 4(%rsp)                   # 4-byte Spill
	callq	read@PLT
	movl	4(%rsp), %edi                   # 4-byte Reload
	movl	%eax, %esi
	movl	%esi, (%rsp)                    # 4-byte Spill
	callq	spl.fn.run@PLT
	movl	%eax, %edi
	callq	write@PLT
	movl	(%rsp), %edi                    # 4-byte Reload
	movl	4(%rsp), %esi                   # 4-byte Reload
	callq	spl.fn.run@PLT
	movl	%eax, %edi
	callq	write@PLT
	xorl	%eax, %eax
	popq	%rcx
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end2:
	.size	main0, .Lfunc_end2-main0
	.cfi_endproc
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
	.addrsig_sym spl.fn.score
	.addrsig_sym spl.fn.run
