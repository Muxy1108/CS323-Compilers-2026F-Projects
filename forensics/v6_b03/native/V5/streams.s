	.text
	.file	"streams.spl.ll"
	.globl	main0                           # -- Begin function main0
	.p2align	4, 0x90
	.type	main0,@function
main0:                                  # @main0
	.cfi_startproc
# %bb.0:                                # %entry
	pushq	%rbp
	.cfi_def_cfa_offset 16
	pushq	%r15
	.cfi_def_cfa_offset 24
	pushq	%r14
	.cfi_def_cfa_offset 32
	pushq	%r12
	.cfi_def_cfa_offset 40
	pushq	%rbx
	.cfi_def_cfa_offset 48
	subq	$208, %rsp
	.cfi_def_cfa_offset 256
	.cfi_offset %rbx, -48
	.cfi_offset %r12, -40
	.cfi_offset %r14, -32
	.cfi_offset %r15, -24
	.cfi_offset %rbp, -16
	callq	read@PLT
	movl	%eax, 152(%rsp)                 # 4-byte Spill
	callq	read@PLT
	movl	%eax, 156(%rsp)                 # 4-byte Spill
	movq	spl.global.a@GOTPCREL(%rip), %rsi
	movq	spl.global.b@GOTPCREL(%rip), %rdx
	movq	spl.global.c@GOTPCREL(%rip), %rcx
	movq	spl.global.d@GOTPCREL(%rip), %rax
	movq	%rsi, %rdi
	addq	$16384, %rdi                    # imm = 0x4000
	movq	%rdi, 160(%rsp)                 # 8-byte Spill
	xorl	%edi, %edi
	movl	%edi, 172(%rsp)                 # 4-byte Spill
	movq	%rsi, 176(%rsp)                 # 8-byte Spill
	movq	%rdx, 184(%rsp)                 # 8-byte Spill
	movq	%rcx, 192(%rsp)                 # 8-byte Spill
	movq	%rax, 200(%rsp)                 # 8-byte Spill
.LBB0_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movq	200(%rsp), %rax                 # 8-byte Reload
	movq	192(%rsp), %rcx                 # 8-byte Reload
	movq	184(%rsp), %rdx                 # 8-byte Reload
	movq	176(%rsp), %rsi                 # 8-byte Reload
	movl	172(%rsp), %r10d                # 4-byte Reload
	movq	160(%rsp), %r8                  # 8-byte Reload
	movl	156(%rsp), %r9d                 # 4-byte Reload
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
	movl	%edi, 172(%rsp)                 # 4-byte Spill
	movq	%rsi, 176(%rsp)                 # 8-byte Spill
	movq	%rdx, 184(%rsp)                 # 8-byte Spill
	movq	%rcx, 192(%rsp)                 # 8-byte Spill
	movq	%rax, 200(%rsp)                 # 8-byte Spill
	jne	.LBB0_1
# %bb.2:                                # %while.end.1
	movl	152(%rsp), %edi                 # 4-byte Reload
	movl	156(%rsp), %ecx                 # 4-byte Reload
	movl	$1, %eax
	cmpl	%ecx, %eax
	setl	%al
	movb	%al, 79(%rsp)                   # 1-byte Spill
	movq	spl.global.a@GOTPCREL(%rip), %rax
	addq	$4, %rax
	movq	%rax, 80(%rsp)                  # 8-byte Spill
	movq	spl.global.b@GOTPCREL(%rip), %rdx
	addq	$4, %rdx
	movq	%rdx, 88(%rsp)                  # 8-byte Spill
	movq	spl.global.c@GOTPCREL(%rip), %rdx
	addq	$4, %rdx
	movq	%rdx, 96(%rsp)                  # 8-byte Spill
	movq	spl.global.d@GOTPCREL(%rip), %rdx
	addq	$4, %rdx
	movq	%rdx, 104(%rsp)                 # 8-byte Spill
	subl	$1, %ecx
	movl	%ecx, 116(%rsp)                 # 4-byte Spill
	movslq	%ecx, %rcx
	shlq	$2, %rcx
	addq	%rcx, %rax
	movq	%rax, 120(%rsp)                 # 8-byte Spill
	xorl	%esi, %esi
	movl	$1, %edx
	movl	$2, %ecx
	movl	$3, %eax
	cmpl	%edi, %esi
	movl	%esi, %edi
	movl	%edi, 132(%rsp)                 # 4-byte Spill
	movl	%esi, 136(%rsp)                 # 4-byte Spill
	movl	%edx, 140(%rsp)                 # 4-byte Spill
	movl	%ecx, 144(%rsp)                 # 4-byte Spill
	movl	%eax, 148(%rsp)                 # 4-byte Spill
	jge	.LBB0_6
.LBB0_3:                                # %while.body.2
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_4 Depth 2
	movq	104(%rsp), %rax                 # 8-byte Reload
	movq	88(%rsp), %rcx                  # 8-byte Reload
	movq	80(%rsp), %rdx                  # 8-byte Reload
	movq	96(%rsp), %rsi                  # 8-byte Reload
	movb	79(%rsp), %bl                   # 1-byte Reload
	movl	132(%rsp), %r11d                # 4-byte Reload
	movl	136(%rsp), %r10d                # 4-byte Reload
	movl	140(%rsp), %r9d                 # 4-byte Reload
	movl	144(%rsp), %r8d                 # 4-byte Reload
	movl	148(%rsp), %edi                 # 4-byte Reload
	movl	%r11d, (%rsp)                   # 4-byte Spill
	movl	$1, %r11d
	testb	$1, %bl
	movl	%r11d, 4(%rsp)                  # 4-byte Spill
	movl	%r10d, 8(%rsp)                  # 4-byte Spill
	movl	%r9d, 12(%rsp)                  # 4-byte Spill
	movl	%r8d, 16(%rsp)                  # 4-byte Spill
	movl	%edi, 20(%rsp)                  # 4-byte Spill
	movq	%rdx, %rdi
	movq	%rdi, 24(%rsp)                  # 8-byte Spill
	movq	%rcx, %rdi
	movq	%rdi, 32(%rsp)                  # 8-byte Spill
	movq	%rsi, 40(%rsp)                  # 8-byte Spill
	movq	%rdx, 48(%rsp)                  # 8-byte Spill
	movq	%rcx, 56(%rsp)                  # 8-byte Spill
	movq	%rax, 64(%rsp)                  # 8-byte Spill
	jne	.LBB0_4
	jmp	.LBB0_5
.LBB0_4:                                # %while.body.4
                                        #   Parent Loop BB0_3 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	64(%rsp), %rax                  # 8-byte Reload
	movq	56(%rsp), %rcx                  # 8-byte Reload
	movq	48(%rsp), %rdx                  # 8-byte Reload
	movq	40(%rsp), %rsi                  # 8-byte Reload
	movq	32(%rsp), %rdi                  # 8-byte Reload
	movq	24(%rsp), %r8                   # 8-byte Reload
	movl	20(%rsp), %r9d                  # 4-byte Reload
	movl	16(%rsp), %r10d                 # 4-byte Reload
	movl	12(%rsp), %r11d                 # 4-byte Reload
	movl	8(%rsp), %ebx                   # 4-byte Reload
	movl	4(%rsp), %ebp                   # 4-byte Reload
	movq	120(%rsp), %r14                 # 8-byte Reload
	movl	(%rsp), %r15d                   # 4-byte Reload
	addl	(%r8), %ebx
	addl	(%rdi), %ebx
	movl	(%rsi), %r12d
	imull	(%rdx), %r12d
	addl	%r12d, %r11d
	movl	%ebp, %r12d
	imull	(%rcx), %r12d
	addl	%r12d, %r10d
	addl	(%rax), %r9d
	addl	%r15d, %r9d
	addl	$1, %ebp
	addq	$4, %r8
	addq	$4, %rdi
	addq	$4, %rsi
	addq	$4, %rdx
	addq	$4, %rcx
	addq	$4, %rax
	cmpq	%r14, %r8
	movl	%ebp, 4(%rsp)                   # 4-byte Spill
	movl	%ebx, 8(%rsp)                   # 4-byte Spill
	movl	%r11d, 12(%rsp)                 # 4-byte Spill
	movl	%r10d, 16(%rsp)                 # 4-byte Spill
	movl	%r9d, 20(%rsp)                  # 4-byte Spill
	movq	%r8, 24(%rsp)                   # 8-byte Spill
	movq	%rdi, 32(%rsp)                  # 8-byte Spill
	movq	%rsi, 40(%rsp)                  # 8-byte Spill
	movq	%rdx, 48(%rsp)                  # 8-byte Spill
	movq	%rcx, 56(%rsp)                  # 8-byte Spill
	movq	%rax, 64(%rsp)                  # 8-byte Spill
	jne	.LBB0_4
.LBB0_5:                                # %while.end.5
                                        #   in Loop: Header=BB0_3 Depth=1
	movl	152(%rsp), %r8d                 # 4-byte Reload
	movl	(%rsp), %edi                    # 4-byte Reload
	movl	8(%rsp), %esi                   # 4-byte Reload
	movl	12(%rsp), %edx                  # 4-byte Reload
	movl	16(%rsp), %ecx                  # 4-byte Reload
	movl	20(%rsp), %eax                  # 4-byte Reload
	addl	$1, %edi
	cmpl	%r8d, %edi
	movl	%edi, 132(%rsp)                 # 4-byte Spill
	movl	%esi, 136(%rsp)                 # 4-byte Spill
	movl	%edx, 140(%rsp)                 # 4-byte Spill
	movl	%ecx, 144(%rsp)                 # 4-byte Spill
	movl	%eax, 148(%rsp)                 # 4-byte Spill
	jl	.LBB0_3
.LBB0_6:                                # %while.end.3
	movl	136(%rsp), %edi                 # 4-byte Reload
	movl	140(%rsp), %edx                 # 4-byte Reload
	movl	144(%rsp), %ecx                 # 4-byte Reload
	movl	148(%rsp), %eax                 # 4-byte Reload
	addl	%edx, %edi
	addl	%ecx, %edi
	addl	%eax, %edi
	callq	write@PLT
                                        # kill: def $ecx killed $eax
	movl	116(%rsp), %eax                 # 4-byte Reload
	movq	spl.global.a@GOTPCREL(%rip), %rcx
	movslq	%eax, %rdx
	movl	(%rcx,%rdx,4), %edi
	cltq
	callq	write@PLT
	xorl	%eax, %eax
	addq	$208, %rsp
	.cfi_def_cfa_offset 48
	popq	%rbx
	.cfi_def_cfa_offset 40
	popq	%r12
	.cfi_def_cfa_offset 32
	popq	%r14
	.cfi_def_cfa_offset 24
	popq	%r15
	.cfi_def_cfa_offset 16
	popq	%rbp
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
