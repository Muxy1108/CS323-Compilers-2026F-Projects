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
	movq	%rdi, -32(%rsp)                 # 8-byte Spill
	movq	%rsi, -24(%rsp)                 # 8-byte Spill
	movl	%edx, -16(%rsp)                 # 4-byte Spill
	movl	%ecx, -12(%rsp)                 # 4-byte Spill
	movl	$0, -4(%rsp)
	xorl	%eax, %eax
	cmpl	%edx, %eax
	movl	%eax, -8(%rsp)                  # 4-byte Spill
	jge	.LBB2_5
.LBB2_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movq	-32(%rsp), %rcx                 # 8-byte Reload
	movl	-12(%rsp), %edi                 # 4-byte Reload
	movl	-8(%rsp), %eax                  # 4-byte Reload
	movl	%eax, -48(%rsp)                 # 4-byte Spill
	movl	-4(%rsp), %eax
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
	movl	%esi, -44(%rsp)                 # 4-byte Spill
	movslq	%edx, %r8
	shlq	$2, %r8
	movq	%rcx, %rsi
	addq	%r8, %rsi
	movq	%rsi, -40(%rsp)                 # 8-byte Spill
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
	movq	-32(%rsp), %rax                 # 8-byte Reload
	movl	-44(%rsp), %ecx                 # 4-byte Reload
	movl	-12(%rsp), %esi                 # 4-byte Reload
	movl	-4(%rsp), %edx
	subl	%esi, %edx
	movslq	%ecx, %rcx
	movl	%edx, (%rax,%rcx,4)
	jmp	.LBB2_4
.LBB2_3:                                # %if.else.4
                                        #   in Loop: Header=BB2_1 Depth=1
	movq	-32(%rsp), %rax                 # 8-byte Reload
	movl	-44(%rsp), %ecx                 # 4-byte Reload
	movl	-12(%rsp), %esi                 # 4-byte Reload
	movl	-4(%rsp), %edx
	shll	%esi
	addl	%esi, %edx
	movslq	%ecx, %rcx
	movl	%edx, (%rax,%rcx,4)
.LBB2_4:                                # %if.end.3
                                        #   in Loop: Header=BB2_1 Depth=1
	movl	-16(%rsp), %edx                 # 4-byte Reload
	movq	-40(%rsp), %rcx                 # 8-byte Reload
	movq	-24(%rsp), %rsi                 # 8-byte Reload
	movl	-44(%rsp), %edi                 # 4-byte Reload
	movl	-48(%rsp), %eax                 # 4-byte Reload
	movq	-32(%rsp), %r8                  # 8-byte Reload
	movl	(%rcx), %r9d
	movslq	%edi, %r10
	addl	(%r8,%r10,4), %r9d
	movslq	%edi, %r8
	movl	%r9d, (%rsi,%r8,4)
	addl	(%rcx), %eax
	movslq	%edi, %rdi
	addl	(%rsi,%rdi,4), %eax
	movl	%eax, (%rcx)
	addl	(%rcx), %eax
	movl	-4(%rsp), %ecx
	addl	$1, %ecx
	movl	%ecx, -4(%rsp)
	cmpl	%edx, %ecx
	movl	%eax, -8(%rsp)                  # 4-byte Spill
	jl	.LBB2_1
.LBB2_5:                                # %while.end.1
	movl	-8(%rsp), %eax                  # 4-byte Reload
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
	subq	$24, %rsp
	.cfi_def_cfa_offset 32
	callq	read@PLT
	movl	%eax, 8(%rsp)                   # 4-byte Spill
	callq	read@PLT
	movl	8(%rsp), %ecx                   # 4-byte Reload
	movl	%eax, 12(%rsp)                  # 4-byte Spill
	xorl	%eax, %eax
	cmpl	%ecx, %eax
	movl	%eax, %ecx
	movl	%ecx, 16(%rsp)                  # 4-byte Spill
	movl	%eax, 20(%rsp)                  # 4-byte Spill
	jge	.LBB3_2
.LBB3_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movl	20(%rsp), %r11d                 # 4-byte Reload
	movl	16(%rsp), %ecx                  # 4-byte Reload
	movl	8(%rsp), %edx                   # 4-byte Reload
	movslq	%r11d, %rax
	movl	$2151686161, %esi               # imm = 0x80402011
	imulq	%rsi, %rax
	sarq	$40, %rax
                                        # kill: def $eax killed $eax killed $rax
	movl	%r11d, %esi
	sarl	$31, %esi
	subl	%esi, %eax
	movl	%eax, %esi
	shll	$9, %esi
	subl	%esi, %eax
	movl	%r11d, %edi
	addl	%eax, %edi
	movslq	%edi, %r8
	movq	spl.global.a@GOTPCREL(%rip), %r9
	movl	%r11d, %eax
	incl	%eax
	movl	%eax, 4(%r9,%r8,8)
	movl	%r11d, (%r9,%r8,8)
	movq	spl.global.b@GOTPCREL(%rip), %rsi
	movl	(%r9,%r8,8), %r9d
                                        # implicit-def: $r10
	movl	%r11d, %r10d
	leal	(%r10,%r10,2), %r10d
	movl	%r10d, 4(%rsi,%r8,8)
	movl	%r9d, (%rsi,%r8,8)
	movq	spl.global.b@GOTPCREL(%rip), %rsi
	movslq	%edi, %r8
	addl	(%rsi,%r8,8), %ecx
	movq	spl.global.a@GOTPCREL(%rip), %rsi
	movslq	%edi, %rdi
	addl	4(%rsi,%rdi,8), %ecx
	cmpl	%edx, %eax
	movl	%ecx, 16(%rsp)                  # 4-byte Spill
	movl	%eax, 20(%rsp)                  # 4-byte Spill
	jl	.LBB3_1
.LBB3_2:                                # %while.end.1
	movl	12(%rsp), %eax                  # 4-byte Reload
	movl	16(%rsp), %ecx                  # 4-byte Reload
	movl	%ecx, 4(%rsp)                   # 4-byte Spill
	cmpl	$0, %eax
	jne	.LBB3_4
# %bb.3:                                # %if.then.2
	movl	4(%rsp), %ecx                   # 4-byte Reload
	movl	8(%rsp), %edx                   # 4-byte Reload
	movq	spl.global.g@GOTPCREL(%rip), %rsi
	movq	%rsi, %rdi
	callq	spl.fn.worker@PLT
	movl	%eax, %ecx
	movl	4(%rsp), %eax                   # 4-byte Reload
	addl	%ecx, %eax
	movl	%eax, (%rsp)                    # 4-byte Spill
	jmp	.LBB3_5
.LBB3_4:                                # %if.else.4
	movl	4(%rsp), %ecx                   # 4-byte Reload
	movl	8(%rsp), %edx                   # 4-byte Reload
	movq	spl.global.g@GOTPCREL(%rip), %rsi
	addq	$4, %rsi
	movq	spl.global.g@GOTPCREL(%rip), %rdi
	callq	spl.fn.worker@PLT
	movl	%eax, %ecx
	movl	4(%rsp), %eax                   # 4-byte Reload
	addl	%ecx, %eax
	movl	%eax, (%rsp)                    # 4-byte Spill
.LBB3_5:                                # %if.end.3
	movl	(%rsp), %edi                    # 4-byte Reload
	callq	write@PLT
	movq	spl.global.g@GOTPCREL(%rip), %rax
	movl	(%rax), %edi
	callq	write@PLT
	movq	spl.global.g@GOTPCREL(%rip), %rax
	movl	2044(%rax), %edi
	callq	write@PLT
	xorl	%eax, %eax
	addq	$24, %rsp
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
	.addrsig_sym spl.fn.worker
	.addrsig_sym spl.global.a
	.addrsig_sym spl.global.b
	.addrsig_sym spl.global.g
