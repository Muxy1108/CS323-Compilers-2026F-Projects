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
	pushq	%rbx
	.cfi_def_cfa_offset 40
	subq	$200, %rsp
	.cfi_def_cfa_offset 240
	.cfi_offset %rbx, -40
	.cfi_offset %r14, -32
	.cfi_offset %r15, -24
	.cfi_offset %rbp, -16
	callq	read@PLT
	movl	%eax, 144(%rsp)                 # 4-byte Spill
	callq	read@PLT
	movl	%eax, 148(%rsp)                 # 4-byte Spill
	movq	spl.global.a@GOTPCREL(%rip), %rsi
	movq	%rsi, %rax
	addq	$16384, %rax                    # imm = 0x4000
	movq	%rax, 152(%rsp)                 # 8-byte Spill
	movq	spl.global.b@GOTPCREL(%rip), %rdx
	movq	spl.global.c@GOTPCREL(%rip), %rcx
	movq	spl.global.d@GOTPCREL(%rip), %rax
	xorl	%edi, %edi
	movl	%edi, 164(%rsp)                 # 4-byte Spill
	movq	%rsi, 168(%rsp)                 # 8-byte Spill
	movq	%rdx, 176(%rsp)                 # 8-byte Spill
	movq	%rcx, 184(%rsp)                 # 8-byte Spill
	movq	%rax, 192(%rsp)                 # 8-byte Spill
.LBB0_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movq	192(%rsp), %rax                 # 8-byte Reload
	movq	184(%rsp), %rcx                 # 8-byte Reload
	movq	176(%rsp), %rdx                 # 8-byte Reload
	movq	168(%rsp), %rsi                 # 8-byte Reload
	movl	164(%rsp), %r10d                # 4-byte Reload
	movq	152(%rsp), %r8                  # 8-byte Reload
	movl	148(%rsp), %r9d                 # 4-byte Reload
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
	movl	%edi, 164(%rsp)                 # 4-byte Spill
	movq	%rsi, 168(%rsp)                 # 8-byte Spill
	movq	%rdx, 176(%rsp)                 # 8-byte Spill
	movq	%rcx, 184(%rsp)                 # 8-byte Spill
	movq	%rax, 192(%rsp)                 # 8-byte Spill
	jne	.LBB0_1
# %bb.2:                                # %while.end.1
	movl	144(%rsp), %edi                 # 4-byte Reload
	movl	148(%rsp), %ecx                 # 4-byte Reload
	movl	$1, %eax
	cmpl	%ecx, %eax
	setl	%al
	movb	%al, 71(%rsp)                   # 1-byte Spill
	movq	spl.global.a@GOTPCREL(%rip), %rax
	addq	$4, %rax
	movq	%rax, 72(%rsp)                  # 8-byte Spill
	subl	$1, %ecx
	movl	%ecx, 84(%rsp)                  # 4-byte Spill
	movq	spl.global.b@GOTPCREL(%rip), %rdx
	addq	$4, %rdx
	movq	%rdx, 88(%rsp)                  # 8-byte Spill
	movq	spl.global.c@GOTPCREL(%rip), %rdx
	addq	$4, %rdx
	movq	%rdx, 96(%rsp)                  # 8-byte Spill
	movq	spl.global.d@GOTPCREL(%rip), %rdx
	addq	$4, %rdx
	movq	%rdx, 104(%rsp)                 # 8-byte Spill
	movslq	%ecx, %rcx
	shlq	$2, %rcx
	addq	%rcx, %rax
	movq	%rax, 112(%rsp)                 # 8-byte Spill
	xorl	%esi, %esi
	movl	$1, %edx
	movl	$2, %ecx
	movl	$3, %eax
	cmpl	%edi, %esi
	movl	%esi, %edi
	movl	%edi, 124(%rsp)                 # 4-byte Spill
	movl	%esi, 128(%rsp)                 # 4-byte Spill
	movl	%edx, 132(%rsp)                 # 4-byte Spill
	movl	%ecx, 136(%rsp)                 # 4-byte Spill
	movl	%eax, 140(%rsp)                 # 4-byte Spill
	jge	.LBB0_6
.LBB0_3:                                # %while.body.2
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_4 Depth 2
	movq	104(%rsp), %rax                 # 8-byte Reload
	movq	96(%rsp), %rcx                  # 8-byte Reload
	movq	88(%rsp), %rdx                  # 8-byte Reload
	movq	72(%rsp), %rsi                  # 8-byte Reload
	movb	71(%rsp), %bl                   # 1-byte Reload
	movl	124(%rsp), %r11d                # 4-byte Reload
	movl	128(%rsp), %r10d                # 4-byte Reload
	movl	132(%rsp), %r9d                 # 4-byte Reload
	movl	136(%rsp), %r8d                 # 4-byte Reload
	movl	140(%rsp), %edi                 # 4-byte Reload
	movl	%r11d, 8(%rsp)                  # 4-byte Spill
	movl	$1, %r11d
	testb	$1, %bl
	movl	%r11d, 12(%rsp)                 # 4-byte Spill
	movl	%r10d, 16(%rsp)                 # 4-byte Spill
	movl	%r9d, 20(%rsp)                  # 4-byte Spill
	movl	%r8d, 24(%rsp)                  # 4-byte Spill
	movl	%edi, 28(%rsp)                  # 4-byte Spill
	movq	%rsi, 32(%rsp)                  # 8-byte Spill
	movq	%rdx, 40(%rsp)                  # 8-byte Spill
	movq	%rcx, 48(%rsp)                  # 8-byte Spill
	movq	%rax, 56(%rsp)                  # 8-byte Spill
	jne	.LBB0_4
	jmp	.LBB0_5
.LBB0_4:                                # %while.body.4
                                        #   Parent Loop BB0_3 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	56(%rsp), %rax                  # 8-byte Reload
	movq	48(%rsp), %rcx                  # 8-byte Reload
	movq	40(%rsp), %rdx                  # 8-byte Reload
	movq	32(%rsp), %rsi                  # 8-byte Reload
	movl	28(%rsp), %edi                  # 4-byte Reload
	movl	24(%rsp), %r8d                  # 4-byte Reload
	movl	20(%rsp), %r9d                  # 4-byte Reload
	movl	16(%rsp), %r10d                 # 4-byte Reload
	movl	12(%rsp), %r11d                 # 4-byte Reload
	movq	112(%rsp), %rbx                 # 8-byte Reload
	movl	8(%rsp), %ebp                   # 4-byte Reload
	movl	(%rsi), %r15d
	addl	%r15d, %r10d
	movl	(%rdx), %r14d
	addl	%r14d, %r10d
	imull	(%rcx), %r15d
	addl	%r15d, %r9d
	imull	%r11d, %r14d
	addl	%r14d, %r8d
	addl	(%rax), %edi
	addl	%ebp, %edi
	addl	$1, %r11d
	addq	$4, %rsi
	addq	$4, %rdx
	addq	$4, %rcx
	addq	$4, %rax
	cmpq	%rbx, %rsi
	movl	%r11d, 12(%rsp)                 # 4-byte Spill
	movl	%r10d, 16(%rsp)                 # 4-byte Spill
	movl	%r9d, 20(%rsp)                  # 4-byte Spill
	movl	%r8d, 24(%rsp)                  # 4-byte Spill
	movl	%edi, 28(%rsp)                  # 4-byte Spill
	movq	%rsi, 32(%rsp)                  # 8-byte Spill
	movq	%rdx, 40(%rsp)                  # 8-byte Spill
	movq	%rcx, 48(%rsp)                  # 8-byte Spill
	movq	%rax, 56(%rsp)                  # 8-byte Spill
	jne	.LBB0_4
.LBB0_5:                                # %while.end.5
                                        #   in Loop: Header=BB0_3 Depth=1
	movl	144(%rsp), %r8d                 # 4-byte Reload
	movl	8(%rsp), %edi                   # 4-byte Reload
	movl	16(%rsp), %esi                  # 4-byte Reload
	movl	20(%rsp), %edx                  # 4-byte Reload
	movl	24(%rsp), %ecx                  # 4-byte Reload
	movl	28(%rsp), %eax                  # 4-byte Reload
	addl	$1, %edi
	cmpl	%r8d, %edi
	movl	%edi, 124(%rsp)                 # 4-byte Spill
	movl	%esi, 128(%rsp)                 # 4-byte Spill
	movl	%edx, 132(%rsp)                 # 4-byte Spill
	movl	%ecx, 136(%rsp)                 # 4-byte Spill
	movl	%eax, 140(%rsp)                 # 4-byte Spill
	jl	.LBB0_3
.LBB0_6:                                # %while.end.3
	movl	128(%rsp), %edi                 # 4-byte Reload
	movl	132(%rsp), %edx                 # 4-byte Reload
	movl	136(%rsp), %ecx                 # 4-byte Reload
	movl	140(%rsp), %eax                 # 4-byte Reload
	addl	%edx, %edi
	addl	%ecx, %edi
	addl	%eax, %edi
	callq	write@PLT
                                        # kill: def $ecx killed $eax
	movl	84(%rsp), %eax                  # 4-byte Reload
	movq	spl.global.a@GOTPCREL(%rip), %rcx
	movslq	%eax, %rdx
	movl	(%rcx,%rdx,4), %edi
	cltq
	callq	write@PLT
	xorl	%eax, %eax
	addq	$200, %rsp
	.cfi_def_cfa_offset 40
	popq	%rbx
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
