	.text
	.file	"recursive_effect.spl.ll"
	.globl	spl.fn.recur                    # -- Begin function spl.fn.recur
	.p2align	4, 0x90
	.type	spl.fn.recur,@function
spl.fn.recur:                           # @spl.fn.recur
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
	jg	.LBB0_3
# %bb.2:                                # %if.then.0
	movl	-16(%rsp), %eax                 # 4-byte Reload
	retq
.LBB0_3:                                # %if.end.1
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	-12(%rsp), %edx                 # 4-byte Reload
	movl	-16(%rsp), %eax                 # 4-byte Reload
	movl	%edx, %ecx
	subl	$1, %ecx
	imull	$3, %eax, %eax
	addl	%edx, %eax
	movl	%ecx, -8(%rsp)                  # 4-byte Spill
	movl	%eax, -4(%rsp)                  # 4-byte Spill
	jmp	.LBB0_1
.Lfunc_end0:
	.size	spl.fn.recur, .Lfunc_end0-spl.fn.recur
	.cfi_endproc
                                        # -- End function
	.globl	spl.fn.choose                   # -- Begin function spl.fn.choose
	.p2align	4, 0x90
	.type	spl.fn.choose,@function
spl.fn.choose:                          # @spl.fn.choose
	.cfi_startproc
# %bb.0:                                # %entry
	movl	%edi, -8(%rsp)                  # 4-byte Spill
	movl	%esi, -4(%rsp)                  # 4-byte Spill
	movslq	%edi, %rax
	movabsq	$2863311531, %rcx               # imm = 0xAAAAAAAB
	imulq	%rcx, %rax
	sarq	$33, %rax
                                        # kill: def $eax killed $eax killed $rax
	movl	%edi, %ecx
	sarl	$31, %ecx
	subl	%ecx, %eax
	imull	$3, %eax, %eax
	subl	%eax, %edi
	cmpl	$0, %edi
	jne	.LBB1_2
# %bb.1:                                # %if.then.0
	movl	-4(%rsp), %edx                  # 4-byte Reload
	movl	-8(%rsp), %eax                  # 4-byte Reload
	movq	spl.global.out@GOTPCREL(%rip), %rcx
	movl	4(%rcx), %ecx
	addl	$1, %ecx
	movq	spl.global.out@GOTPCREL(%rip), %rsi
	movl	%ecx, 4(%rsi)
	addl	%edx, %eax
	addl	%ecx, %eax
	retq
.LBB1_2:                                # %if.end.1
	movl	-4(%rsp), %ecx                  # 4-byte Reload
	movl	-8(%rsp), %eax                  # 4-byte Reload
	subl	%ecx, %eax
	retq
.Lfunc_end1:
	.size	spl.fn.choose, .Lfunc_end1-spl.fn.choose
	.cfi_endproc
                                        # -- End function
	.globl	spl.fn.chain                    # -- Begin function spl.fn.chain
	.p2align	4, 0x90
	.type	spl.fn.chain,@function
spl.fn.chain:                           # @spl.fn.chain
	.cfi_startproc
# %bb.0:                                # %entry
	subq	$40, %rsp
	.cfi_def_cfa_offset 48
	movl	%edi, 16(%rsp)                  # 4-byte Spill
	movl	%esi, 20(%rsp)                  # 4-byte Spill
	movslq	%edi, %rax
	movq	%rax, 24(%rsp)                  # 8-byte Spill
	movabsq	$2863311531, %rcx               # imm = 0xAAAAAAAB
	imulq	%rcx, %rax
	sarq	$33, %rax
                                        # kill: def $eax killed $eax killed $rax
	movl	%edi, %ecx
	sarl	$31, %ecx
	movl	%ecx, 36(%rsp)                  # 4-byte Spill
	subl	%ecx, %eax
	imull	$3, %eax, %eax
	subl	%eax, %edi
	cmpl	$0, %edi
	jne	.LBB2_2
# %bb.1:                                # %inline.32
	movl	20(%rsp), %edx                  # 4-byte Reload
	movl	16(%rsp), %eax                  # 4-byte Reload
	movq	spl.global.out@GOTPCREL(%rip), %rcx
	movl	4(%rcx), %ecx
	addl	$1, %ecx
	movq	spl.global.out@GOTPCREL(%rip), %rsi
	movl	%ecx, 4(%rsi)
	addl	%edx, %eax
	addl	%ecx, %eax
	movl	%eax, 12(%rsp)                  # 4-byte Spill
	jmp	.LBB2_3
.LBB2_2:                                # %inline.33
	movl	20(%rsp), %ecx                  # 4-byte Reload
	movl	16(%rsp), %eax                  # 4-byte Reload
	subl	%ecx, %eax
	movl	%eax, 12(%rsp)                  # 4-byte Spill
.LBB2_3:                                # %inline.34
	movl	20(%rsp), %esi                  # 4-byte Reload
	movl	16(%rsp), %edi                  # 4-byte Reload
	movl	36(%rsp), %ecx                  # 4-byte Reload
	movq	24(%rsp), %rax                  # 8-byte Reload
	movl	12(%rsp), %edx                  # 4-byte Reload
	movl	%edx, 8(%rsp)                   # 4-byte Spill
	imulq	$780903145, %rax, %rax          # imm = 0x2E8BA2E9
	sarq	$33, %rax
                                        # kill: def $eax killed $eax killed $rax
	subl	%ecx, %eax
	imull	$11, %eax, %eax
	subl	%eax, %edi
	callq	spl.fn.recur@PLT
	movl	%eax, %ecx
	movl	8(%rsp), %eax                   # 4-byte Reload
	addl	%ecx, %eax
	addq	$40, %rsp
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end2:
	.size	spl.fn.chain, .Lfunc_end2-spl.fn.chain
	.cfi_endproc
                                        # -- End function
	.globl	main0                           # -- Begin function main0
	.p2align	4, 0x90
	.type	main0,@function
main0:                                  # @main0
	.cfi_startproc
# %bb.0:                                # %entry
	subq	$152, %rsp
	.cfi_def_cfa_offset 160
	callq	read@PLT
	movl	%eax, 120(%rsp)                 # 4-byte Spill
	callq	read@PLT
	movl	120(%rsp), %ecx                 # 4-byte Reload
	movl	%eax, 124(%rsp)                 # 4-byte Spill
	movq	spl.global.out@GOTPCREL(%rip), %rax
	addq	$4, %rax
	movq	%rax, 128(%rsp)                 # 8-byte Spill
	xorl	%eax, %eax
	cmpl	%ecx, %eax
	movl	%eax, %ecx
	movl	%ecx, 140(%rsp)                 # 4-byte Spill
	movl	%eax, %ecx
	movl	%ecx, 144(%rsp)                 # 4-byte Spill
	movl	%eax, 148(%rsp)                 # 4-byte Spill
	jge	.LBB3_2
.LBB3_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movl	120(%rsp), %ecx                 # 4-byte Reload
	movl	140(%rsp), %eax                 # 4-byte Reload
	movl	144(%rsp), %edx                 # 4-byte Reload
	movl	%edx, 108(%rsp)                 # 4-byte Spill
	movl	%eax, 112(%rsp)                 # 4-byte Spill
	addl	$1, %eax
	movl	%eax, 116(%rsp)                 # 4-byte Spill
	cmpl	%ecx, %eax
	jl	.LBB3_3
	jmp	.LBB3_16
.LBB3_2:                                # %while.end.1
	movl	148(%rsp), %edi                 # 4-byte Reload
	callq	write@PLT
                                        # kill: def $ecx killed $eax
	movq	128(%rsp), %rax                 # 8-byte Reload
	movl	(%rax), %edi
	callq	write@PLT
	xorl	%eax, %eax
	addq	$152, %rsp
	.cfi_def_cfa_offset 8
	retq
.LBB3_3:                                # %partial.27
                                        #   in Loop: Header=BB3_1 Depth=1
	.cfi_def_cfa_offset 160
	movl	112(%rsp), %eax                 # 4-byte Reload
	movslq	%eax, %rcx
	movq	%rcx, 88(%rsp)                  # 8-byte Spill
	movabsq	$2863311531, %rdx               # imm = 0xAAAAAAAB
	imulq	%rdx, %rcx
	sarq	$33, %rcx
                                        # kill: def $ecx killed $ecx killed $rcx
	movl	%eax, %edx
	sarl	$31, %edx
	movl	%edx, 100(%rsp)                 # 4-byte Spill
	subl	%edx, %ecx
	imull	$3, %ecx, %ecx
	subl	%ecx, %eax
	cmpl	$0, %eax
	sete	%al
	movb	%al, 107(%rsp)                  # 1-byte Spill
	testb	$1, %al
	jne	.LBB3_4
	jmp	.LBB3_5
.LBB3_4:                                # %inline.128
                                        #   in Loop: Header=BB3_1 Depth=1
	movl	124(%rsp), %edx                 # 4-byte Reload
	movl	112(%rsp), %eax                 # 4-byte Reload
	movq	128(%rsp), %rsi                 # 8-byte Reload
	movl	(%rsi), %ecx
	addl	$1, %ecx
	movl	%ecx, (%rsi)
	addl	%edx, %eax
	addl	%ecx, %eax
	movl	%eax, 84(%rsp)                  # 4-byte Spill
	jmp	.LBB3_6
.LBB3_5:                                # %inline.129
                                        #   in Loop: Header=BB3_1 Depth=1
	movl	124(%rsp), %ecx                 # 4-byte Reload
	movl	112(%rsp), %eax                 # 4-byte Reload
	subl	%ecx, %eax
	movl	%eax, 84(%rsp)                  # 4-byte Spill
.LBB3_6:                                # %inline.130
                                        #   in Loop: Header=BB3_1 Depth=1
	movl	124(%rsp), %esi                 # 4-byte Reload
	movl	112(%rsp), %edi                 # 4-byte Reload
	movl	100(%rsp), %ecx                 # 4-byte Reload
	movq	88(%rsp), %rax                  # 8-byte Reload
	movl	84(%rsp), %edx                  # 4-byte Reload
	movl	%edx, 76(%rsp)                  # 4-byte Spill
	imulq	$780903145, %rax, %rax          # imm = 0x2E8BA2E9
	sarq	$33, %rax
                                        # kill: def $eax killed $eax killed $rax
	subl	%ecx, %eax
	imull	$11, %eax, %eax
	subl	%eax, %edi
	movl	%edi, 72(%rsp)                  # 4-byte Spill
	callq	spl.fn.recur@PLT
	movl	76(%rsp), %edx                  # 4-byte Reload
	movl	108(%rsp), %ecx                 # 4-byte Reload
	movl	%eax, %esi
	movb	107(%rsp), %al                  # 1-byte Reload
	addl	%esi, %edx
	addl	%edx, %ecx
	movl	%ecx, 80(%rsp)                  # 4-byte Spill
	testb	$1, %al
	jne	.LBB3_7
	jmp	.LBB3_8
.LBB3_7:                                # %inline.146
                                        #   in Loop: Header=BB3_1 Depth=1
	movl	112(%rsp), %eax                 # 4-byte Reload
	movq	128(%rsp), %rdx                 # 8-byte Reload
	movl	(%rdx), %ecx
	addl	$1, %ecx
	movl	%ecx, (%rdx)
	addl	$7, %eax
	addl	%ecx, %eax
	movl	%eax, 68(%rsp)                  # 4-byte Spill
	jmp	.LBB3_9
.LBB3_8:                                # %inline.147
                                        #   in Loop: Header=BB3_1 Depth=1
	movl	112(%rsp), %eax                 # 4-byte Reload
	subl	$7, %eax
	movl	%eax, 68(%rsp)                  # 4-byte Spill
.LBB3_9:                                # %inline.148
                                        #   in Loop: Header=BB3_1 Depth=1
	movl	72(%rsp), %edi                  # 4-byte Reload
	movl	68(%rsp), %eax                  # 4-byte Reload
	movl	%eax, 40(%rsp)                  # 4-byte Spill
	movl	$7, %esi
	callq	spl.fn.recur.const.2@PLT
	movl	40(%rsp), %edx                  # 4-byte Reload
	movl	80(%rsp), %ecx                  # 4-byte Reload
	movl	%eax, %esi
	movl	116(%rsp), %eax                 # 4-byte Reload
	addl	%esi, %edx
	addl	%edx, %ecx
	movl	%ecx, 44(%rsp)                  # 4-byte Spill
	movslq	%eax, %rcx
	movq	%rcx, 48(%rsp)                  # 8-byte Spill
	movabsq	$2863311531, %rdx               # imm = 0xAAAAAAAB
	imulq	%rdx, %rcx
	sarq	$33, %rcx
                                        # kill: def $ecx killed $ecx killed $rcx
	movl	%eax, %edx
	sarl	$31, %edx
	movl	%edx, 60(%rsp)                  # 4-byte Spill
	subl	%edx, %ecx
	imull	$3, %ecx, %ecx
	subl	%ecx, %eax
	cmpl	$0, %eax
	sete	%al
	movb	%al, 67(%rsp)                   # 1-byte Spill
	testb	$1, %al
	jne	.LBB3_10
	jmp	.LBB3_11
.LBB3_10:                               # %inline.164
                                        #   in Loop: Header=BB3_1 Depth=1
	movl	124(%rsp), %edx                 # 4-byte Reload
	movl	116(%rsp), %eax                 # 4-byte Reload
	movq	128(%rsp), %rsi                 # 8-byte Reload
	movl	(%rsi), %ecx
	addl	$1, %ecx
	movl	%ecx, (%rsi)
	addl	%edx, %eax
	addl	%ecx, %eax
	movl	%eax, 36(%rsp)                  # 4-byte Spill
	jmp	.LBB3_12
.LBB3_11:                               # %inline.165
                                        #   in Loop: Header=BB3_1 Depth=1
	movl	124(%rsp), %ecx                 # 4-byte Reload
	movl	116(%rsp), %eax                 # 4-byte Reload
	subl	%ecx, %eax
	movl	%eax, 36(%rsp)                  # 4-byte Spill
.LBB3_12:                               # %inline.166
                                        #   in Loop: Header=BB3_1 Depth=1
	movl	124(%rsp), %esi                 # 4-byte Reload
	movl	116(%rsp), %edi                 # 4-byte Reload
	movl	60(%rsp), %ecx                  # 4-byte Reload
	movq	48(%rsp), %rax                  # 8-byte Reload
	movl	36(%rsp), %edx                  # 4-byte Reload
	movl	%edx, 28(%rsp)                  # 4-byte Spill
	imulq	$780903145, %rax, %rax          # imm = 0x2E8BA2E9
	sarq	$33, %rax
                                        # kill: def $eax killed $eax killed $rax
	subl	%ecx, %eax
	imull	$11, %eax, %eax
	subl	%eax, %edi
	movl	%edi, 24(%rsp)                  # 4-byte Spill
	callq	spl.fn.recur@PLT
	movl	28(%rsp), %edx                  # 4-byte Reload
	movl	44(%rsp), %ecx                  # 4-byte Reload
	movl	%eax, %esi
	movb	67(%rsp), %al                   # 1-byte Reload
	addl	%esi, %edx
	addl	%edx, %ecx
	movl	%ecx, 32(%rsp)                  # 4-byte Spill
	testb	$1, %al
	jne	.LBB3_13
	jmp	.LBB3_14
.LBB3_13:                               # %inline.182
                                        #   in Loop: Header=BB3_1 Depth=1
	movl	116(%rsp), %eax                 # 4-byte Reload
	movq	128(%rsp), %rdx                 # 8-byte Reload
	movl	(%rdx), %ecx
	addl	$1, %ecx
	movl	%ecx, (%rdx)
	addl	$7, %eax
	addl	%ecx, %eax
	movl	%eax, 20(%rsp)                  # 4-byte Spill
	jmp	.LBB3_15
.LBB3_14:                               # %inline.183
                                        #   in Loop: Header=BB3_1 Depth=1
	movl	116(%rsp), %eax                 # 4-byte Reload
	subl	$7, %eax
	movl	%eax, 20(%rsp)                  # 4-byte Spill
.LBB3_15:                               # %inline.184
                                        #   in Loop: Header=BB3_1 Depth=1
	movl	24(%rsp), %edi                  # 4-byte Reload
	movl	20(%rsp), %eax                  # 4-byte Reload
	movl	%eax, 16(%rsp)                  # 4-byte Spill
	movl	$7, %esi
	callq	spl.fn.recur.const.2@PLT
	movl	16(%rsp), %edx                  # 4-byte Reload
	movl	116(%rsp), %ecx                 # 4-byte Reload
	movl	%eax, %esi
	movl	32(%rsp), %eax                  # 4-byte Reload
	addl	%esi, %edx
	addl	%edx, %eax
	addl	$1, %ecx
	movl	%ecx, 140(%rsp)                 # 4-byte Spill
	movl	%eax, 144(%rsp)                 # 4-byte Spill
	jmp	.LBB3_1
.LBB3_16:                               # %partial.28
	movl	108(%rsp), %eax                 # 4-byte Reload
	movl	112(%rsp), %ecx                 # 4-byte Reload
	movl	120(%rsp), %edx                 # 4-byte Reload
	cmpl	%edx, %ecx
	movl	%eax, 148(%rsp)                 # 4-byte Spill
	jge	.LBB3_2
# %bb.17:                               # %partial.29
	movl	112(%rsp), %edi                 # 4-byte Reload
	movl	124(%rsp), %esi                 # 4-byte Reload
	callq	spl.fn.choose@PLT
	movl	124(%rsp), %esi                 # 4-byte Reload
	movl	112(%rsp), %edi                 # 4-byte Reload
	movl	%eax, (%rsp)                    # 4-byte Spill
	movslq	%edi, %rax
	imulq	$780903145, %rax, %rax          # imm = 0x2E8BA2E9
	sarq	$33, %rax
                                        # kill: def $eax killed $eax killed $rax
	movl	%edi, %ecx
	sarl	$31, %ecx
	subl	%ecx, %eax
	imull	$11, %eax, %eax
	subl	%eax, %edi
	movl	%edi, 4(%rsp)                   # 4-byte Spill
	callq	spl.fn.recur@PLT
	movl	(%rsp), %ecx                    # 4-byte Reload
	movl	112(%rsp), %edi                 # 4-byte Reload
	movl	%eax, %edx
	movl	108(%rsp), %eax                 # 4-byte Reload
	addl	%edx, %ecx
	addl	%ecx, %eax
	movl	%eax, 12(%rsp)                  # 4-byte Spill
	movl	$7, %esi
	callq	spl.fn.choose.const.1@PLT
	movl	4(%rsp), %edi                   # 4-byte Reload
	movl	%eax, 8(%rsp)                   # 4-byte Spill
	movl	$7, %esi
	callq	spl.fn.recur.const.2@PLT
	movl	8(%rsp), %ecx                   # 4-byte Reload
	movl	%eax, %edx
	movl	12(%rsp), %eax                  # 4-byte Reload
	addl	%edx, %ecx
	addl	%ecx, %eax
	movl	%eax, 148(%rsp)                 # 4-byte Spill
	jmp	.LBB3_2
.Lfunc_end3:
	.size	main0, .Lfunc_end3-main0
	.cfi_endproc
                                        # -- End function
	.globl	spl.fn.chain.const.0            # -- Begin function spl.fn.chain.const.0
	.p2align	4, 0x90
	.type	spl.fn.chain.const.0,@function
spl.fn.chain.const.0:                   # @spl.fn.chain.const.0
	.cfi_startproc
# %bb.0:                                # %entry
	subq	$40, %rsp
	.cfi_def_cfa_offset 48
	movl	%edi, 20(%rsp)                  # 4-byte Spill
	movslq	%edi, %rax
	movq	%rax, 24(%rsp)                  # 8-byte Spill
	movabsq	$2863311531, %rcx               # imm = 0xAAAAAAAB
	imulq	%rcx, %rax
	sarq	$33, %rax
                                        # kill: def $eax killed $eax killed $rax
	movl	%edi, %ecx
	sarl	$31, %ecx
	movl	%ecx, 36(%rsp)                  # 4-byte Spill
	subl	%ecx, %eax
	imull	$3, %eax, %eax
	subl	%eax, %edi
	cmpl	$0, %edi
	jne	.LBB4_2
# %bb.1:                                # %inline.32
	movl	20(%rsp), %eax                  # 4-byte Reload
	movq	spl.global.out@GOTPCREL(%rip), %rcx
	movl	4(%rcx), %ecx
	addl	$1, %ecx
	movq	spl.global.out@GOTPCREL(%rip), %rdx
	movl	%ecx, 4(%rdx)
	addl	$7, %eax
	addl	%ecx, %eax
	movl	%eax, 16(%rsp)                  # 4-byte Spill
	jmp	.LBB4_3
.LBB4_2:                                # %inline.33
	movl	20(%rsp), %eax                  # 4-byte Reload
	subl	$7, %eax
	movl	%eax, 16(%rsp)                  # 4-byte Spill
.LBB4_3:                                # %inline.34
	movl	20(%rsp), %edi                  # 4-byte Reload
	movl	36(%rsp), %ecx                  # 4-byte Reload
	movq	24(%rsp), %rax                  # 8-byte Reload
	movl	16(%rsp), %edx                  # 4-byte Reload
	movl	%edx, 12(%rsp)                  # 4-byte Spill
	imulq	$780903145, %rax, %rax          # imm = 0x2E8BA2E9
	sarq	$33, %rax
                                        # kill: def $eax killed $eax killed $rax
	subl	%ecx, %eax
	imull	$11, %eax, %eax
	subl	%eax, %edi
	movl	$7, %esi
	callq	spl.fn.recur.const.2@PLT
	movl	%eax, %ecx
	movl	12(%rsp), %eax                  # 4-byte Reload
	addl	%ecx, %eax
	addq	$40, %rsp
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end4:
	.size	spl.fn.chain.const.0, .Lfunc_end4-spl.fn.chain.const.0
	.cfi_endproc
                                        # -- End function
	.globl	spl.fn.choose.const.1           # -- Begin function spl.fn.choose.const.1
	.p2align	4, 0x90
	.type	spl.fn.choose.const.1,@function
spl.fn.choose.const.1:                  # @spl.fn.choose.const.1
	.cfi_startproc
# %bb.0:                                # %entry
	movl	%edi, -4(%rsp)                  # 4-byte Spill
	movslq	%edi, %rax
	movabsq	$2863311531, %rcx               # imm = 0xAAAAAAAB
	imulq	%rcx, %rax
	sarq	$33, %rax
                                        # kill: def $eax killed $eax killed $rax
	movl	%edi, %ecx
	sarl	$31, %ecx
	subl	%ecx, %eax
	imull	$3, %eax, %eax
	subl	%eax, %edi
	cmpl	$0, %edi
	jne	.LBB5_2
# %bb.1:                                # %if.then.0
	movl	-4(%rsp), %eax                  # 4-byte Reload
	movq	spl.global.out@GOTPCREL(%rip), %rcx
	movl	4(%rcx), %ecx
	addl	$1, %ecx
	movq	spl.global.out@GOTPCREL(%rip), %rdx
	movl	%ecx, 4(%rdx)
	addl	$7, %eax
	addl	%ecx, %eax
	retq
.LBB5_2:                                # %if.end.1
	movl	-4(%rsp), %eax                  # 4-byte Reload
	subl	$7, %eax
	retq
.Lfunc_end5:
	.size	spl.fn.choose.const.1, .Lfunc_end5-spl.fn.choose.const.1
	.cfi_endproc
                                        # -- End function
	.globl	spl.fn.recur.const.2            # -- Begin function spl.fn.recur.const.2
	.p2align	4, 0x90
	.type	spl.fn.recur.const.2,@function
spl.fn.recur.const.2:                   # @spl.fn.recur.const.2
	.cfi_startproc
# %bb.0:                                # %entry
	movl	$7, %eax
	movl	%edi, -8(%rsp)                  # 4-byte Spill
	movl	%eax, -4(%rsp)                  # 4-byte Spill
	jmp	.LBB6_1
.LBB6_1:                                # %tail.loop
                                        # =>This Inner Loop Header: Depth=1
	movl	-8(%rsp), %eax                  # 4-byte Reload
	movl	-4(%rsp), %ecx                  # 4-byte Reload
	movl	%ecx, -16(%rsp)                 # 4-byte Spill
	movl	%eax, -12(%rsp)                 # 4-byte Spill
	cmpl	$0, %eax
	jg	.LBB6_3
# %bb.2:                                # %if.then.0
	movl	-16(%rsp), %eax                 # 4-byte Reload
	retq
.LBB6_3:                                # %if.end.1
                                        #   in Loop: Header=BB6_1 Depth=1
	movl	-12(%rsp), %edx                 # 4-byte Reload
	movl	-16(%rsp), %eax                 # 4-byte Reload
	movl	%edx, %ecx
	subl	$1, %ecx
	imull	$3, %eax, %eax
	addl	%edx, %eax
	movl	%ecx, -8(%rsp)                  # 4-byte Spill
	movl	%eax, -4(%rsp)                  # 4-byte Spill
	jmp	.LBB6_1
.Lfunc_end6:
	.size	spl.fn.recur.const.2, .Lfunc_end6-spl.fn.recur.const.2
	.cfi_endproc
                                        # -- End function
	.type	spl.global.out,@object          # @spl.global.out
	.bss
	.globl	spl.global.out
	.p2align	2, 0x0
spl.global.out:
	.zero	16
	.size	spl.global.out, 16

	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
	.addrsig_sym spl.fn.recur
	.addrsig_sym spl.fn.choose
	.addrsig_sym spl.fn.choose.const.1
	.addrsig_sym spl.fn.recur.const.2
	.addrsig_sym spl.global.out
