	.text
	.file	"streams.spl.ll"
	.globl	main0                           # -- Begin function main0
	.p2align	4, 0x90
	.type	main0,@function
main0:                                  # @main0
	.cfi_startproc
# %bb.0:                                # %entry
	pushq	%r14
	.cfi_def_cfa_offset 16
	pushq	%rbx
	.cfi_def_cfa_offset 24
	subq	$152, %rsp
	.cfi_def_cfa_offset 176
	.cfi_offset %rbx, -24
	.cfi_offset %r14, -16
	callq	read@PLT
	movl	%eax, 96(%rsp)                  # 4-byte Spill
	callq	read@PLT
	movl	%eax, 100(%rsp)                 # 4-byte Spill
	movq	spl.global.a@GOTPCREL(%rip), %rsi
	movq	%rsi, %rax
	addq	$16384, %rax                    # imm = 0x4000
	movq	%rax, 104(%rsp)                 # 8-byte Spill
	movq	spl.global.b@GOTPCREL(%rip), %rdx
	movq	spl.global.c@GOTPCREL(%rip), %rcx
	movq	spl.global.d@GOTPCREL(%rip), %rax
	xorl	%edi, %edi
	movl	%edi, 116(%rsp)                 # 4-byte Spill
	movq	%rsi, 120(%rsp)                 # 8-byte Spill
	movq	%rdx, 128(%rsp)                 # 8-byte Spill
	movq	%rcx, 136(%rsp)                 # 8-byte Spill
	movq	%rax, 144(%rsp)                 # 8-byte Spill
.LBB0_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movq	144(%rsp), %rax                 # 8-byte Reload
	movq	136(%rsp), %rcx                 # 8-byte Reload
	movq	128(%rsp), %rdx                 # 8-byte Reload
	movq	120(%rsp), %rsi                 # 8-byte Reload
	movl	116(%rsp), %r10d                # 4-byte Reload
	movq	104(%rsp), %r8                  # 8-byte Reload
	movl	100(%rsp), %r9d                 # 4-byte Reload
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
	movl	%edi, 116(%rsp)                 # 4-byte Spill
	movq	%rsi, 120(%rsp)                 # 8-byte Spill
	movq	%rdx, 128(%rsp)                 # 8-byte Spill
	movq	%rcx, 136(%rsp)                 # 8-byte Spill
	movq	%rax, 144(%rsp)                 # 8-byte Spill
	jne	.LBB0_1
# %bb.2:                                # %while.end.1
	movl	96(%rsp), %edi                  # 4-byte Reload
	movl	100(%rsp), %ecx                 # 4-byte Reload
	movl	$1, %eax
	cmpl	%ecx, %eax
	setl	%al
	movb	%al, 75(%rsp)                   # 1-byte Spill
	xorl	%esi, %esi
	movl	$1, %edx
	movl	$2, %ecx
	movl	$3, %eax
	cmpl	%edi, %esi
	movl	%esi, %edi
	movl	%edi, 76(%rsp)                  # 4-byte Spill
	movl	%esi, 80(%rsp)                  # 4-byte Spill
	movl	%edx, 84(%rsp)                  # 4-byte Spill
	movl	%ecx, 88(%rsp)                  # 4-byte Spill
	movl	%eax, 92(%rsp)                  # 4-byte Spill
	jge	.LBB0_6
.LBB0_3:                                # %while.body.2
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_4 Depth 2
	movb	75(%rsp), %r8b                  # 1-byte Reload
	movl	76(%rsp), %edi                  # 4-byte Reload
	movl	80(%rsp), %esi                  # 4-byte Reload
	movl	84(%rsp), %edx                  # 4-byte Reload
	movl	88(%rsp), %ecx                  # 4-byte Reload
	movl	92(%rsp), %eax                  # 4-byte Reload
	movl	%edi, 32(%rsp)                  # 4-byte Spill
	movl	$1, %edi
	testb	$1, %r8b
	movl	%edi, 36(%rsp)                  # 4-byte Spill
	movl	%esi, %edi
	movl	%edi, 40(%rsp)                  # 4-byte Spill
	movl	%edx, %edi
	movl	%edi, 44(%rsp)                  # 4-byte Spill
	movl	%ecx, %edi
	movl	%edi, 48(%rsp)                  # 4-byte Spill
	movl	%eax, %edi
	movl	%edi, 52(%rsp)                  # 4-byte Spill
	movl	%esi, 56(%rsp)                  # 4-byte Spill
	movl	%edx, 60(%rsp)                  # 4-byte Spill
	movl	%ecx, 64(%rsp)                  # 4-byte Spill
	movl	%eax, 68(%rsp)                  # 4-byte Spill
	jne	.LBB0_4
	jmp	.LBB0_5
.LBB0_4:                                # %while.body.4
                                        #   Parent Loop BB0_3 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movl	100(%rsp), %ecx                 # 4-byte Reload
	movl	36(%rsp), %eax                  # 4-byte Reload
	movl	40(%rsp), %edx                  # 4-byte Reload
	movl	44(%rsp), %esi                  # 4-byte Reload
	movl	48(%rsp), %edi                  # 4-byte Reload
	movl	52(%rsp), %r8d                  # 4-byte Reload
	movl	%r8d, 8(%rsp)                   # 4-byte Spill
	movl	%edi, 12(%rsp)                  # 4-byte Spill
	movl	%esi, 16(%rsp)                  # 4-byte Spill
	movl	%edx, 20(%rsp)                  # 4-byte Spill
	movl	%eax, 24(%rsp)                  # 4-byte Spill
	addl	$1, %eax
	movl	%eax, 28(%rsp)                  # 4-byte Spill
	cmpl	%ecx, %eax
	jl	.LBB0_7
	jmp	.LBB0_8
.LBB0_5:                                # %while.end.5
                                        #   in Loop: Header=BB0_3 Depth=1
	movl	96(%rsp), %r8d                  # 4-byte Reload
	movl	32(%rsp), %edi                  # 4-byte Reload
	movl	56(%rsp), %esi                  # 4-byte Reload
	movl	60(%rsp), %edx                  # 4-byte Reload
	movl	64(%rsp), %ecx                  # 4-byte Reload
	movl	68(%rsp), %eax                  # 4-byte Reload
	addl	$1, %edi
	cmpl	%r8d, %edi
	movl	%edi, 76(%rsp)                  # 4-byte Spill
	movl	%esi, 80(%rsp)                  # 4-byte Spill
	movl	%edx, 84(%rsp)                  # 4-byte Spill
	movl	%ecx, 88(%rsp)                  # 4-byte Spill
	movl	%eax, 92(%rsp)                  # 4-byte Spill
	jl	.LBB0_3
.LBB0_6:                                # %while.end.3
	movl	80(%rsp), %edi                  # 4-byte Reload
	movl	84(%rsp), %edx                  # 4-byte Reload
	movl	88(%rsp), %ecx                  # 4-byte Reload
	movl	92(%rsp), %eax                  # 4-byte Reload
	addl	%edx, %edi
	addl	%ecx, %edi
	addl	%eax, %edi
	callq	write@PLT
                                        # kill: def $ecx killed $eax
	movl	100(%rsp), %eax                 # 4-byte Reload
	subl	$1, %eax
	movq	spl.global.a@GOTPCREL(%rip), %rcx
	movslq	%eax, %rdx
	movl	(%rcx,%rdx,4), %edi
	cltq
	callq	write@PLT
	xorl	%eax, %eax
	addq	$152, %rsp
	.cfi_def_cfa_offset 24
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%r14
	.cfi_def_cfa_offset 8
	retq
.LBB0_7:                                # %partial.94
                                        #   in Loop: Header=BB0_4 Depth=2
	.cfi_def_cfa_offset 176
	movl	28(%rsp), %edi                  # 4-byte Reload
	movl	32(%rsp), %r8d                  # 4-byte Reload
	movl	8(%rsp), %eax                   # 4-byte Reload
	movl	24(%rsp), %r10d                 # 4-byte Reload
	movl	12(%rsp), %ecx                  # 4-byte Reload
	movl	16(%rsp), %edx                  # 4-byte Reload
	movl	20(%rsp), %esi                  # 4-byte Reload
	movq	spl.global.a@GOTPCREL(%rip), %r9
	movslq	%r10d, %r11
	movl	(%r9,%r11,4), %r11d
	addl	%r11d, %esi
	movq	spl.global.b@GOTPCREL(%rip), %r9
	movslq	%r10d, %rbx
	movl	(%r9,%rbx,4), %r9d
	addl	%r9d, %esi
	movq	spl.global.c@GOTPCREL(%rip), %rbx
	movslq	%r10d, %r14
	imull	(%rbx,%r14,4), %r11d
	addl	%r11d, %edx
	imull	%r10d, %r9d
	addl	%r9d, %ecx
	movq	spl.global.d@GOTPCREL(%rip), %r9
	movslq	%r10d, %r10
	addl	(%r9,%r10,4), %eax
	addl	%r8d, %eax
	movq	spl.global.a@GOTPCREL(%rip), %r9
	movslq	%edi, %r10
	movl	(%r9,%r10,4), %r10d
	addl	%r10d, %esi
	movq	spl.global.b@GOTPCREL(%rip), %r9
	movslq	%edi, %r11
	movl	(%r9,%r11,4), %r9d
	addl	%r9d, %esi
	movq	spl.global.c@GOTPCREL(%rip), %r11
	movslq	%edi, %rbx
	imull	(%r11,%rbx,4), %r10d
	addl	%r10d, %edx
	imull	%edi, %r9d
	addl	%r9d, %ecx
	movq	spl.global.d@GOTPCREL(%rip), %r9
	movslq	%edi, %r10
	addl	(%r9,%r10,4), %eax
	addl	%r8d, %eax
	addl	$1, %edi
	movl	%edi, 36(%rsp)                  # 4-byte Spill
	movl	%esi, 40(%rsp)                  # 4-byte Spill
	movl	%edx, 44(%rsp)                  # 4-byte Spill
	movl	%ecx, 48(%rsp)                  # 4-byte Spill
	movl	%eax, 52(%rsp)                  # 4-byte Spill
	jmp	.LBB0_4
.LBB0_8:                                # %partial.95
                                        #   in Loop: Header=BB0_3 Depth=1
	movl	8(%rsp), %eax                   # 4-byte Reload
	movl	12(%rsp), %ecx                  # 4-byte Reload
	movl	16(%rsp), %edx                  # 4-byte Reload
	movl	20(%rsp), %esi                  # 4-byte Reload
	movl	24(%rsp), %edi                  # 4-byte Reload
	movl	100(%rsp), %r8d                 # 4-byte Reload
	cmpl	%r8d, %edi
	movl	%esi, 56(%rsp)                  # 4-byte Spill
	movl	%edx, 60(%rsp)                  # 4-byte Spill
	movl	%ecx, 64(%rsp)                  # 4-byte Spill
	movl	%eax, 68(%rsp)                  # 4-byte Spill
	jge	.LBB0_5
# %bb.9:                                # %partial.96
                                        #   in Loop: Header=BB0_3 Depth=1
	movl	32(%rsp), %edi                  # 4-byte Reload
	movl	8(%rsp), %eax                   # 4-byte Reload
	movl	24(%rsp), %r9d                  # 4-byte Reload
	movl	12(%rsp), %ecx                  # 4-byte Reload
	movl	16(%rsp), %edx                  # 4-byte Reload
	movl	20(%rsp), %esi                  # 4-byte Reload
	movq	spl.global.a@GOTPCREL(%rip), %r8
	movslq	%r9d, %r10
	movl	(%r8,%r10,4), %r10d
	addl	%r10d, %esi
	movq	spl.global.b@GOTPCREL(%rip), %r8
	movslq	%r9d, %r11
	movl	(%r8,%r11,4), %r8d
	addl	%r8d, %esi
	movq	spl.global.c@GOTPCREL(%rip), %r11
	movslq	%r9d, %rbx
	imull	(%r11,%rbx,4), %r10d
	addl	%r10d, %edx
	imull	%r9d, %r8d
	addl	%r8d, %ecx
	movq	spl.global.d@GOTPCREL(%rip), %r8
	movslq	%r9d, %r9
	addl	(%r8,%r9,4), %eax
	addl	%edi, %eax
	movl	%esi, 56(%rsp)                  # 4-byte Spill
	movl	%edx, 60(%rsp)                  # 4-byte Spill
	movl	%ecx, 64(%rsp)                  # 4-byte Spill
	movl	%eax, 68(%rsp)                  # 4-byte Spill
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
