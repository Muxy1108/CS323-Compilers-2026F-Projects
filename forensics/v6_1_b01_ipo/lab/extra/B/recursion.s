	.text
	.file	"recursion.ll"
	.globl	spl.fn.step                     # -- Begin function spl.fn.step
	.p2align	4, 0x90
	.type	spl.fn.step,@function
spl.fn.step:                            # @spl.fn.step
	.cfi_startproc
# %bb.0:                                # %entry
	cmpl	$4, %edi
	jge	.LBB0_2
# %bb.1:                                # %if.then.0
	movl	$1, %eax
	retq
.LBB0_2:                                # %if.end.1
	movl	$2, %eax
	retq
.Lfunc_end0:
	.size	spl.fn.step, .Lfunc_end0-spl.fn.step
	.cfi_endproc
                                        # -- End function
	.globl	spl.fn.recurse                  # -- Begin function spl.fn.recurse
	.p2align	4, 0x90
	.type	spl.fn.recurse,@function
spl.fn.recurse:                         # @spl.fn.recurse
	.cfi_startproc
# %bb.0:                                # %entry
	subq	$24, %rsp
	.cfi_def_cfa_offset 32
	movl	%edi, 20(%rsp)                  # 4-byte Spill
	cmpl	$0, %edi
	jne	.LBB1_2
# %bb.1:                                # %if.then.0
	movl	$1, %eax
	addq	$24, %rsp
	.cfi_def_cfa_offset 8
	retq
.LBB1_2:                                # %if.end.1
	.cfi_def_cfa_offset 32
	movl	20(%rsp), %ecx                  # 4-byte Reload
	movl	$1, %eax
	cmpl	$4, %ecx
	movl	%eax, 16(%rsp)                  # 4-byte Spill
	jl	.LBB1_4
# %bb.3:                                # %ipo.9.if.end.1
	movl	$2, %eax
	movl	%eax, 16(%rsp)                  # 4-byte Spill
	jmp	.LBB1_4
.LBB1_4:                                # %ipo.9.return
	movl	20(%rsp), %edi                  # 4-byte Reload
	movl	16(%rsp), %eax                  # 4-byte Reload
	movl	%eax, 12(%rsp)                  # 4-byte Spill
	subl	$1, %edi
	callq	spl.fn.recurse@PLT
	movl	%eax, %ecx
	movl	12(%rsp), %eax                  # 4-byte Reload
	addl	%ecx, %eax
	addq	$24, %rsp
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end1:
	.size	spl.fn.recurse, .Lfunc_end1-spl.fn.recurse
	.cfi_endproc
                                        # -- End function
	.globl	spl.fn.tail                     # -- Begin function spl.fn.tail
	.p2align	4, 0x90
	.type	spl.fn.tail,@function
spl.fn.tail:                            # @spl.fn.tail
	.cfi_startproc
# %bb.0:                                # %entry
	movl	%edi, -12(%rsp)                 # 4-byte Spill
	movl	%esi, -8(%rsp)                  # 4-byte Spill
	movl	%edx, -4(%rsp)                  # 4-byte Spill
	jmp	.LBB2_1
.LBB2_1:                                # %tail.loop
                                        # =>This Inner Loop Header: Depth=1
	movl	-12(%rsp), %eax                 # 4-byte Reload
	movl	-8(%rsp), %ecx                  # 4-byte Reload
	movl	-4(%rsp), %edx                  # 4-byte Reload
	movl	%edx, -24(%rsp)                 # 4-byte Spill
	movl	%ecx, -20(%rsp)                 # 4-byte Spill
	movl	%eax, -16(%rsp)                 # 4-byte Spill
	cmpl	$0, %eax
	jne	.LBB2_3
# %bb.2:                                # %if.then.0
	movl	-24(%rsp), %ecx                 # 4-byte Reload
	movl	-20(%rsp), %eax                 # 4-byte Reload
	subl	%ecx, %eax
	retq
.LBB2_3:                                # %if.end.1
                                        #   in Loop: Header=BB2_1 Depth=1
	movl	-20(%rsp), %eax                 # 4-byte Reload
	movl	-24(%rsp), %ecx                 # 4-byte Reload
	movl	-16(%rsp), %edx                 # 4-byte Reload
	subl	$1, %edx
	movl	%edx, -12(%rsp)                 # 4-byte Spill
	movl	%ecx, -8(%rsp)                  # 4-byte Spill
	movl	%eax, -4(%rsp)                  # 4-byte Spill
	jmp	.LBB2_1
.Lfunc_end2:
	.size	spl.fn.tail, .Lfunc_end2-spl.fn.tail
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
	movl	%edi, 4(%rsp)                   # 4-byte Spill
	callq	spl.fn.recurse@PLT
	movl	%eax, %edi
	callq	write@PLT
	movl	4(%rsp), %edi                   # 4-byte Reload
	movl	$3, %esi
	movl	$7, %edx
	callq	spl.fn.tail@PLT
	movl	%eax, %edi
	callq	write@PLT
	xorl	%eax, %eax
	popq	%rcx
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end3:
	.size	main0, .Lfunc_end3-main0
	.cfi_endproc
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
	.addrsig_sym spl.fn.recurse
	.addrsig_sym spl.fn.tail
