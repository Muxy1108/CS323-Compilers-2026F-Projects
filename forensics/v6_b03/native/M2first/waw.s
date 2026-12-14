	.text
	.file	"waw.spl.ll"
	.globl	main0                           # -- Begin function main0
	.p2align	4, 0x90
	.type	main0,@function
main0:                                  # @main0
	.cfi_startproc
# %bb.0:                                # %entry
	subq	$152, %rsp
	.cfi_def_cfa_offset 160
	callq	read@PLT
	movl	%eax, 96(%rsp)                  # 4-byte Spill
	callq	read@PLT
	movl	%eax, 100(%rsp)                 # 4-byte Spill
	movq	spl.global.a@GOTPCREL(%rip), %rsi
	movq	spl.global.b@GOTPCREL(%rip), %rdx
	movq	spl.global.c@GOTPCREL(%rip), %rcx
	movq	spl.global.d@GOTPCREL(%rip), %rax
	movq	%rsi, %rdi
	addq	$16384, %rdi                    # imm = 0x4000
	movq	%rdi, 104(%rsp)                 # 8-byte Spill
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
	movl	96(%rsp), %ecx                  # 4-byte Reload
	movl	100(%rsp), %edx                 # 4-byte Reload
	movl	$1, %eax
	cmpl	%edx, %eax
	setl	%al
	movb	%al, 55(%rsp)                   # 1-byte Spill
	movq	spl.global.a@GOTPCREL(%rip), %rax
	addq	$4, %rax
	movq	%rax, 56(%rsp)                  # 8-byte Spill
	movq	spl.global.b@GOTPCREL(%rip), %rsi
	addq	$4, %rsi
	movq	%rsi, 64(%rsp)                  # 8-byte Spill
	subl	$1, %edx
	movl	%edx, 76(%rsp)                  # 4-byte Spill
	movslq	%edx, %rdx
	shlq	$2, %rdx
	addq	%rdx, %rax
	movq	%rax, 80(%rsp)                  # 8-byte Spill
	xorl	%eax, %eax
	cmpl	%ecx, %eax
	movl	%eax, %ecx
	movl	%ecx, 88(%rsp)                  # 4-byte Spill
	movl	%eax, 92(%rsp)                  # 4-byte Spill
	jge	.LBB0_6
.LBB0_3:                                # %while.body.2
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_4 Depth 2
	movq	56(%rsp), %rax                  # 8-byte Reload
	movq	64(%rsp), %rcx                  # 8-byte Reload
	movb	55(%rsp), %dil                  # 1-byte Reload
	movl	88(%rsp), %esi                  # 4-byte Reload
	movl	92(%rsp), %edx                  # 4-byte Reload
	movl	%esi, 12(%rsp)                  # 4-byte Spill
	movl	$1, %esi
	testb	$1, %dil
	movl	%esi, 16(%rsp)                  # 4-byte Spill
	movl	%edx, 20(%rsp)                  # 4-byte Spill
	movq	%rax, %rdx
	movq	%rdx, 24(%rsp)                  # 8-byte Spill
	movq	%rcx, 32(%rsp)                  # 8-byte Spill
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	jne	.LBB0_4
	jmp	.LBB0_5
.LBB0_4:                                # %while.body.4
                                        #   Parent Loop BB0_3 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	40(%rsp), %rax                  # 8-byte Reload
	movq	32(%rsp), %rcx                  # 8-byte Reload
	movq	24(%rsp), %rdx                  # 8-byte Reload
	movl	20(%rsp), %esi                  # 4-byte Reload
	movl	16(%rsp), %edi                  # 4-byte Reload
	movq	80(%rsp), %r8                   # 8-byte Reload
	movl	12(%rsp), %r10d                 # 4-byte Reload
	movl	%edi, (%rdx)
	movl	%edi, (%rcx)
	movl	%edi, %r9d
	addl	%r10d, %r9d
	movl	%r9d, (%rax)
	addl	%edi, %esi
	addl	$1, %edi
	addq	$4, %rdx
	addq	$4, %rcx
	addq	$4, %rax
	cmpq	%r8, %rdx
	movl	%edi, 16(%rsp)                  # 4-byte Spill
	movl	%esi, 20(%rsp)                  # 4-byte Spill
	movq	%rdx, 24(%rsp)                  # 8-byte Spill
	movq	%rcx, 32(%rsp)                  # 8-byte Spill
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	jne	.LBB0_4
.LBB0_5:                                # %while.end.5
                                        #   in Loop: Header=BB0_3 Depth=1
	movl	96(%rsp), %edx                  # 4-byte Reload
	movl	12(%rsp), %ecx                  # 4-byte Reload
	movl	20(%rsp), %eax                  # 4-byte Reload
	addl	$1, %ecx
	cmpl	%edx, %ecx
	movl	%ecx, 88(%rsp)                  # 4-byte Spill
	movl	%eax, 92(%rsp)                  # 4-byte Spill
	jl	.LBB0_3
.LBB0_6:                                # %while.end.3
	movl	92(%rsp), %edi                  # 4-byte Reload
	addl	$1, %edi
	addl	$2, %edi
	addl	$3, %edi
	callq	write@PLT
                                        # kill: def $ecx killed $eax
	movl	76(%rsp), %eax                  # 4-byte Reload
	movq	spl.global.a@GOTPCREL(%rip), %rcx
	movslq	%eax, %rdx
	movl	(%rcx,%rdx,4), %edi
	cltq
	callq	write@PLT
	xorl	%eax, %eax
	addq	$152, %rsp
	.cfi_def_cfa_offset 8
	retq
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
