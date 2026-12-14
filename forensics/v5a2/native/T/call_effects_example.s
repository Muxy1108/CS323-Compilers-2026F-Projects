	.text
	.file	"call_effects_example.spl.ll"
	.globl	spl.fn.score                    # -- Begin function spl.fn.score
	.p2align	4, 0x90
	.type	spl.fn.score,@function
spl.fn.score:                           # @spl.fn.score
	.cfi_startproc
# %bb.0:                                # %entry
	movl	%edi, -4(%rsp)                  # 4-byte Spill
	cmpl	$0, %edi
	jle	.LBB0_2
# %bb.1:                                # %if.then.0
	movl	-4(%rsp), %eax                  # 4-byte Reload
	movq	spl.global.a@GOTPCREL(%rip), %rcx
	addl	4(%rcx), %eax
	retq
.LBB0_2:                                # %if.end.1
	movq	spl.global.a@GOTPCREL(%rip), %rax
	movl	4(%rax), %eax
	retq
.Lfunc_end0:
	.size	spl.fn.score, .Lfunc_end0-spl.fn.score
	.cfi_endproc
                                        # -- End function
	.globl	spl.fn.update                   # -- Begin function spl.fn.update
	.p2align	4, 0x90
	.type	spl.fn.update,@function
spl.fn.update:                          # @spl.fn.update
	.cfi_startproc
# %bb.0:                                # %entry
	movq	%rdi, -24(%rsp)                 # 8-byte Spill
	movq	%rsi, -16(%rsp)                 # 8-byte Spill
	movl	%edx, -4(%rsp)                  # 4-byte Spill
	cmpl	$0, %edx
	jle	.LBB1_2
# %bb.1:                                # %if.then.0
	movq	-16(%rsp), %rax                 # 8-byte Reload
	movq	-24(%rsp), %rdx                 # 8-byte Reload
	movl	-4(%rsp), %ecx                  # 4-byte Reload
	addl	(%rdx), %ecx
	movl	%ecx, (%rax)
	jmp	.LBB1_3
.LBB1_2:                                # %if.else.2
	movq	-16(%rsp), %rax                 # 8-byte Reload
	movl	-4(%rsp), %edx                  # 4-byte Reload
	movq	-24(%rsp), %rcx                 # 8-byte Reload
	movl	(%rcx), %ecx
	subl	%edx, %ecx
	movl	%ecx, (%rax)
.LBB1_3:                                # %if.end.1
	movq	-16(%rsp), %rax                 # 8-byte Reload
	movl	(%rax), %eax
	retq
.Lfunc_end1:
	.size	spl.fn.update, .Lfunc_end1-spl.fn.update
	.cfi_endproc
                                        # -- End function
	.globl	spl.fn.relay                    # -- Begin function spl.fn.relay
	.p2align	4, 0x90
	.type	spl.fn.relay,@function
spl.fn.relay:                           # @spl.fn.relay
	.cfi_startproc
# %bb.0:                                # %entry
	pushq	%rax
	.cfi_def_cfa_offset 16
	callq	spl.fn.update@PLT
	popq	%rcx
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end2:
	.size	spl.fn.relay, .Lfunc_end2-spl.fn.relay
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
	movl	%eax, %ecx
	movl	%ecx, 20(%rsp)                  # 4-byte Spill
	movq	spl.global.a@GOTPCREL(%rip), %rax
	movq	%rax, 24(%rsp)                  # 8-byte Spill
	movq	spl.global.a@GOTPCREL(%rip), %rax
	movl	$5, (%rax)
	xorl	%eax, %eax
	cmpl	%ecx, %eax
	movl	%eax, %ecx
	movl	%ecx, 32(%rsp)                  # 4-byte Spill
	movl	%eax, 36(%rsp)                  # 4-byte Spill
	jge	.LBB3_2
.LBB3_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movl	36(%rsp), %eax                  # 4-byte Reload
	movl	32(%rsp), %edi                  # 4-byte Reload
	movl	%eax, 16(%rsp)                  # 4-byte Spill
	movl	%edi, 12(%rsp)                  # 4-byte Spill
	callq	spl.fn.score@PLT
	movl	%eax, %edx
	movq	spl.global.a@GOTPCREL(%rip), %rdi
	movq	spl.global.b@GOTPCREL(%rip), %rsi
	callq	spl.fn.relay@PLT
	movq	24(%rsp), %rsi                  # 8-byte Reload
	movl	12(%rsp), %ecx                  # 4-byte Reload
	movl	20(%rsp), %edx                  # 4-byte Reload
                                        # kill: def $edi killed $eax
	movl	16(%rsp), %eax                  # 4-byte Reload
	addl	(%rsi), %eax
	addl	$1, %ecx
	cmpl	%edx, %ecx
	movl	%ecx, 32(%rsp)                  # 4-byte Spill
	movl	%eax, 36(%rsp)                  # 4-byte Spill
	jl	.LBB3_1
.LBB3_2:                                # %while.end.1
	movq	24(%rsp), %rax                  # 8-byte Reload
	movl	36(%rsp), %ecx                  # 4-byte Reload
	movl	%ecx, 4(%rsp)                   # 4-byte Spill
	movl	(%rax), %eax
	movl	%eax, 8(%rsp)                   # 4-byte Spill
	movq	spl.global.a@GOTPCREL(%rip), %rsi
	movl	$2, %edx
	movq	%rsi, %rdi
	callq	spl.fn.relay@PLT
	movl	4(%rsp), %edi                   # 4-byte Reload
	callq	write@PLT
	movl	8(%rsp), %edi                   # 4-byte Reload
	callq	write@PLT
                                        # kill: def $ecx killed $eax
	movq	24(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %edi
	callq	write@PLT
	movq	spl.global.b@GOTPCREL(%rip), %rax
	movl	(%rax), %edi
	callq	write@PLT
	xorl	%eax, %eax
	addq	$40, %rsp
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end3:
	.size	main0, .Lfunc_end3-main0
	.cfi_endproc
                                        # -- End function
	.type	spl.global.a,@object            # @spl.global.a
	.bss
	.globl	spl.global.a
	.p2align	2, 0x0
spl.global.a:
	.zero	8
	.size	spl.global.a, 8

	.type	spl.global.b,@object            # @spl.global.b
	.globl	spl.global.b
	.p2align	2, 0x0
spl.global.b:
	.zero	8
	.size	spl.global.b, 8

	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
	.addrsig_sym spl.fn.score
	.addrsig_sym spl.fn.update
	.addrsig_sym spl.fn.relay
	.addrsig_sym spl.global.a
	.addrsig_sym spl.global.b
