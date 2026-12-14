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
	callq	spl.fn.trace@PLT
	cmpl	$0, %eax
	jne	.LBB1_4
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
	callq	spl.fn.trace@PLT
	cmpl	$0, %eax
	jne	.LBB2_4
.LBB2_2:                                # %logic.rhs.3
	movl	32(%rsp), %eax                  # 4-byte Reload
	cmpl	$0, %eax
	jl	.LBB2_5
# %bb.3:                                # %logic.rhs.5
	movl	$22, %edi
	callq	spl.fn.trace@PLT
	cmpl	$0, %eax
	je	.LBB2_5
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
	callq	spl.fn.trace@PLT
	cmpl	$0, %eax
	je	.LBB2_10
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
	movl	32(%rsp), %edi                  # 4-byte Reload
	callq	spl.fn.choose@PLT
	movl	%eax, %edi
	callq	write@PLT
	movl	32(%rsp), %ecx                  # 4-byte Reload
	movb	$1, %al
	cmpl	$0, %ecx
	movb	%al, 15(%rsp)                   # 1-byte Spill
	jl	.LBB2_14
# %bb.11:                               # %logic.rhs.11
	movb	39(%rsp), %cl                   # 1-byte Reload
	xorl	%eax, %eax
                                        # kill: def $al killed $al killed $eax
	testb	$1, %cl
	movb	%al, 14(%rsp)                   # 1-byte Spill
	jne	.LBB2_12
	jmp	.LBB2_13
.LBB2_12:                               # %logic.rhs.13
	movl	$66, %edi
	callq	spl.fn.trace@PLT
	cmpl	$0, %eax
	setne	%al
	movb	%al, 14(%rsp)                   # 1-byte Spill
.LBB2_13:                               # %logic.end.14
	movb	14(%rsp), %al                   # 1-byte Reload
	movb	%al, 15(%rsp)                   # 1-byte Spill
.LBB2_14:                               # %logic.end.12
	movb	15(%rsp), %al                   # 1-byte Reload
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
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
	.addrsig_sym spl.fn.trace
	.addrsig_sym spl.fn.choose
