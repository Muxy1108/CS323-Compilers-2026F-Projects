	.text
	.file	"v3-waw.spl.ll"
	.globl	main0                           # -- Begin function main0
	.p2align	4, 0x90
	.type	main0,@function
main0:                                  # @main0
	.cfi_startproc
# %bb.0:                                # %entry
	subq	$104, %rsp
	.cfi_def_cfa_offset 112
	callq	read@PLT
	movl	%eax, 48(%rsp)                  # 4-byte Spill
	callq	read@PLT
	movl	%eax, 52(%rsp)                  # 4-byte Spill
	movq	spl.global.a@GOTPCREL(%rip), %rsi
	movq	%rsi, %rax
	addq	$16384, %rax                    # imm = 0x4000
	movq	%rax, 56(%rsp)                  # 8-byte Spill
	movq	spl.global.b@GOTPCREL(%rip), %rdx
	movq	spl.global.c@GOTPCREL(%rip), %rcx
	movq	spl.global.d@GOTPCREL(%rip), %rax
	xorl	%edi, %edi
	movl	%edi, 68(%rsp)                  # 4-byte Spill
	movq	%rsi, 72(%rsp)                  # 8-byte Spill
	movq	%rdx, 80(%rsp)                  # 8-byte Spill
	movq	%rcx, 88(%rsp)                  # 8-byte Spill
	movq	%rax, 96(%rsp)                  # 8-byte Spill
.LBB0_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movq	96(%rsp), %rax                  # 8-byte Reload
	movq	88(%rsp), %rcx                  # 8-byte Reload
	movq	80(%rsp), %rdx                  # 8-byte Reload
	movq	72(%rsp), %rsi                  # 8-byte Reload
	movl	68(%rsp), %r10d                 # 4-byte Reload
	movq	56(%rsp), %r8                   # 8-byte Reload
	movl	52(%rsp), %r9d                  # 4-byte Reload
	movl	%r10d, (%rsi)
	movl	%r9d, %edi
	subl	%r10d, %edi
	movl	%edi, (%rdx)
	movl	%r10d, %edi
	addl	$1, %edi
	movl	%edi, (%rcx)
	addl	%r10d, %r9d
	movl	%r9d, (%rax)
	addq	$4, %rsi
	addq	$4, %rdx
	addq	$4, %rcx
	addq	$4, %rax
	cmpq	%r8, %rsi
	movl	%edi, 68(%rsp)                  # 4-byte Spill
	movq	%rsi, 72(%rsp)                  # 8-byte Spill
	movq	%rdx, 80(%rsp)                  # 8-byte Spill
	movq	%rcx, 88(%rsp)                  # 8-byte Spill
	movq	%rax, 96(%rsp)                  # 8-byte Spill
	jne	.LBB0_1
# %bb.2:                                # %while.end.1
	movl	48(%rsp), %ecx                  # 4-byte Reload
	movl	52(%rsp), %edx                  # 4-byte Reload
	movl	$1, %eax
	cmpl	%edx, %eax
	setl	%al
	movb	%al, 39(%rsp)                   # 1-byte Spill
	xorl	%eax, %eax
	cmpl	%ecx, %eax
	movl	%eax, %ecx
	movl	%ecx, 40(%rsp)                  # 4-byte Spill
	movl	%eax, 44(%rsp)                  # 4-byte Spill
	jge	.LBB0_6
.LBB0_3:                                # %while.body.2
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_4 Depth 2
	movb	39(%rsp), %dl                   # 1-byte Reload
	movl	40(%rsp), %ecx                  # 4-byte Reload
	movl	44(%rsp), %eax                  # 4-byte Reload
	movl	%ecx, 20(%rsp)                  # 4-byte Spill
	movl	$1, %ecx
	testb	$1, %dl
	movl	%ecx, 24(%rsp)                  # 4-byte Spill
	movl	%eax, %ecx
	movl	%ecx, 28(%rsp)                  # 4-byte Spill
	movl	%eax, 32(%rsp)                  # 4-byte Spill
	jne	.LBB0_4
	jmp	.LBB0_5
.LBB0_4:                                # %while.body.4
                                        #   Parent Loop BB0_3 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movl	52(%rsp), %ecx                  # 4-byte Reload
	movl	24(%rsp), %eax                  # 4-byte Reload
	movl	28(%rsp), %edx                  # 4-byte Reload
	movl	%edx, 8(%rsp)                   # 4-byte Spill
	movl	%eax, 12(%rsp)                  # 4-byte Spill
	addl	$1, %eax
	movl	%eax, 16(%rsp)                  # 4-byte Spill
	cmpl	%ecx, %eax
	jl	.LBB0_7
	jmp	.LBB0_8
.LBB0_5:                                # %while.end.5
                                        #   in Loop: Header=BB0_3 Depth=1
	movl	48(%rsp), %edx                  # 4-byte Reload
	movl	20(%rsp), %ecx                  # 4-byte Reload
	movl	32(%rsp), %eax                  # 4-byte Reload
	addl	$1, %ecx
	cmpl	%edx, %ecx
	movl	%ecx, 40(%rsp)                  # 4-byte Spill
	movl	%eax, 44(%rsp)                  # 4-byte Spill
	jl	.LBB0_3
.LBB0_6:                                # %while.end.3
	movl	44(%rsp), %edi                  # 4-byte Reload
	addl	$1, %edi
	addl	$2, %edi
	addl	$3, %edi
	callq	write@PLT
                                        # kill: def $ecx killed $eax
	movl	52(%rsp), %eax                  # 4-byte Reload
	subl	$1, %eax
	movq	spl.global.a@GOTPCREL(%rip), %rcx
	movslq	%eax, %rdx
	movl	(%rcx,%rdx,4), %edi
	cltq
	callq	write@PLT
	xorl	%eax, %eax
	addq	$104, %rsp
	.cfi_def_cfa_offset 8
	retq
.LBB0_7:                                # %partial.80
                                        #   in Loop: Header=BB0_4 Depth=2
	.cfi_def_cfa_offset 112
	movl	16(%rsp), %ecx                  # 4-byte Reload
	movl	20(%rsp), %edx                  # 4-byte Reload
	movl	12(%rsp), %esi                  # 4-byte Reload
	movl	8(%rsp), %eax                   # 4-byte Reload
	movq	spl.global.b@GOTPCREL(%rip), %rdi
	movslq	%esi, %r8
	movl	%esi, (%rdi,%r8,4)
	movl	%esi, %r9d
	addl	%edx, %r9d
	movq	spl.global.a@GOTPCREL(%rip), %rdi
	movslq	%esi, %r8
	movl	%r9d, (%rdi,%r8,4)
	addl	%esi, %eax
	movq	spl.global.b@GOTPCREL(%rip), %rsi
	movslq	%ecx, %rdi
	movl	%ecx, (%rsi,%rdi,4)
	movl	%ecx, %edi
	addl	%edx, %edi
	movq	spl.global.a@GOTPCREL(%rip), %rdx
	movslq	%ecx, %rsi
	movl	%edi, (%rdx,%rsi,4)
	addl	%ecx, %eax
	addl	$1, %ecx
	movl	%ecx, 24(%rsp)                  # 4-byte Spill
	movl	%eax, 28(%rsp)                  # 4-byte Spill
	jmp	.LBB0_4
.LBB0_8:                                # %partial.81
                                        #   in Loop: Header=BB0_3 Depth=1
	movl	8(%rsp), %eax                   # 4-byte Reload
	movl	12(%rsp), %ecx                  # 4-byte Reload
	movl	52(%rsp), %edx                  # 4-byte Reload
	cmpl	%edx, %ecx
	movl	%eax, 32(%rsp)                  # 4-byte Spill
	jge	.LBB0_5
# %bb.9:                                # %partial.82
                                        #   in Loop: Header=BB0_3 Depth=1
	movl	12(%rsp), %ecx                  # 4-byte Reload
	movl	8(%rsp), %eax                   # 4-byte Reload
	movl	20(%rsp), %edx                  # 4-byte Reload
	movq	spl.global.b@GOTPCREL(%rip), %rsi
	movslq	%ecx, %rdi
	movl	%ecx, (%rsi,%rdi,4)
	movl	%ecx, %edi
	addl	%edx, %edi
	movq	spl.global.a@GOTPCREL(%rip), %rdx
	movslq	%ecx, %rsi
	movl	%edi, (%rdx,%rsi,4)
	addl	%ecx, %eax
	movl	%eax, 32(%rsp)                  # 4-byte Spill
	jmp	.LBB0_5
.Lfunc_end0:
	.size	main0, .Lfunc_end0-main0
	.cfi_endproc
                                        # -- End function
	.type	spl.global.a,@object            # @spl.global.a
	.bss
	.globl	spl.global.a
	.p2align	4, 0x0
spl.global.a:
	.zero	49200
	.size	spl.global.a, 49200

	.type	spl.global.b,@object            # @spl.global.b
	.globl	spl.global.b
	.p2align	4, 0x0
spl.global.b:
	.zero	16384
	.size	spl.global.b, 16384

	.type	spl.global.c,@object            # @spl.global.c
	.globl	spl.global.c
	.p2align	4, 0x0
spl.global.c:
	.zero	16384
	.size	spl.global.c, 16384

	.type	spl.global.d,@object            # @spl.global.d
	.globl	spl.global.d
	.p2align	4, 0x0
spl.global.d:
	.zero	16384
	.size	spl.global.d, 16384

	.type	spl.global.cube,@object         # @spl.global.cube
	.globl	spl.global.cube
	.p2align	4, 0x0
spl.global.cube:
	.zero	524288
	.size	spl.global.cube, 524288

	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
	.addrsig_sym spl.global.a
	.addrsig_sym spl.global.b
	.addrsig_sym spl.global.c
	.addrsig_sym spl.global.d
