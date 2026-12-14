	.text
	.file	"loop_alias_example.spl.ll"
	.globl	spl.fn.readonly                 # -- Begin function spl.fn.readonly
	.p2align	4, 0x90
	.type	spl.fn.readonly,@function
spl.fn.readonly:                        # @spl.fn.readonly
	.cfi_startproc
# %bb.0:                                # %entry
	movl	%esi, -16(%rsp)                 # 4-byte Spill
	movq	spl.global.data@GOTPCREL(%rip), %rax
	movslq	%edi, %rcx
	shlq	$5, %rcx
	addq	%rcx, %rax
	movl	12(%rax), %eax
	movl	%eax, -12(%rsp)                 # 4-byte Spill
	xorl	%eax, %eax
	cmpl	%esi, %eax
	movl	%eax, %ecx
	movl	%ecx, -8(%rsp)                  # 4-byte Spill
	movl	%eax, -4(%rsp)                  # 4-byte Spill
	jge	.LBB0_2
.LBB0_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movl	-4(%rsp), %eax                  # 4-byte Reload
	movl	-8(%rsp), %ecx                  # 4-byte Reload
	movl	-16(%rsp), %edx                 # 4-byte Reload
	movl	-12(%rsp), %esi                 # 4-byte Reload
	addl	%esi, %eax
	addl	$1, %ecx
	cmpl	%edx, %ecx
	movl	%ecx, -8(%rsp)                  # 4-byte Spill
	movl	%eax, -4(%rsp)                  # 4-byte Spill
	jl	.LBB0_1
.LBB0_2:                                # %while.end.1
	movl	-4(%rsp), %eax                  # 4-byte Reload
	retq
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
	movl	%edi, 8(%rsp)                   # 4-byte Spill
	movl	$7, 32(%rsp)
	leaq	24(%rsp), %rax
	movq	%rax, (%rsp)                    # 8-byte Spill
	callq	read@PLT
	movl	8(%rsp), %edi                   # 4-byte Reload
	movl	%eax, 24(%rsp)
	movl	32(%rsp), %eax
	movl	%eax, 12(%rsp)                  # 4-byte Spill
	xorl	%eax, %eax
	cmpl	%edi, %eax
	movl	%eax, %ecx
	movl	%ecx, 16(%rsp)                  # 4-byte Spill
	movl	%eax, 20(%rsp)                  # 4-byte Spill
	jge	.LBB1_2
.LBB1_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movl	20(%rsp), %eax                  # 4-byte Reload
	movl	16(%rsp), %ecx                  # 4-byte Reload
	movl	8(%rsp), %edx                   # 4-byte Reload
	movl	12(%rsp), %esi                  # 4-byte Reload
	movq	(%rsp), %rdi                    # 8-byte Reload
	movl	(%rdi), %r8d
	addl	$1, %r8d
	movl	%r8d, (%rdi)
	addl	%esi, %eax
	addl	$1, %ecx
	cmpl	%edx, %ecx
	movl	%ecx, 16(%rsp)                  # 4-byte Spill
	movl	%eax, 20(%rsp)                  # 4-byte Spill
	jl	.LBB1_1
.LBB1_2:                                # %while.end.1
	movq	(%rsp), %rcx                    # 8-byte Reload
	movl	20(%rsp), %eax                  # 4-byte Reload
	addl	(%rcx), %eax
	addq	$40, %rsp
	.cfi_def_cfa_offset 8
	retq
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
	movl	%edi, -28(%rsp)                 # 4-byte Spill
	leaq	-8(%rsp), %rax
	movq	%rax, -24(%rsp)                 # 8-byte Spill
	movl	$9, -8(%rsp)
	movl	$3, -4(%rsp)
	xorl	%eax, %eax
	cmpl	%edi, %eax
	movl	%eax, %ecx
	movl	%ecx, -16(%rsp)                 # 4-byte Spill
	movl	%eax, -12(%rsp)                 # 4-byte Spill
	jge	.LBB2_2
.LBB2_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movl	-12(%rsp), %eax                 # 4-byte Reload
	movl	-16(%rsp), %ecx                 # 4-byte Reload
	movl	-28(%rsp), %edx                 # 4-byte Reload
	movq	-24(%rsp), %rsi                 # 8-byte Reload
	movl	%ecx, %edi
	shrl	$31, %edi
	movl	%ecx, %r8d
	addl	%edi, %r8d
	andl	$-2, %r8d
	movl	%ecx, %edi
	subl	%r8d, %edi
	movslq	%edi, %r8
	movl	-8(%rsp,%r8,4), %r8d
	movslq	%edi, %r9
	addl	$1, %r8d
	movslq	%edi, %rdi
	movl	%r8d, -8(%rsp,%rdi,4)
	addl	(%rsi), %eax
	addl	$1, %ecx
	cmpl	%edx, %ecx
	movl	%ecx, -16(%rsp)                 # 4-byte Spill
	movl	%eax, -12(%rsp)                 # 4-byte Spill
	jl	.LBB2_1
.LBB2_2:                                # %while.end.1
	movl	-12(%rsp), %eax                 # 4-byte Reload
	retq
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
	movl	%edi, 12(%rsp)                  # 4-byte Spill
	leaq	32(%rsp), %rax
	movq	%rax, 16(%rsp)                  # 8-byte Spill
	movl	$7, 32(%rsp)
	xorl	%eax, %eax
	cmpl	%edi, %eax
	movl	%eax, %ecx
	movl	%ecx, 24(%rsp)                  # 4-byte Spill
	movl	%eax, 28(%rsp)                  # 4-byte Spill
	jge	.LBB4_2
.LBB4_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movl	28(%rsp), %eax                  # 4-byte Reload
	movl	24(%rsp), %edx                  # 4-byte Reload
	movq	16(%rsp), %rcx                  # 8-byte Reload
	movl	%edx, 4(%rsp)                   # 4-byte Spill
	addl	(%rcx), %eax
	movl	%eax, 8(%rsp)                   # 4-byte Spill
	movl	$1, %edi
	callq	spl.fn.observe@PLT
	movl	4(%rsp), %ecx                   # 4-byte Reload
	movl	12(%rsp), %edx                  # 4-byte Reload
                                        # kill: def $esi killed $eax
	movl	8(%rsp), %eax                   # 4-byte Reload
	addl	$1, %ecx
	cmpl	%edx, %ecx
	movl	%ecx, 24(%rsp)                  # 4-byte Spill
	movl	%eax, 28(%rsp)                  # 4-byte Spill
	jl	.LBB4_1
.LBB4_2:                                # %while.end.1
	movl	28(%rsp), %eax                  # 4-byte Reload
	addq	$40, %rsp
	.cfi_def_cfa_offset 8
	retq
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
	movl	$2, %edi
	xorl	%esi, %esi
	callq	spl.fn.readonly@PLT
	movl	%eax, %edi
	callq	write@PLT
	movl	4(%rsp), %esi                   # 4-byte Reload
	movl	$2, %edi
	callq	spl.fn.readonly@PLT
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
	.addrsig_sym spl.fn.readonly
	.addrsig_sym spl.fn.independent
	.addrsig_sym spl.fn.aliasing
	.addrsig_sym spl.fn.observe
	.addrsig_sym spl.fn.call_barrier
	.addrsig_sym spl.global.data
