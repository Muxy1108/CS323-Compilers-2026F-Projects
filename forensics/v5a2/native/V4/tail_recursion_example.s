	.text
	.file	"tail_recursion_example.spl.ll"
	.globl	spl.fn.sumTail                  # -- Begin function spl.fn.sumTail
	.p2align	4, 0x90
	.type	spl.fn.sumTail,@function
spl.fn.sumTail:                         # @spl.fn.sumTail
	.cfi_startproc
# %bb.0:                                # %entry
	movl	%edi, -8(%rsp)                  # 4-byte Spill
	movl	%esi, -4(%rsp)                  # 4-byte Spill
	jmp	.LBB0_1
.LBB0_1:                                # %tail.loop
                                        # =>This Inner Loop Header: Depth=1
	movl	-8(%rsp), %eax                  # 4-byte Reload
	movl	-4(%rsp), %ecx                  # 4-byte Reload
	movl	%ecx, -16(%rsp)                 # 4-byte Spill
	movl	%eax, -12(%rsp)                 # 4-byte Spill
	cmpl	$0, %eax
	jne	.LBB0_3
# %bb.2:                                # %if.then.0
	movl	-16(%rsp), %eax                 # 4-byte Reload
	retq
.LBB0_3:                                # %if.end.1
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	-12(%rsp), %edx                 # 4-byte Reload
	movl	-16(%rsp), %eax                 # 4-byte Reload
	movl	%edx, %ecx
	subl	$1, %ecx
	addl	%edx, %eax
	movl	%ecx, -8(%rsp)                  # 4-byte Spill
	movl	%eax, -4(%rsp)                  # 4-byte Spill
	jmp	.LBB0_1
.Lfunc_end0:
	.size	spl.fn.sumTail, .Lfunc_end0-spl.fn.sumTail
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
	xorl	%esi, %esi
	callq	spl.fn.sumTail.const.0@PLT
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
	.globl	spl.fn.sumTail.const.0          # -- Begin function spl.fn.sumTail.const.0
	.p2align	4, 0x90
	.type	spl.fn.sumTail.const.0,@function
spl.fn.sumTail.const.0:                 # @spl.fn.sumTail.const.0
	.cfi_startproc
# %bb.0:                                # %entry
	xorl	%eax, %eax
	movl	%edi, -8(%rsp)                  # 4-byte Spill
	movl	%eax, -4(%rsp)                  # 4-byte Spill
	jmp	.LBB2_1
.LBB2_1:                                # %tail.loop
                                        # =>This Inner Loop Header: Depth=1
	movl	-8(%rsp), %eax                  # 4-byte Reload
	movl	-4(%rsp), %ecx                  # 4-byte Reload
	movl	%ecx, -16(%rsp)                 # 4-byte Spill
	movl	%eax, -12(%rsp)                 # 4-byte Spill
	cmpl	$0, %eax
	jne	.LBB2_3
# %bb.2:                                # %if.then.0
	movl	-16(%rsp), %eax                 # 4-byte Reload
	retq
.LBB2_3:                                # %if.end.1
                                        #   in Loop: Header=BB2_1 Depth=1
	movl	-12(%rsp), %edx                 # 4-byte Reload
	movl	-16(%rsp), %eax                 # 4-byte Reload
	movl	%edx, %ecx
	subl	$1, %ecx
	addl	%edx, %eax
	movl	%ecx, -8(%rsp)                  # 4-byte Spill
	movl	%eax, -4(%rsp)                  # 4-byte Spill
	jmp	.LBB2_1
.Lfunc_end2:
	.size	spl.fn.sumTail.const.0, .Lfunc_end2-spl.fn.sumTail.const.0
	.cfi_endproc
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
	.addrsig_sym spl.fn.sumTail.const.0
