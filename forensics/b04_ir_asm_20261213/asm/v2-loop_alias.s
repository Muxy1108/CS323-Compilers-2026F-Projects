	.text
	.file	"v2-loop_alias.spl.ll"
	.globl	spl.fn.readonly                 # -- Begin function spl.fn.readonly
	.p2align	4, 0x90
	.type	spl.fn.readonly,@function
spl.fn.readonly:                        # @spl.fn.readonly
	.cfi_startproc
# %bb.0:                                # %entry
	movl	%esi, -28(%rsp)                 # 4-byte Spill
	movq	spl.global.data@GOTPCREL(%rip), %rax
	movslq	%edi, %rcx
	shlq	$5, %rcx
	addq	%rcx, %rax
	movq	%rax, %rcx
	addq	$12, %rcx
	movq	%rcx, -24(%rsp)                 # 8-byte Spill
	movl	12(%rax), %eax
	movl	%eax, -16(%rsp)                 # 4-byte Spill
	xorl	%eax, %eax
	cmpl	%esi, %eax
	movl	%eax, %ecx
	movl	%ecx, -12(%rsp)                 # 4-byte Spill
	movl	%eax, %ecx
	movl	%ecx, -8(%rsp)                  # 4-byte Spill
	movl	%eax, -4(%rsp)                  # 4-byte Spill
	jge	.LBB0_2
.LBB0_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movl	-28(%rsp), %ecx                 # 4-byte Reload
	movl	-12(%rsp), %eax                 # 4-byte Reload
	movl	-8(%rsp), %edx                  # 4-byte Reload
	movl	%edx, -40(%rsp)                 # 4-byte Spill
	movl	%eax, -36(%rsp)                 # 4-byte Spill
	addl	$1, %eax
	movl	%eax, -32(%rsp)                 # 4-byte Spill
	cmpl	%ecx, %eax
	jl	.LBB0_3
	jmp	.LBB0_4
.LBB0_2:                                # %while.end.1
	movl	-4(%rsp), %eax                  # 4-byte Reload
	retq
.LBB0_3:                                # %partial.18
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	-32(%rsp), %ecx                 # 4-byte Reload
	movl	-16(%rsp), %edx                 # 4-byte Reload
	movl	-40(%rsp), %eax                 # 4-byte Reload
	addl	%edx, %eax
	addl	%edx, %eax
	addl	$1, %ecx
	movl	%ecx, -12(%rsp)                 # 4-byte Spill
	movl	%eax, -8(%rsp)                  # 4-byte Spill
	jmp	.LBB0_1
.LBB0_4:                                # %partial.19
	movl	-40(%rsp), %eax                 # 4-byte Reload
	movl	-36(%rsp), %ecx                 # 4-byte Reload
	movl	-28(%rsp), %edx                 # 4-byte Reload
	cmpl	%edx, %ecx
	movl	%eax, -4(%rsp)                  # 4-byte Spill
	jge	.LBB0_2
# %bb.5:                                # %partial.20
	movq	-24(%rsp), %rcx                 # 8-byte Reload
	movl	-40(%rsp), %eax                 # 4-byte Reload
	addl	(%rcx), %eax
	movl	%eax, -4(%rsp)                  # 4-byte Spill
	jmp	.LBB0_2
.Lfunc_end0:
	.size	spl.fn.readonly, .Lfunc_end0-spl.fn.readonly
	.cfi_endproc
                                        # -- End function
	.globl	spl.fn.independent              # -- Begin function spl.fn.independent
	.p2align	4, 0x90
	.type	spl.fn.independent,@function
spl.fn.independent:                     # @spl.fn.independent
	.cfi_startproc
# %bb.0:                                # %entry
	subq	$40, %rsp
	.cfi_def_cfa_offset 48
	movl	%edi, 16(%rsp)                  # 4-byte Spill
	callq	read@PLT
	movl	16(%rsp), %edi                  # 4-byte Reload
	movl	%eax, %ecx
	xorl	%eax, %eax
	cmpl	%edi, %eax
	movl	%ecx, %edx
	movl	%edx, 20(%rsp)                  # 4-byte Spill
	movl	%eax, %edx
	movl	%edx, 24(%rsp)                  # 4-byte Spill
	movl	%eax, %edx
	movl	%edx, 28(%rsp)                  # 4-byte Spill
	movl	%ecx, 32(%rsp)                  # 4-byte Spill
	movl	%eax, 36(%rsp)                  # 4-byte Spill
	jge	.LBB1_2
.LBB1_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movl	16(%rsp), %ecx                  # 4-byte Reload
	movl	20(%rsp), %edx                  # 4-byte Reload
	movl	24(%rsp), %eax                  # 4-byte Reload
	movl	28(%rsp), %esi                  # 4-byte Reload
	movl	%esi, (%rsp)                    # 4-byte Spill
	movl	%eax, 4(%rsp)                   # 4-byte Spill
	movl	%edx, 8(%rsp)                   # 4-byte Spill
	addl	$1, %eax
	movl	%eax, 12(%rsp)                  # 4-byte Spill
	cmpl	%ecx, %eax
	jl	.LBB1_3
	jmp	.LBB1_4
.LBB1_2:                                # %while.end.1
	movl	32(%rsp), %ecx                  # 4-byte Reload
	movl	36(%rsp), %eax                  # 4-byte Reload
	addl	%ecx, %eax
	addq	$40, %rsp
	.cfi_def_cfa_offset 8
	retq
.LBB1_3:                                # %partial.31
                                        #   in Loop: Header=BB1_1 Depth=1
	.cfi_def_cfa_offset 48
	movl	12(%rsp), %ecx                  # 4-byte Reload
	movl	(%rsp), %eax                    # 4-byte Reload
	movl	8(%rsp), %edx                   # 4-byte Reload
	addl	$1, %edx
	addl	$7, %eax
	addl	$1, %edx
	addl	$7, %eax
	addl	$1, %ecx
	movl	%edx, 20(%rsp)                  # 4-byte Spill
	movl	%ecx, 24(%rsp)                  # 4-byte Spill
	movl	%eax, 28(%rsp)                  # 4-byte Spill
	jmp	.LBB1_1
.LBB1_4:                                # %partial.32
	movl	(%rsp), %eax                    # 4-byte Reload
	movl	8(%rsp), %ecx                   # 4-byte Reload
	movl	4(%rsp), %edx                   # 4-byte Reload
	movl	16(%rsp), %esi                  # 4-byte Reload
	cmpl	%esi, %edx
	movl	%ecx, 32(%rsp)                  # 4-byte Spill
	movl	%eax, 36(%rsp)                  # 4-byte Spill
	jge	.LBB1_2
# %bb.5:                                # %partial.33
	movl	(%rsp), %eax                    # 4-byte Reload
	movl	8(%rsp), %ecx                   # 4-byte Reload
	addl	$1, %ecx
	addl	$7, %eax
	movl	%ecx, 32(%rsp)                  # 4-byte Spill
	movl	%eax, 36(%rsp)                  # 4-byte Spill
	jmp	.LBB1_2
.Lfunc_end1:
	.size	spl.fn.independent, .Lfunc_end1-spl.fn.independent
	.cfi_endproc
                                        # -- End function
	.globl	spl.fn.aliasing                 # -- Begin function spl.fn.aliasing
	.p2align	4, 0x90
	.type	spl.fn.aliasing,@function
spl.fn.aliasing:                        # @spl.fn.aliasing
	.cfi_startproc
# %bb.0:                                # %entry
	movl	%edi, -36(%rsp)                 # 4-byte Spill
	leaq	-8(%rsp), %rax
	movq	%rax, -32(%rsp)                 # 8-byte Spill
	movl	$9, -8(%rsp)
	movl	$3, -4(%rsp)
	xorl	%eax, %eax
	cmpl	%edi, %eax
	movl	%eax, %ecx
	movl	%ecx, -20(%rsp)                 # 4-byte Spill
	movl	%eax, %ecx
	movl	%ecx, -16(%rsp)                 # 4-byte Spill
	movl	%eax, -12(%rsp)                 # 4-byte Spill
	jge	.LBB2_2
.LBB2_1:                                # %while.body.0
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB2_3 Depth 2
	movl	-36(%rsp), %edx                 # 4-byte Reload
	movl	-20(%rsp), %ecx                 # 4-byte Reload
	movl	-16(%rsp), %eax                 # 4-byte Reload
	movl	%ecx, %edi
	addl	$4, %edi
	cmpl	%edx, %edi
	movl	%edx, %esi
	cmovll	%edi, %esi
	movl	%esi, -48(%rsp)                 # 4-byte Spill
	cmpl	%edx, %ecx
	movl	%eax, %edx
	movl	%edx, -12(%rsp)                 # 4-byte Spill
	movl	%ecx, -44(%rsp)                 # 4-byte Spill
	movl	%eax, -40(%rsp)                 # 4-byte Spill
	jl	.LBB2_3
.LBB2_2:                                # %while.end.1
	movl	-12(%rsp), %eax                 # 4-byte Reload
	retq
.LBB2_3:                                # %block.inner.32
                                        #   Parent Loop BB2_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movl	-48(%rsp), %ecx                 # 4-byte Reload
	movl	-44(%rsp), %edx                 # 4-byte Reload
	movl	-40(%rsp), %eax                 # 4-byte Reload
	movl	%eax, -56(%rsp)                 # 4-byte Spill
	movl	%edx, -52(%rsp)                 # 4-byte Spill
	cmpl	%ecx, %edx
	movl	%ecx, -20(%rsp)                 # 4-byte Spill
	movl	%eax, -16(%rsp)                 # 4-byte Spill
	jge	.LBB2_1
# %bb.4:                                # %block.body.33
                                        #   in Loop: Header=BB2_3 Depth=2
	movl	-52(%rsp), %ecx                 # 4-byte Reload
	movq	-32(%rsp), %rdx                 # 8-byte Reload
	movl	-56(%rsp), %eax                 # 4-byte Reload
	movl	%ecx, %esi
	shrl	$31, %esi
	movl	%ecx, %edi
	addl	%esi, %edi
	andl	$-2, %edi
	movl	%ecx, %esi
	subl	%edi, %esi
	movslq	%esi, %rdi
	movl	-8(%rsp,%rdi,4), %edi
	movslq	%esi, %r8
	addl	$1, %edi
	movslq	%esi, %rsi
	movl	%edi, -8(%rsp,%rsi,4)
	addl	(%rdx), %eax
	addl	$1, %ecx
	movl	%ecx, -44(%rsp)                 # 4-byte Spill
	movl	%eax, -40(%rsp)                 # 4-byte Spill
	jmp	.LBB2_3
.Lfunc_end2:
	.size	spl.fn.aliasing, .Lfunc_end2-spl.fn.aliasing
	.cfi_endproc
                                        # -- End function
	.globl	spl.fn.observe                  # -- Begin function spl.fn.observe
	.p2align	4, 0x90
	.type	spl.fn.observe,@function
spl.fn.observe:                         # @spl.fn.observe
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
.Lfunc_end3:
	.size	spl.fn.observe, .Lfunc_end3-spl.fn.observe
	.cfi_endproc
                                        # -- End function
	.globl	spl.fn.call_barrier             # -- Begin function spl.fn.call_barrier
	.p2align	4, 0x90
	.type	spl.fn.call_barrier,@function
spl.fn.call_barrier:                    # @spl.fn.call_barrier
	.cfi_startproc
# %bb.0:                                # %entry
	subq	$40, %rsp
	.cfi_def_cfa_offset 48
	movl	%edi, 24(%rsp)                  # 4-byte Spill
	xorl	%eax, %eax
	cmpl	%edi, %eax
	movl	%eax, %ecx
	movl	%ecx, 28(%rsp)                  # 4-byte Spill
	movl	%eax, %ecx
	movl	%ecx, 32(%rsp)                  # 4-byte Spill
	movl	%eax, 36(%rsp)                  # 4-byte Spill
	jge	.LBB4_2
.LBB4_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movl	24(%rsp), %ecx                  # 4-byte Reload
	movl	28(%rsp), %eax                  # 4-byte Reload
	movl	32(%rsp), %edx                  # 4-byte Reload
	movl	%edx, 12(%rsp)                  # 4-byte Spill
	movl	%eax, 16(%rsp)                  # 4-byte Spill
	addl	$1, %eax
	movl	%eax, 20(%rsp)                  # 4-byte Spill
	cmpl	%ecx, %eax
	jl	.LBB4_3
	jmp	.LBB4_4
.LBB4_2:                                # %while.end.1
	movl	36(%rsp), %eax                  # 4-byte Reload
	addq	$40, %rsp
	.cfi_def_cfa_offset 8
	retq
.LBB4_3:                                # %partial.18
                                        #   in Loop: Header=BB4_1 Depth=1
	.cfi_def_cfa_offset 48
	movl	12(%rsp), %eax                  # 4-byte Reload
	addl	$7, %eax
	movl	%eax, 4(%rsp)                   # 4-byte Spill
	movl	$1, %edi
	callq	write@PLT
                                        # kill: def $ecx killed $eax
	movl	4(%rsp), %eax                   # 4-byte Reload
	addl	$7, %eax
	movl	%eax, 8(%rsp)                   # 4-byte Spill
	movl	$1, %edi
	callq	write@PLT
	movl	20(%rsp), %ecx                  # 4-byte Reload
                                        # kill: def $edx killed $eax
	movl	8(%rsp), %eax                   # 4-byte Reload
	addl	$1, %ecx
	movl	%ecx, 28(%rsp)                  # 4-byte Spill
	movl	%eax, 32(%rsp)                  # 4-byte Spill
	jmp	.LBB4_1
.LBB4_4:                                # %partial.19
	movl	12(%rsp), %eax                  # 4-byte Reload
	movl	16(%rsp), %ecx                  # 4-byte Reload
	movl	24(%rsp), %edx                  # 4-byte Reload
	cmpl	%edx, %ecx
	movl	%eax, 36(%rsp)                  # 4-byte Spill
	jge	.LBB4_2
# %bb.5:                                # %partial.20
	movl	12(%rsp), %eax                  # 4-byte Reload
	addl	$7, %eax
	movl	%eax, (%rsp)                    # 4-byte Spill
	movl	$1, %edi
	callq	write@PLT
                                        # kill: def $ecx killed $eax
	movl	(%rsp), %eax                    # 4-byte Reload
	movl	%eax, 36(%rsp)                  # 4-byte Spill
	jmp	.LBB4_2
.Lfunc_end4:
	.size	spl.fn.call_barrier, .Lfunc_end4-spl.fn.call_barrier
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
	movq	spl.global.data@GOTPCREL(%rip), %rax
	movl	$5, 76(%rax)
	callq	read@PLT
	movl	%eax, 4(%rsp)                   # 4-byte Spill
	callq	read@PLT
	xorl	%edi, %edi
	callq	write@PLT
	movl	4(%rsp), %esi                   # 4-byte Reload
	movl	$2, %edi
	callq	spl.fn.readonly.const.2@PLT
	movl	%eax, %edi
	callq	write@PLT
	movl	4(%rsp), %edi                   # 4-byte Reload
	callq	spl.fn.independent@PLT
	movl	%eax, %edi
	callq	write@PLT
	movl	4(%rsp), %edi                   # 4-byte Reload
	callq	spl.fn.aliasing@PLT
	movl	%eax, %edi
	callq	write@PLT
	movl	4(%rsp), %edi                   # 4-byte Reload
	callq	spl.fn.call_barrier@PLT
	movl	%eax, %edi
	callq	write@PLT
	xorl	%eax, %eax
	popq	%rcx
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end5:
	.size	main0, .Lfunc_end5-main0
	.cfi_endproc
                                        # -- End function
	.globl	spl.fn.observe.const.0          # -- Begin function spl.fn.observe.const.0
	.p2align	4, 0x90
	.type	spl.fn.observe.const.0,@function
spl.fn.observe.const.0:                 # @spl.fn.observe.const.0
	.cfi_startproc
# %bb.0:                                # %entry
	pushq	%rax
	.cfi_def_cfa_offset 16
	movl	$1, %edi
	callq	write@PLT
	movl	$1, %eax
	popq	%rcx
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end6:
	.size	spl.fn.observe.const.0, .Lfunc_end6-spl.fn.observe.const.0
	.cfi_endproc
                                        # -- End function
	.globl	spl.fn.readonly.const.1         # -- Begin function spl.fn.readonly.const.1
	.p2align	4, 0x90
	.type	spl.fn.readonly.const.1,@function
spl.fn.readonly.const.1:                # @spl.fn.readonly.const.1
	.cfi_startproc
# %bb.0:                                # %entry
	xorl	%eax, %eax
	retq
.Lfunc_end7:
	.size	spl.fn.readonly.const.1, .Lfunc_end7-spl.fn.readonly.const.1
	.cfi_endproc
                                        # -- End function
	.globl	spl.fn.readonly.const.2         # -- Begin function spl.fn.readonly.const.2
	.p2align	4, 0x90
	.type	spl.fn.readonly.const.2,@function
spl.fn.readonly.const.2:                # @spl.fn.readonly.const.2
	.cfi_startproc
# %bb.0:                                # %entry
	movl	%esi, -28(%rsp)                 # 4-byte Spill
	movq	spl.global.data@GOTPCREL(%rip), %rax
	addq	$64, %rax
	addq	$12, %rax
	movq	%rax, -24(%rsp)                 # 8-byte Spill
	movq	spl.global.data@GOTPCREL(%rip), %rax
	movl	76(%rax), %eax
	movl	%eax, -16(%rsp)                 # 4-byte Spill
	xorl	%eax, %eax
	cmpl	%esi, %eax
	movl	%eax, %ecx
	movl	%ecx, -12(%rsp)                 # 4-byte Spill
	movl	%eax, %ecx
	movl	%ecx, -8(%rsp)                  # 4-byte Spill
	movl	%eax, -4(%rsp)                  # 4-byte Spill
	jge	.LBB8_2
.LBB8_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movl	-28(%rsp), %ecx                 # 4-byte Reload
	movl	-12(%rsp), %eax                 # 4-byte Reload
	movl	-8(%rsp), %edx                  # 4-byte Reload
	movl	%edx, -40(%rsp)                 # 4-byte Spill
	movl	%eax, -36(%rsp)                 # 4-byte Spill
	addl	$1, %eax
	movl	%eax, -32(%rsp)                 # 4-byte Spill
	cmpl	%ecx, %eax
	jl	.LBB8_3
	jmp	.LBB8_4
.LBB8_2:                                # %while.end.1
	movl	-4(%rsp), %eax                  # 4-byte Reload
	retq
.LBB8_3:                                # %partial.18
                                        #   in Loop: Header=BB8_1 Depth=1
	movl	-32(%rsp), %ecx                 # 4-byte Reload
	movl	-16(%rsp), %edx                 # 4-byte Reload
	movl	-40(%rsp), %eax                 # 4-byte Reload
	addl	%edx, %eax
	addl	%edx, %eax
	addl	$1, %ecx
	movl	%ecx, -12(%rsp)                 # 4-byte Spill
	movl	%eax, -8(%rsp)                  # 4-byte Spill
	jmp	.LBB8_1
.LBB8_4:                                # %partial.19
	movl	-40(%rsp), %eax                 # 4-byte Reload
	movl	-36(%rsp), %ecx                 # 4-byte Reload
	movl	-28(%rsp), %edx                 # 4-byte Reload
	cmpl	%edx, %ecx
	movl	%eax, -4(%rsp)                  # 4-byte Spill
	jge	.LBB8_2
# %bb.5:                                # %partial.20
	movq	-24(%rsp), %rcx                 # 8-byte Reload
	movl	-40(%rsp), %eax                 # 4-byte Reload
	addl	(%rcx), %eax
	movl	%eax, -4(%rsp)                  # 4-byte Spill
	jmp	.LBB8_2
.Lfunc_end8:
	.size	spl.fn.readonly.const.2, .Lfunc_end8-spl.fn.readonly.const.2
	.cfi_endproc
                                        # -- End function
	.type	spl.global.data,@object         # @spl.global.data
	.bss
	.globl	spl.global.data
	.p2align	4, 0x0
spl.global.data:
	.zero	128
	.size	spl.global.data, 128

	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
	.addrsig_sym spl.fn.independent
	.addrsig_sym spl.fn.aliasing
	.addrsig_sym spl.fn.call_barrier
	.addrsig_sym spl.fn.readonly.const.2
	.addrsig_sym spl.global.data
