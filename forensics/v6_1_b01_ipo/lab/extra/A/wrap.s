	.text
	.file	"wrap.ll"
	.globl	spl.fn.step                     # -- Begin function spl.fn.step
	.p2align	4, 0x90
	.type	spl.fn.step,@function
spl.fn.step:                            # @spl.fn.step
	.cfi_startproc
# %bb.0:                                # %entry
	movl	%edi, -8(%rsp)                  # 4-byte Spill
	movl	%esi, -4(%rsp)                  # 4-byte Spill
	cmpl	$0, %edi
	jge	.LBB0_2
# %bb.1:                                # %if.then.0
	movl	-4(%rsp), %ecx                  # 4-byte Reload
	movl	-8(%rsp), %eax                  # 4-byte Reload
	subl	%ecx, %eax
	retq
.LBB0_2:                                # %if.end.1
	movl	-4(%rsp), %ecx                  # 4-byte Reload
	movl	-8(%rsp), %eax                  # 4-byte Reload
	addl	%ecx, %eax
	retq
.Lfunc_end0:
	.size	spl.fn.step, .Lfunc_end0-spl.fn.step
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
	movl	%eax, %edi
	movl	$1, %esi
	callq	spl.fn.step@PLT
	movl	%eax, %edi
	movl	%edi, 4(%rsp)                   # 4-byte Spill
	callq	write@PLT
	movl	4(%rsp), %edi                   # 4-byte Reload
	movl	$1, %esi
	callq	spl.fn.step@PLT
	movl	%eax, %edi
	callq	write@PLT
	movl	$4294967295, %esi               # imm = 0xFFFFFFFF
	movl	%esi, %edi
	callq	spl.fn.step@PLT
	movl	%eax, %edi
	callq	write@PLT
	xorl	%eax, %eax
	popq	%rcx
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
	.addrsig_sym spl.fn.step
