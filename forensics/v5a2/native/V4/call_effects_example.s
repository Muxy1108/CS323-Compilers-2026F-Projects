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
	movq	%rdi, -24(%rsp)                 # 8-byte Spill
	movq	%rsi, -16(%rsp)                 # 8-byte Spill
	movl	%edx, -4(%rsp)                  # 4-byte Spill
	cmpl	$0, %edx
	jle	.LBB2_2
# %bb.1:                                # %inline.14
	movq	-16(%rsp), %rax                 # 8-byte Reload
	movq	-24(%rsp), %rdx                 # 8-byte Reload
	movl	-4(%rsp), %ecx                  # 4-byte Reload
	addl	(%rdx), %ecx
	movl	%ecx, (%rax)
	jmp	.LBB2_3
.LBB2_2:                                # %inline.15
	movq	-16(%rsp), %rax                 # 8-byte Reload
	movl	-4(%rsp), %edx                  # 4-byte Reload
	movq	-24(%rsp), %rcx                 # 8-byte Reload
	movl	(%rcx), %ecx
	subl	%edx, %ecx
	movl	%ecx, (%rax)
.LBB2_3:                                # %inline.16
	movq	-16(%rsp), %rax                 # 8-byte Reload
	movl	(%rax), %eax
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
	subq	$56, %rsp
	.cfi_def_cfa_offset 64
	callq	read@PLT
	movl	%eax, %ecx
	movl	%ecx, 20(%rsp)                  # 4-byte Spill
	movq	spl.global.a@GOTPCREL(%rip), %rax
	movq	%rax, 24(%rsp)                  # 8-byte Spill
	movq	spl.global.a@GOTPCREL(%rip), %rax
	movl	$5, (%rax)
	movq	spl.global.a@GOTPCREL(%rip), %rax
	addq	$4, %rax
	movq	%rax, 32(%rsp)                  # 8-byte Spill
	movq	spl.global.b@GOTPCREL(%rip), %rax
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	xorl	%eax, %eax
	cmpl	%ecx, %eax
	movl	%eax, %ecx
	movl	%ecx, 48(%rsp)                  # 4-byte Spill
	movl	%eax, 52(%rsp)                  # 4-byte Spill
	jge	.LBB3_8
.LBB3_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movl	48(%rsp), %eax                  # 4-byte Reload
	movl	52(%rsp), %ecx                  # 4-byte Reload
	movl	%ecx, 12(%rsp)                  # 4-byte Spill
	movl	%eax, 16(%rsp)                  # 4-byte Spill
	cmpl	$0, %eax
	jle	.LBB3_3
# %bb.2:                                # %inline.42
                                        #   in Loop: Header=BB3_1 Depth=1
	movq	32(%rsp), %rcx                  # 8-byte Reload
	movl	16(%rsp), %eax                  # 4-byte Reload
	addl	(%rcx), %eax
	movl	%eax, 8(%rsp)                   # 4-byte Spill
	jmp	.LBB3_4
.LBB3_3:                                # %inline.43
                                        #   in Loop: Header=BB3_1 Depth=1
	movq	32(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %eax
	movl	%eax, 8(%rsp)                   # 4-byte Spill
.LBB3_4:                                # %inline.44
                                        #   in Loop: Header=BB3_1 Depth=1
	movl	8(%rsp), %eax                   # 4-byte Reload
	movl	%eax, 4(%rsp)                   # 4-byte Spill
	cmpl	$0, %eax
	jle	.LBB3_6
# %bb.5:                                # %inline.58
                                        #   in Loop: Header=BB3_1 Depth=1
	movq	40(%rsp), %rax                  # 8-byte Reload
	movq	24(%rsp), %rdx                  # 8-byte Reload
	movl	4(%rsp), %ecx                   # 4-byte Reload
	addl	(%rdx), %ecx
	movl	%ecx, (%rax)
	jmp	.LBB3_7
.LBB3_6:                                # %inline.59
                                        #   in Loop: Header=BB3_1 Depth=1
	movq	40(%rsp), %rax                  # 8-byte Reload
	movl	4(%rsp), %edx                   # 4-byte Reload
	movq	24(%rsp), %rcx                  # 8-byte Reload
	movl	(%rcx), %ecx
	subl	%edx, %ecx
	movl	%ecx, (%rax)
.LBB3_7:                                # %inline.60
                                        #   in Loop: Header=BB3_1 Depth=1
	movl	20(%rsp), %edx                  # 4-byte Reload
	movl	16(%rsp), %ecx                  # 4-byte Reload
	movl	12(%rsp), %eax                  # 4-byte Reload
	addl	$5, %eax
	addl	$1, %ecx
	cmpl	%edx, %ecx
	movl	%ecx, 48(%rsp)                  # 4-byte Spill
	movl	%eax, 52(%rsp)                  # 4-byte Spill
	jl	.LBB3_1
.LBB3_8:                                # %while.end.1
	movq	24(%rsp), %rax                  # 8-byte Reload
	movl	52(%rsp), %edi                  # 4-byte Reload
	movl	(%rax), %ecx
	movl	%ecx, (%rsp)                    # 4-byte Spill
	addl	$2, %ecx
	movl	%ecx, (%rax)
	callq	write@PLT
	movl	(%rsp), %edi                    # 4-byte Reload
	callq	write@PLT
                                        # kill: def $ecx killed $eax
	movq	24(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %edi
	callq	write@PLT
                                        # kill: def $ecx killed $eax
	movq	40(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %edi
	callq	write@PLT
	xorl	%eax, %eax
	addq	$56, %rsp
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end3:
	.size	main0, .Lfunc_end3-main0
	.cfi_endproc
                                        # -- End function
	.globl	spl.fn.relay.const.0            # -- Begin function spl.fn.relay.const.0
	.p2align	4, 0x90
	.type	spl.fn.relay.const.0,@function
spl.fn.relay.const.0:                   # @spl.fn.relay.const.0
	.cfi_startproc
# %bb.0:                                # %entry
	movl	(%rdi), %eax
	addl	$2, %eax
	movl	%eax, (%rsi)
	retq
.Lfunc_end4:
	.size	spl.fn.relay.const.0, .Lfunc_end4-spl.fn.relay.const.0
	.cfi_endproc
                                        # -- End function
	.globl	spl.fn.update.const.1           # -- Begin function spl.fn.update.const.1
	.p2align	4, 0x90
	.type	spl.fn.update.const.1,@function
spl.fn.update.const.1:                  # @spl.fn.update.const.1
	.cfi_startproc
# %bb.0:                                # %entry
	movl	(%rdi), %eax
	addl	$2, %eax
	movl	%eax, (%rsi)
	retq
.Lfunc_end5:
	.size	spl.fn.update.const.1, .Lfunc_end5-spl.fn.update.const.1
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
	.addrsig_sym spl.global.a
	.addrsig_sym spl.global.b
