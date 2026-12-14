	.text
	.file	"matrix_tiles-8.spl.ll"
	.globl	main0                           # -- Begin function main0
	.p2align	4, 0x90
	.type	main0,@function
main0:                                  # @main0
	.cfi_startproc
# %bb.0:                                # %entry
	subq	$232, %rsp
	.cfi_def_cfa_offset 240
	callq	read@PLT
	movl	%eax, 156(%rsp)                 # 4-byte Spill
	callq	read@PLT
	movl	%eax, 160(%rsp)                 # 4-byte Spill
	callq	read@PLT
	movl	160(%rsp), %ecx                 # 4-byte Reload
	movl	%eax, 164(%rsp)                 # 4-byte Spill
	movl	%ecx, %eax
	addl	$1, %eax
	movl	%eax, 168(%rsp)                 # 4-byte Spill
	xorl	%eax, %eax
	cmpl	%ecx, %eax
	setl	%sil
	movb	%sil, 175(%rsp)                 # 1-byte Spill
	movq	spl.global.left@GOTPCREL(%rip), %rcx
	movq	%rcx, 176(%rsp)                 # 8-byte Spill
	movq	spl.global.right@GOTPCREL(%rip), %rax
	movq	%rax, 184(%rsp)                 # 8-byte Spill
	xorl	%edx, %edx
	testb	$1, %sil
	movl	%edx, 196(%rsp)                 # 4-byte Spill
	movq	%rcx, 200(%rsp)                 # 8-byte Spill
	movq	%rax, 208(%rsp)                 # 8-byte Spill
	jne	.LBB0_1
	jmp	.LBB0_4
.LBB0_1:                                # %while.body.0
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_2 Depth 2
	movb	175(%rsp), %sil                 # 1-byte Reload
	movl	160(%rsp), %edx                 # 4-byte Reload
	movl	196(%rsp), %edi                 # 4-byte Reload
	movq	200(%rsp), %rcx                 # 8-byte Reload
	movq	208(%rsp), %rax                 # 8-byte Reload
	movq	%rax, 96(%rsp)                  # 8-byte Spill
	movq	%rcx, 104(%rsp)                 # 8-byte Spill
	movl	%edi, 112(%rsp)                 # 4-byte Spill
	imull	$0, %edi, %edi
	movl	%edi, 116(%rsp)                 # 4-byte Spill
	movslq	%edx, %rdi
	shlq	$2, %rdi
	movq	%rcx, %rdx
	addq	%rdi, %rdx
	movq	%rdx, 120(%rsp)                 # 8-byte Spill
	xorl	%edx, %edx
	testb	$1, %sil
	movl	%edx, 132(%rsp)                 # 4-byte Spill
	movq	%rcx, 136(%rsp)                 # 8-byte Spill
	movq	%rax, 144(%rsp)                 # 8-byte Spill
	jne	.LBB0_2
	jmp	.LBB0_3
.LBB0_2:                                # %while.body.2
                                        #   Parent Loop BB0_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	144(%rsp), %rax                 # 8-byte Reload
	movq	136(%rsp), %rcx                 # 8-byte Reload
	movl	132(%rsp), %edx                 # 4-byte Reload
	movq	120(%rsp), %rsi                 # 8-byte Reload
	movl	112(%rsp), %edi                 # 4-byte Reload
	movl	116(%rsp), %r8d                 # 4-byte Reload
	addl	%edx, %r8d
	movl	%r8d, (%rcx)
	imull	$17, %edx, %r8d
	addl	%r8d, %edi
	addl	$0, %edi
	movl	%edi, (%rax)
	addl	$1, %edx
	addq	$4, %rcx
	addq	$4, %rax
	cmpq	%rsi, %rcx
	movl	%edx, 132(%rsp)                 # 4-byte Spill
	movq	%rcx, 136(%rsp)                 # 8-byte Spill
	movq	%rax, 144(%rsp)                 # 8-byte Spill
	jne	.LBB0_2
.LBB0_3:                                # %while.end.3
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	160(%rsp), %esi                 # 4-byte Reload
	movq	96(%rsp), %rax                  # 8-byte Reload
	movq	104(%rsp), %rcx                 # 8-byte Reload
	movl	112(%rsp), %edx                 # 4-byte Reload
	addl	$1, %edx
	addq	$256, %rcx                      # imm = 0x100
	addq	$256, %rax                      # imm = 0x100
	cmpl	%esi, %edx
	movl	%edx, 196(%rsp)                 # 4-byte Spill
	movq	%rcx, 200(%rsp)                 # 8-byte Spill
	movq	%rax, 208(%rsp)                 # 8-byte Spill
	jl	.LBB0_1
.LBB0_4:                                # %while.end.1
	movl	156(%rsp), %ecx                 # 4-byte Reload
	movl	168(%rsp), %edx                 # 4-byte Reload
	xorl	%eax, %eax
	cmpl	%edx, %eax
	setl	%al
	movb	%al, 79(%rsp)                   # 1-byte Spill
	movq	spl.global.out@GOTPCREL(%rip), %rax
	movq	%rax, 80(%rsp)                  # 8-byte Spill
	xorl	%eax, %eax
	cmpl	%ecx, %eax
	movl	%eax, %ecx
	movl	%ecx, 88(%rsp)                  # 4-byte Spill
	movl	%eax, 92(%rsp)                  # 4-byte Spill
	jge	.LBB0_12
.LBB0_5:                                # %while.body.4
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_6 Depth 2
                                        #       Child Loop BB0_7 Depth 3
                                        #         Child Loop BB0_8 Depth 4
	movq	176(%rsp), %rcx                 # 8-byte Reload
	movb	175(%rsp), %sil                 # 1-byte Reload
	movl	164(%rsp), %r9d                 # 4-byte Reload
	movl	160(%rsp), %edi                 # 4-byte Reload
	movl	88(%rsp), %r8d                  # 4-byte Reload
	movl	92(%rsp), %eax                  # 4-byte Reload
	movl	%eax, 40(%rsp)                  # 4-byte Spill
	movl	%r8d, 44(%rsp)                  # 4-byte Spill
	movl	%r8d, %eax
	cltd
	idivl	%edi
	movq	80(%rsp), %rax                  # 8-byte Reload
	movl	%edx, %edi
	movq	184(%rsp), %rdx                 # 8-byte Reload
	movl	%edi, 48(%rsp)                  # 4-byte Spill
	subl	%r9d, %r8d
	movslq	%edi, %rdi
	movl	%r8d, (%rdx,%rdi,4)
	xorl	%edx, %edx
	testb	$1, %sil
	movl	%edx, 52(%rsp)                  # 4-byte Spill
	movq	%rcx, 56(%rsp)                  # 8-byte Spill
	movq	%rax, 64(%rsp)                  # 8-byte Spill
	jne	.LBB0_6
	jmp	.LBB0_11
.LBB0_6:                                # %while.body.6
                                        #   Parent Loop BB0_5 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB0_7 Depth 3
                                        #         Child Loop BB0_8 Depth 4
	movb	175(%rsp), %al                  # 1-byte Reload
	movl	52(%rsp), %ecx                  # 4-byte Reload
	movq	56(%rsp), %rdx                  # 8-byte Reload
	movq	64(%rsp), %rsi                  # 8-byte Reload
	movq	%rsi, 16(%rsp)                  # 8-byte Spill
	movq	%rdx, 24(%rsp)                  # 8-byte Spill
	movl	%ecx, 36(%rsp)                  # 4-byte Spill
	movl	$0, 228(%rsp)
	testb	$1, %al
	jne	.LBB0_7
	jmp	.LBB0_10
.LBB0_7:                                # %while.body.8
                                        #   Parent Loop BB0_5 Depth=1
                                        #     Parent Loop BB0_6 Depth=2
                                        # =>    This Loop Header: Depth=3
                                        #         Child Loop BB0_8 Depth 4
	movb	79(%rsp), %al                   # 1-byte Reload
	movl	$0, 224(%rsp)
	movl	$0, 220(%rsp)
	movl	228(%rsp), %ecx
	movl	%ecx, 12(%rsp)                  # 4-byte Spill
	testb	$1, %al
	jne	.LBB0_8
	jmp	.LBB0_9
.LBB0_8:                                # %while.body.10
                                        #   Parent Loop BB0_5 Depth=1
                                        #     Parent Loop BB0_6 Depth=2
                                        #       Parent Loop BB0_7 Depth=3
                                        # =>      This Inner Loop Header: Depth=4
	movl	168(%rsp), %ecx                 # 4-byte Reload
	movl	12(%rsp), %r8d                  # 4-byte Reload
	movq	24(%rsp), %rsi                  # 8-byte Reload
	movl	220(%rsp), %edx
	movl	224(%rsp), %eax
	movslq	%eax, %rdi
	movl	(%rsi,%rdi,4), %esi
	movq	spl.global.right@GOTPCREL(%rip), %rdi
	movslq	%eax, %r9
	shlq	$8, %r9
	addq	%r9, %rdi
	movslq	%r8d, %r8
	imull	(%rdi,%r8,4), %esi
	addl	%esi, %edx
	movl	%edx, 220(%rsp)
	addl	$1, %eax
	movl	%eax, 224(%rsp)
	cmpl	%ecx, %eax
	jl	.LBB0_8
.LBB0_9:                                # %while.end.11
                                        #   in Loop: Header=BB0_7 Depth=3
	movl	160(%rsp), %ecx                 # 4-byte Reload
	movq	16(%rsp), %rdx                  # 8-byte Reload
	movl	228(%rsp), %eax
	movl	220(%rsp), %edi
	movslq	%eax, %rsi
	movl	%edi, (%rdx,%rsi,4)
	addl	$1, %eax
	movl	%eax, 228(%rsp)
	cmpl	%ecx, %eax
	jl	.LBB0_7
.LBB0_10:                               # %while.end.9
                                        #   in Loop: Header=BB0_6 Depth=2
	movl	160(%rsp), %esi                 # 4-byte Reload
	movq	16(%rsp), %rax                  # 8-byte Reload
	movq	24(%rsp), %rcx                  # 8-byte Reload
	movl	36(%rsp), %edx                  # 4-byte Reload
	addl	$1, %edx
	addq	$256, %rcx                      # imm = 0x100
	addq	$256, %rax                      # imm = 0x100
	cmpl	%esi, %edx
	movl	%edx, 52(%rsp)                  # 4-byte Spill
	movq	%rcx, 56(%rsp)                  # 8-byte Spill
	movq	%rax, 64(%rsp)                  # 8-byte Spill
	jl	.LBB0_6
.LBB0_11:                               # %while.end.7
                                        #   in Loop: Header=BB0_5 Depth=1
	movl	44(%rsp), %ecx                  # 4-byte Reload
	movl	160(%rsp), %edi                 # 4-byte Reload
	movl	164(%rsp), %edx                 # 4-byte Reload
	movl	48(%rsp), %eax                  # 4-byte Reload
	movq	spl.global.out@GOTPCREL(%rip), %rsi
	cltq
	shlq	$8, %rax
	addq	%rax, %rsi
	movl	%ecx, %eax
	addl	%edx, %eax
	cltd
	idivl	%edi
	movl	40(%rsp), %eax                  # 4-byte Reload
	movl	%edx, %edi
	movl	156(%rsp), %edx                 # 4-byte Reload
	movslq	%edi, %rdi
	addl	(%rsi,%rdi,4), %eax
	addl	$1, %ecx
	cmpl	%edx, %ecx
	movl	%ecx, 88(%rsp)                  # 4-byte Spill
	movl	%eax, 92(%rsp)                  # 4-byte Spill
	jl	.LBB0_5
.LBB0_12:                               # %while.end.5
	movl	92(%rsp), %edi                  # 4-byte Reload
	callq	write@PLT
                                        # kill: def $ecx killed $eax
	movq	80(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %edi
	callq	write@PLT
                                        # kill: def $ecx killed $eax
	movl	160(%rsp), %eax                 # 4-byte Reload
	subl	$1, %eax
	movq	spl.global.out@GOTPCREL(%rip), %rcx
	movslq	%eax, %rdx
	shlq	$8, %rdx
	addq	%rdx, %rcx
	movslq	%eax, %rdx
	movl	(%rcx,%rdx,4), %edi
	cltq
	callq	write@PLT
	xorl	%eax, %eax
	addq	$232, %rsp
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end0:
	.size	main0, .Lfunc_end0-main0
	.cfi_endproc
                                        # -- End function
	.type	spl.global.left,@object         # @spl.global.left
	.bss
	.globl	spl.global.left
	.p2align	4, 0x0
spl.global.left:
	.zero	16384
	.size	spl.global.left, 16384

	.type	spl.global.right,@object        # @spl.global.right
	.globl	spl.global.right
	.p2align	4, 0x0
spl.global.right:
	.zero	16384
	.size	spl.global.right, 16384

	.type	spl.global.out,@object          # @spl.global.out
	.globl	spl.global.out
	.p2align	4, 0x0
spl.global.out:
	.zero	16384
	.size	spl.global.out, 16384

	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
	.addrsig_sym spl.global.left
	.addrsig_sym spl.global.right
	.addrsig_sym spl.global.out
