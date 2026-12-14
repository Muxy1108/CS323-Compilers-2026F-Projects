	.text
	.file	"short_circuit_example.spl.ll"
	.globl	spl.fn.trace                    # -- Begin function spl.fn.trace
	.p2align	4, 0x90
	.type	spl.fn.trace,@function
spl.fn.trace:                           # @spl.fn.trace
	.cfi_startproc
# %bb.0:                                # %entry
	pushq	%rax
	.cfi_def_cfa_offset 16
	movl	%edi, 4(%rsp)                   # 4-byte Spill
	callq	write@PLT
                                        # kill: def $ecx killed $eax
	movl	4(%rsp), %eax                   # 4-byte Reload
	popq	%rcx
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end0:
	.size	spl.fn.trace, .Lfunc_end0-spl.fn.trace
	.cfi_endproc
                                        # -- End function
	.globl	spl.fn.choose                   # -- Begin function spl.fn.choose
	.p2align	4, 0x90
	.type	spl.fn.choose,@function
spl.fn.choose:                          # @spl.fn.choose
	.cfi_startproc
# %bb.0:                                # %entry
	pushq	%rax
	.cfi_def_cfa_offset 16
	movl	%edi, 4(%rsp)                   # 4-byte Spill
	cmpl	$0, %edi
	jl	.LBB1_4
# %bb.1:                                # %logic.rhs.3
	movl	4(%rsp), %eax                   # 4-byte Reload
	cmpl	$0, %eax
	jne	.LBB1_3
# %bb.2:                                # %logic.rhs.4
	movl	$7, %edi
	callq	write@PLT
	jmp	.LBB1_4
.LBB1_3:                                # %if.then.0
	movl	$30, %eax
	popq	%rcx
	.cfi_def_cfa_offset 8
	retq
.LBB1_4:                                # %if.else.2
	.cfi_def_cfa_offset 16
	movl	$40, %eax
	popq	%rcx
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end1:
	.size	spl.fn.choose, .Lfunc_end1-spl.fn.choose
	.cfi_endproc
                                        # -- End function
	.globl	main0                           # -- Begin function main0
	.p2align	4, 0x90
	.type	main0,@function
main0:                                  # @main0
	.cfi_startproc
# %bb.0:                                # %entry
	subq	$40, %rsp
	.cfi_def_cfa_offset 48
	callq	read@PLT
	movl	%eax, 32(%rsp)                  # 4-byte Spill
	cmpl	$0, %eax
	setg	%al
	movb	%al, 39(%rsp)                   # 1-byte Spill
	testb	$1, %al
	jne	.LBB2_1
	jmp	.LBB2_2
.LBB2_1:                                # %logic.rhs.4
	movl	$11, %edi
	callq	write@PLT
	jmp	.LBB2_4
.LBB2_2:                                # %logic.rhs.3
	movl	32(%rsp), %eax                  # 4-byte Reload
	cmpl	$0, %eax
	jl	.LBB2_5
# %bb.3:                                # %logic.rhs.5
	movl	$22, %edi
	callq	write@PLT
.LBB2_4:                                # %if.then.0
	movl	$33, %edi
	callq	write@PLT
	xorl	%eax, %eax
	movl	%eax, %ecx
	movl	%ecx, 24(%rsp)                  # 4-byte Spill
	movl	%eax, 28(%rsp)                  # 4-byte Spill
	jmp	.LBB2_6
.LBB2_5:                                # %if.else.2
	movl	$44, %edi
	callq	write@PLT
	xorl	%eax, %eax
	movl	%eax, %ecx
	movl	%ecx, 24(%rsp)                  # 4-byte Spill
	movl	%eax, 28(%rsp)                  # 4-byte Spill
.LBB2_6:                                # %while.cond.8
                                        # =>This Inner Loop Header: Depth=1
	movl	24(%rsp), %eax                  # 4-byte Reload
	movl	28(%rsp), %ecx                  # 4-byte Reload
	movl	%ecx, 16(%rsp)                  # 4-byte Spill
	movl	%eax, 20(%rsp)                  # 4-byte Spill
	cmpl	$3, %eax
	jge	.LBB2_10
# %bb.7:                                # %logic.rhs.9
                                        #   in Loop: Header=BB2_6 Depth=1
	movl	20(%rsp), %eax                  # 4-byte Reload
	cmpl	$1, %eax
	jne	.LBB2_9
# %bb.8:                                # %logic.rhs.10
                                        #   in Loop: Header=BB2_6 Depth=1
	movl	$55, %edi
	callq	write@PLT
.LBB2_9:                                # %while.body.6
                                        #   in Loop: Header=BB2_6 Depth=1
	movl	20(%rsp), %ecx                  # 4-byte Reload
	movl	16(%rsp), %eax                  # 4-byte Reload
	cmpl	$2, %ecx
	setl	%dl
	andb	$1, %dl
	movzbl	%dl, %edx
	addl	%edx, %eax
	addl	$1, %ecx
	movl	%ecx, 24(%rsp)                  # 4-byte Spill
	movl	%eax, 28(%rsp)                  # 4-byte Spill
	jmp	.LBB2_6
.LBB2_10:                               # %while.end.7
	movl	16(%rsp), %edi                  # 4-byte Reload
	callq	write@PLT
                                        # kill: def $ecx killed $eax
	movl	32(%rsp), %eax                  # 4-byte Reload
	cmpl	$0, %eax
	setl	%cl
	movb	%cl, 11(%rsp)                   # 1-byte Spill
	movl	$40, %eax
	testb	$1, %cl
	movl	%eax, 12(%rsp)                  # 4-byte Spill
	jne	.LBB2_13
# %bb.11:                               # %inline.54
	movl	32(%rsp), %ecx                  # 4-byte Reload
	movl	$30, %eax
	cmpl	$0, %ecx
	movl	%eax, 12(%rsp)                  # 4-byte Spill
	jne	.LBB2_13
# %bb.12:                               # %inline.55
	movl	$7, %edi
	callq	write@PLT
	movl	$40, %eax
	movl	%eax, 12(%rsp)                  # 4-byte Spill
.LBB2_13:                               # %inline.58
	movl	12(%rsp), %edi                  # 4-byte Reload
	callq	write@PLT
	movb	11(%rsp), %cl                   # 1-byte Reload
	movb	$1, %al
	testb	$1, %cl
	movb	%al, 10(%rsp)                   # 1-byte Spill
	jne	.LBB2_17
# %bb.14:                               # %logic.rhs.11
	movb	39(%rsp), %cl                   # 1-byte Reload
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	testb	$1, %cl
	movb	%al, 9(%rsp)                    # 1-byte Spill
	jne	.LBB2_15
	jmp	.LBB2_16
.LBB2_15:                               # %logic.rhs.13
	movl	$66, %edi
	callq	write@PLT
	movb	$1, %al
	movb	%al, 9(%rsp)                    # 1-byte Spill
.LBB2_16:                               # %logic.end.14
	movb	9(%rsp), %al                    # 1-byte Reload
	movb	%al, 10(%rsp)                   # 1-byte Spill
.LBB2_17:                               # %logic.end.12
	movb	10(%rsp), %al                   # 1-byte Reload
	movzbl	%al, %edi
	andl	$1, %edi
	callq	write@PLT
                                        # kill: def $ecx killed $eax
	movl	32(%rsp), %eax                  # 4-byte Reload
	testl	%eax, %eax
	sete	%al
	andb	$1, %al
	movzbl	%al, %edi
	callq	write@PLT
	xorl	%eax, %eax
	addq	$40, %rsp
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end2:
	.size	main0, .Lfunc_end2-main0
	.cfi_endproc
                                        # -- End function
	.globl	spl.fn.trace.const.0            # -- Begin function spl.fn.trace.const.0
	.p2align	4, 0x90
	.type	spl.fn.trace.const.0,@function
spl.fn.trace.const.0:                   # @spl.fn.trace.const.0
	.cfi_startproc
# %bb.0:                                # %entry
	pushq	%rax
	.cfi_def_cfa_offset 16
	movl	$7, %edi
	callq	write@PLT
	movl	$7, %eax
	popq	%rcx
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end3:
	.size	spl.fn.trace.const.0, .Lfunc_end3-spl.fn.trace.const.0
	.cfi_endproc
                                        # -- End function
	.globl	spl.fn.trace.const.1            # -- Begin function spl.fn.trace.const.1
	.p2align	4, 0x90
	.type	spl.fn.trace.const.1,@function
spl.fn.trace.const.1:                   # @spl.fn.trace.const.1
	.cfi_startproc
# %bb.0:                                # %entry
	pushq	%rax
	.cfi_def_cfa_offset 16
	movl	$11, %edi
	callq	write@PLT
	movl	$11, %eax
	popq	%rcx
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end4:
	.size	spl.fn.trace.const.1, .Lfunc_end4-spl.fn.trace.const.1
	.cfi_endproc
                                        # -- End function
	.globl	spl.fn.trace.const.2            # -- Begin function spl.fn.trace.const.2
	.p2align	4, 0x90
	.type	spl.fn.trace.const.2,@function
spl.fn.trace.const.2:                   # @spl.fn.trace.const.2
	.cfi_startproc
# %bb.0:                                # %entry
	pushq	%rax
	.cfi_def_cfa_offset 16
	movl	$22, %edi
	callq	write@PLT
	movl	$22, %eax
	popq	%rcx
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end5:
	.size	spl.fn.trace.const.2, .Lfunc_end5-spl.fn.trace.const.2
	.cfi_endproc
                                        # -- End function
	.globl	spl.fn.trace.const.3            # -- Begin function spl.fn.trace.const.3
	.p2align	4, 0x90
	.type	spl.fn.trace.const.3,@function
spl.fn.trace.const.3:                   # @spl.fn.trace.const.3
	.cfi_startproc
# %bb.0:                                # %entry
	pushq	%rax
	.cfi_def_cfa_offset 16
	movl	$55, %edi
	callq	write@PLT
	movl	$55, %eax
	popq	%rcx
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end6:
	.size	spl.fn.trace.const.3, .Lfunc_end6-spl.fn.trace.const.3
	.cfi_endproc
                                        # -- End function
	.globl	spl.fn.trace.const.4            # -- Begin function spl.fn.trace.const.4
	.p2align	4, 0x90
	.type	spl.fn.trace.const.4,@function
spl.fn.trace.const.4:                   # @spl.fn.trace.const.4
	.cfi_startproc
# %bb.0:                                # %entry
	pushq	%rax
	.cfi_def_cfa_offset 16
	movl	$66, %edi
	callq	write@PLT
	movl	$66, %eax
	popq	%rcx
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end7:
	.size	spl.fn.trace.const.4, .Lfunc_end7-spl.fn.trace.const.4
	.cfi_endproc
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
