	.text
	.file	"symbolic_calls.spl.ll"
	.globl	spl.fn.pair                     # -- Begin function spl.fn.pair
	.p2align	4, 0x90
	.type	spl.fn.pair,@function
spl.fn.pair:                            # @spl.fn.pair
	.cfi_startproc
# %bb.0:                                # %entry
	movl	%esi, %edx
	movl	%edi, %eax
	retq
.Lfunc_end0:
	.size	spl.fn.pair, .Lfunc_end0-spl.fn.pair
	.cfi_endproc
                                        # -- End function
	.globl	spl.fn.mutate                   # -- Begin function spl.fn.mutate
	.p2align	4, 0x90
	.type	spl.fn.mutate,@function
spl.fn.mutate:                          # @spl.fn.mutate
	.cfi_startproc
# %bb.0:                                # %entry
	movl	%edx, %eax
	movslq	%esi, %rcx
	movl	%eax, (%rdi,%rcx,4)
	retq
.Lfunc_end1:
	.size	spl.fn.mutate, .Lfunc_end1-spl.fn.mutate
	.cfi_endproc
                                        # -- End function
	.globl	spl.fn.worker                   # -- Begin function spl.fn.worker
	.p2align	4, 0x90
	.type	spl.fn.worker,@function
spl.fn.worker:                          # @spl.fn.worker
	.cfi_startproc
# %bb.0:                                # %entry
	subq	$56, %rsp
	.cfi_def_cfa_offset 64
	movq	%rdi, 24(%rsp)                  # 8-byte Spill
	movq	%rsi, 32(%rsp)                  # 8-byte Spill
	movl	%edx, 40(%rsp)                  # 4-byte Spill
	movl	%ecx, 44(%rsp)                  # 4-byte Spill
	movl	$0, 52(%rsp)
	xorl	%eax, %eax
	cmpl	%edx, %eax
	movl	%eax, 48(%rsp)                  # 4-byte Spill
	jge	.LBB2_5
.LBB2_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movq	24(%rsp), %rcx                  # 8-byte Reload
	movl	44(%rsp), %edi                  # 4-byte Reload
	movl	48(%rsp), %eax                  # 4-byte Reload
	movl	%eax, 4(%rsp)                   # 4-byte Spill
	movl	52(%rsp), %eax
	imull	$13, %eax, %edx
	movslq	%edx, %rsi
	movabsq	$2151686161, %r8                # imm = 0x80402011
	imulq	%r8, %rsi
	sarq	$40, %rsi
                                        # kill: def $esi killed $esi killed $rsi
	movl	%edx, %r8d
	sarl	$31, %r8d
	subl	%r8d, %esi
	imull	$511, %esi, %esi                # imm = 0x1FF
	subl	%esi, %edx
	movl	%edx, 8(%rsp)                   # 4-byte Spill
	movl	%edx, %esi
	addl	$7, %esi
	movslq	%esi, %r8
	movabsq	$2151686161, %r9                # imm = 0x80402011
	imulq	%r9, %r8
	sarq	$40, %r8
                                        # kill: def $r8d killed $r8d killed $r8
	movl	%esi, %r9d
	sarl	$31, %r9d
	subl	%r9d, %r8d
	imull	$511, %r8d, %r8d                # imm = 0x1FF
	subl	%r8d, %esi
	movl	%esi, 12(%rsp)                  # 4-byte Spill
	movslq	%edx, %r8
	shlq	$2, %r8
	movq	%rcx, %rsi
	addq	%r8, %rsi
	movq	%rsi, 16(%rsp)                  # 8-byte Spill
	movl	%eax, %esi
	addl	%edi, %esi
	movslq	%edx, %rdx
	movl	%esi, (%rcx,%rdx,4)
	movl	%eax, %edx
	shrl	$31, %edx
	movl	%eax, %ecx
	addl	%edx, %ecx
	andl	$-2, %ecx
	subl	%ecx, %eax
	cmpl	$0, %eax
	jne	.LBB2_3
# %bb.2:                                # %if.then.2
                                        #   in Loop: Header=BB2_1 Depth=1
	movq	24(%rsp), %rax                  # 8-byte Reload
	movl	12(%rsp), %ecx                  # 4-byte Reload
	movl	44(%rsp), %esi                  # 4-byte Reload
	movl	52(%rsp), %edx
	subl	%esi, %edx
	movslq	%ecx, %rcx
	movl	%edx, (%rax,%rcx,4)
	jmp	.LBB2_4
.LBB2_3:                                # %if.else.4
                                        #   in Loop: Header=BB2_1 Depth=1
	movq	24(%rsp), %rax                  # 8-byte Reload
	movl	12(%rsp), %ecx                  # 4-byte Reload
	movl	44(%rsp), %esi                  # 4-byte Reload
	movl	52(%rsp), %edx
	shll	%esi
	addl	%esi, %edx
	movslq	%ecx, %rcx
	movl	%edx, (%rax,%rcx,4)
.LBB2_4:                                # %if.end.3
                                        #   in Loop: Header=BB2_1 Depth=1
	movq	16(%rsp), %r8                   # 8-byte Reload
	movl	8(%rsp), %esi                   # 4-byte Reload
	movq	24(%rsp), %rdi                  # 8-byte Reload
	movq	32(%rsp), %rax                  # 8-byte Reload
	movl	12(%rsp), %ecx                  # 4-byte Reload
	movl	4(%rsp), %edx                   # 4-byte Reload
	movl	(%r8), %r10d
	movslq	%ecx, %r9
	addl	(%rdi,%r9,4), %r10d
	movslq	%ecx, %r9
	movl	%r10d, (%rax,%r9,4)
	addl	(%r8), %edx
	movslq	%ecx, %rcx
	addl	(%rax,%rcx,4), %edx
	movl	%edx, (%rsp)                    # 4-byte Spill
	callq	spl.fn.mutate@PLT
	movq	16(%rsp), %rcx                  # 8-byte Reload
	movl	40(%rsp), %edx                  # 4-byte Reload
                                        # kill: def $esi killed $eax
	movl	(%rsp), %eax                    # 4-byte Reload
	addl	(%rcx), %eax
	movl	52(%rsp), %ecx
	addl	$1, %ecx
	movl	%ecx, 52(%rsp)
	cmpl	%edx, %ecx
	movl	%eax, 48(%rsp)                  # 4-byte Spill
	jl	.LBB2_1
.LBB2_5:                                # %while.end.1
	movl	48(%rsp), %eax                  # 4-byte Reload
	addq	$56, %rsp
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end2:
	.size	spl.fn.worker, .Lfunc_end2-spl.fn.worker
	.cfi_endproc
                                        # -- End function
	.globl	main0                           # -- Begin function main0
	.p2align	4, 0x90
	.type	main0,@function
main0:                                  # @main0
	.cfi_startproc
# %bb.0:                                # %entry
	subq	$72, %rsp
	.cfi_def_cfa_offset 80
	callq	read@PLT
	movl	%eax, 56(%rsp)                  # 4-byte Spill
	callq	read@PLT
	movl	56(%rsp), %ecx                  # 4-byte Reload
	movl	%eax, 60(%rsp)                  # 4-byte Spill
	xorl	%eax, %eax
	cmpl	%ecx, %eax
	movl	%eax, %ecx
	movl	%ecx, 64(%rsp)                  # 4-byte Spill
	movl	%eax, 68(%rsp)                  # 4-byte Spill
	jge	.LBB3_2
.LBB3_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movl	68(%rsp), %edi                  # 4-byte Reload
	movl	64(%rsp), %eax                  # 4-byte Reload
	movl	%edi, 12(%rsp)                  # 4-byte Spill
	movl	%eax, 44(%rsp)                  # 4-byte Spill
	movslq	%edi, %rax
	movl	$2151686161, %ecx               # imm = 0x80402011
	imulq	%rcx, %rax
	sarq	$40, %rax
	movl	%eax, %ecx
	movl	%edi, %eax
	sarl	$31, %eax
	subl	%eax, %ecx
	movl	%ecx, %eax
	shll	$9, %eax
	subl	%eax, %ecx
	movl	%edi, %eax
	addl	%ecx, %eax
	movl	%eax, 48(%rsp)                  # 4-byte Spill
	cltq
	movq	%rax, 24(%rsp)                  # 8-byte Spill
	movq	spl.global.a@GOTPCREL(%rip), %rax
	movq	%rax, 16(%rsp)                  # 8-byte Spill
	movl	%edi, %esi
	incl	%esi
	movl	%esi, 52(%rsp)                  # 4-byte Spill
	callq	spl.fn.pair@PLT
	movl	12(%rsp), %ecx                  # 4-byte Reload
	movl	%eax, %esi
	movq	16(%rsp), %rax                  # 8-byte Reload
	movl	%edx, %edi
	movq	24(%rsp), %rdx                  # 8-byte Reload
	movl	%edi, 4(%rax,%rdx,8)
	movl	%esi, (%rax,%rdx,8)
	movq	spl.global.b@GOTPCREL(%rip), %rsi
	movq	%rsi, 32(%rsp)                  # 8-byte Spill
	movl	(%rax,%rdx,8), %edi
                                        # implicit-def: $rax
	movl	%ecx, %eax
	leal	(%rax,%rax,2), %esi
	callq	spl.fn.pair@PLT
	movq	24(%rsp), %r8                   # 8-byte Reload
	movq	32(%rsp), %rsi                  # 8-byte Reload
	movl	44(%rsp), %ecx                  # 4-byte Reload
	movl	48(%rsp), %edi                  # 4-byte Reload
	movl	%eax, %r9d
	movl	52(%rsp), %eax                  # 4-byte Reload
	movl	%edx, %r10d
	movl	56(%rsp), %edx                  # 4-byte Reload
	movl	%r10d, 4(%rsi,%r8,8)
	movl	%r9d, (%rsi,%r8,8)
	movq	spl.global.b@GOTPCREL(%rip), %rsi
	movslq	%edi, %r8
	addl	(%rsi,%r8,8), %ecx
	movq	spl.global.a@GOTPCREL(%rip), %rsi
	movslq	%edi, %rdi
	addl	4(%rsi,%rdi,8), %ecx
	cmpl	%edx, %eax
	movl	%ecx, 64(%rsp)                  # 4-byte Spill
	movl	%eax, 68(%rsp)                  # 4-byte Spill
	jl	.LBB3_1
.LBB3_2:                                # %while.end.1
	movl	60(%rsp), %eax                  # 4-byte Reload
	movl	64(%rsp), %ecx                  # 4-byte Reload
	movl	%ecx, 8(%rsp)                   # 4-byte Spill
	cmpl	$0, %eax
	jne	.LBB3_4
# %bb.3:                                # %if.then.2
	movl	8(%rsp), %ecx                   # 4-byte Reload
	movl	56(%rsp), %edx                  # 4-byte Reload
	movq	spl.global.g@GOTPCREL(%rip), %rsi
	movq	%rsi, %rdi
	callq	spl.fn.worker@PLT
	movl	%eax, %ecx
	movl	8(%rsp), %eax                   # 4-byte Reload
	addl	%ecx, %eax
	movl	%eax, 4(%rsp)                   # 4-byte Spill
	jmp	.LBB3_5
.LBB3_4:                                # %if.else.4
	movl	8(%rsp), %ecx                   # 4-byte Reload
	movl	56(%rsp), %edx                  # 4-byte Reload
	movq	spl.global.g@GOTPCREL(%rip), %rsi
	addq	$4, %rsi
	movq	spl.global.g@GOTPCREL(%rip), %rdi
	callq	spl.fn.worker@PLT
	movl	%eax, %ecx
	movl	8(%rsp), %eax                   # 4-byte Reload
	addl	%ecx, %eax
	movl	%eax, 4(%rsp)                   # 4-byte Spill
.LBB3_5:                                # %if.end.3
	movl	4(%rsp), %edi                   # 4-byte Reload
	callq	write@PLT
	movq	spl.global.g@GOTPCREL(%rip), %rax
	movl	(%rax), %edi
	callq	write@PLT
	movq	spl.global.g@GOTPCREL(%rip), %rax
	movl	2044(%rax), %edi
	callq	write@PLT
	xorl	%eax, %eax
	addq	$72, %rsp
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end3:
	.size	main0, .Lfunc_end3-main0
	.cfi_endproc
                                        # -- End function
	.type	spl.global.a,@object            # @spl.global.a
	.bss
	.globl	spl.global.a
	.p2align	4, 0x0
spl.global.a:
	.zero	4096
	.size	spl.global.a, 4096

	.type	spl.global.b,@object            # @spl.global.b
	.globl	spl.global.b
	.p2align	4, 0x0
spl.global.b:
	.zero	4096
	.size	spl.global.b, 4096

	.type	spl.global.g,@object            # @spl.global.g
	.globl	spl.global.g
	.p2align	4, 0x0
spl.global.g:
	.zero	2052
	.size	spl.global.g, 2052

	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
	.addrsig_sym spl.fn.pair
	.addrsig_sym spl.fn.mutate
	.addrsig_sym spl.fn.worker
	.addrsig_sym spl.global.a
	.addrsig_sym spl.global.b
	.addrsig_sym spl.global.g
