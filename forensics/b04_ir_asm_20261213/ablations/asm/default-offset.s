	.text
	.file	"default-offset.ll"
	.globl	main0                           # -- Begin function main0
	.p2align	4, 0x90
	.type	main0,@function
main0:                                  # @main0
	.cfi_startproc
# %bb.0:                                # %entry
	subq	$136, %rsp
	.cfi_def_cfa_offset 144
	callq	read@PLT
	movl	%eax, 72(%rsp)                  # 4-byte Spill
	callq	read@PLT
	movl	%eax, 76(%rsp)                  # 4-byte Spill
	movq	spl.global.a@GOTPCREL(%rip), %rsi
	movq	%rsi, 80(%rsp)                  # 8-byte Spill
	movq	%rsi, %rax
	addq	$16384, %rax                    # imm = 0x4000
	movq	%rax, 88(%rsp)                  # 8-byte Spill
	movq	spl.global.b@GOTPCREL(%rip), %rdx
	movq	spl.global.c@GOTPCREL(%rip), %rcx
	movq	spl.global.d@GOTPCREL(%rip), %rax
	xorl	%edi, %edi
	movl	%edi, 100(%rsp)                 # 4-byte Spill
	movq	%rsi, 104(%rsp)                 # 8-byte Spill
	movq	%rdx, 112(%rsp)                 # 8-byte Spill
	movq	%rcx, 120(%rsp)                 # 8-byte Spill
	movq	%rax, 128(%rsp)                 # 8-byte Spill
.LBB0_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movq	128(%rsp), %rax                 # 8-byte Reload
	movq	120(%rsp), %rcx                 # 8-byte Reload
	movq	112(%rsp), %rdx                 # 8-byte Reload
	movq	104(%rsp), %rsi                 # 8-byte Reload
	movl	100(%rsp), %r10d                # 4-byte Reload
	movq	88(%rsp), %r8                   # 8-byte Reload
	movl	76(%rsp), %r9d                  # 4-byte Reload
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
	movl	%edi, 100(%rsp)                 # 4-byte Spill
	movq	%rsi, 104(%rsp)                 # 8-byte Spill
	movq	%rdx, 112(%rsp)                 # 8-byte Spill
	movq	%rcx, 120(%rsp)                 # 8-byte Spill
	movq	%rax, 128(%rsp)                 # 8-byte Spill
	jne	.LBB0_1
# %bb.2:                                # %while.end.1
	movl	72(%rsp), %ecx                  # 4-byte Reload
	movl	76(%rsp), %edx                  # 4-byte Reload
	movl	$1, %eax
	cmpl	%edx, %eax
	setl	%al
	movb	%al, 63(%rsp)                   # 1-byte Spill
	xorl	%eax, %eax
	cmpl	%ecx, %eax
	movl	%eax, %ecx
	movl	%ecx, 64(%rsp)                  # 4-byte Spill
	movl	%eax, 68(%rsp)                  # 4-byte Spill
	jge	.LBB0_6
.LBB0_3:                                # %while.body.2
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_9 Depth 2
                                        #     Child Loop BB0_4 Depth 2
	movb	63(%rsp), %cl                   # 1-byte Reload
	movl	64(%rsp), %edx                  # 4-byte Reload
	movl	68(%rsp), %eax                  # 4-byte Reload
	movl	%eax, 48(%rsp)                  # 4-byte Spill
	movl	%edx, 52(%rsp)                  # 4-byte Spill
	testb	$1, %cl
	movl	%eax, 56(%rsp)                  # 4-byte Spill
	jne	.LBB0_7
	jmp	.LBB0_5
.LBB0_4:                                # %while.body.4
                                        #   Parent Loop BB0_3 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	40(%rsp), %rcx                  # 8-byte Reload
	movl	36(%rsp), %eax                  # 4-byte Reload
	movl	32(%rsp), %edx                  # 4-byte Reload
	movl	76(%rsp), %esi                  # 4-byte Reload
	movl	%edx, %r8d
	addl	$2, %r8d
	movq	spl.global.a@GOTPCREL(%rip), %rdi
	movslq	%r8d, %r8
	addl	(%rdi,%r8,4), %eax
	addl	(%rcx), %eax
	addl	$1, %edx
	addq	$4, %rcx
	cmpl	%esi, %edx
	movl	%edx, 32(%rsp)                  # 4-byte Spill
	movl	%eax, %edx
	movl	%edx, 36(%rsp)                  # 4-byte Spill
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
	movl	%eax, 56(%rsp)                  # 4-byte Spill
	jl	.LBB0_4
.LBB0_5:                                # %while.end.5
                                        #   in Loop: Header=BB0_3 Depth=1
	movl	72(%rsp), %edx                  # 4-byte Reload
	movl	52(%rsp), %ecx                  # 4-byte Reload
	movl	56(%rsp), %eax                  # 4-byte Reload
	addl	$1, %ecx
	cmpl	%edx, %ecx
	movl	%ecx, 64(%rsp)                  # 4-byte Spill
	movl	%eax, 68(%rsp)                  # 4-byte Spill
	jl	.LBB0_3
.LBB0_6:                                # %while.end.3
	movl	68(%rsp), %edi                  # 4-byte Reload
	addl	$1, %edi
	addl	$2, %edi
	addl	$3, %edi
	callq	write@PLT
                                        # kill: def $ecx killed $eax
	movl	76(%rsp), %eax                  # 4-byte Reload
	subl	$1, %eax
	movq	spl.global.a@GOTPCREL(%rip), %rcx
	movslq	%eax, %rdx
	movl	(%rcx,%rdx,4), %edi
	cltq
	callq	write@PLT
	xorl	%eax, %eax
	addq	$136, %rsp
	.cfi_def_cfa_offset 8
	retq
.LBB0_7:                                # %offset.dispatch.73
                                        #   in Loop: Header=BB0_3 Depth=1
	.cfi_def_cfa_offset 144
	movq	80(%rsp), %rax                  # 8-byte Reload
	movl	48(%rsp), %ecx                  # 4-byte Reload
	movl	76(%rsp), %esi                  # 4-byte Reload
	movl	$1, %edx
	cmpl	$2147483646, %esi               # imm = 0x7FFFFFFE
	movl	%edx, 32(%rsp)                  # 4-byte Spill
	movl	%ecx, 36(%rsp)                  # 4-byte Spill
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	jg	.LBB0_4
# %bb.8:                                # %offset.entry.73
                                        #   in Loop: Header=BB0_3 Depth=1
	movl	48(%rsp), %ecx                  # 4-byte Reload
	movl	76(%rsp), %edx                  # 4-byte Reload
	movq	spl.global.a@GOTPCREL(%rip), %rax
	addq	$12, %rax
	subl	$1, %edx
	movslq	%edx, %rsi
	shlq	$2, %rsi
	movq	%rax, %rdx
	addq	%rsi, %rdx
	movq	%rdx, 8(%rsp)                   # 8-byte Spill
	movl	%ecx, 20(%rsp)                  # 4-byte Spill
	movq	%rax, 24(%rsp)                  # 8-byte Spill
.LBB0_9:                                # %offset.fast.73
                                        #   Parent Loop BB0_3 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	24(%rsp), %rax                  # 8-byte Reload
	movl	20(%rsp), %ecx                  # 4-byte Reload
	movq	8(%rsp), %rdx                   # 8-byte Reload
	addl	(%rax), %ecx
	addl	-12(%rax), %ecx
	addq	$4, %rax
	cmpq	%rdx, %rax
	movl	%ecx, %edx
	movl	%edx, 56(%rsp)                  # 4-byte Spill
	movl	%ecx, 20(%rsp)                  # 4-byte Spill
	movq	%rax, 24(%rsp)                  # 8-byte Spill
	jne	.LBB0_9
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
