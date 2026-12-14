	.text
	.file	"matrix_update_blocked.spl.ll"
	.globl	main0                           # -- Begin function main0
	.p2align	4, 0x90
	.type	main0,@function
main0:                                  # @main0
	.cfi_startproc
# %bb.0:                                # %entry
	subq	$264, %rsp                      # imm = 0x108
	.cfi_def_cfa_offset 272
	callq	read@PLT
	movl	%eax, %ecx
	movl	%ecx, 224(%rsp)                 # 4-byte Spill
	xorl	%eax, %eax
	cmpl	%ecx, %eax
	setl	%dl
	movb	%dl, 231(%rsp)                  # 1-byte Spill
	movq	spl.global.left@GOTPCREL(%rip), %rax
	movq	%rax, 232(%rsp)                 # 8-byte Spill
	movslq	%ecx, %rsi
	shlq	$12, %rsi
	movq	%rax, %rcx
	addq	%rsi, %rcx
	movq	%rcx, 240(%rsp)                 # 8-byte Spill
	xorl	%ecx, %ecx
	testb	$1, %dl
	movl	%ecx, 252(%rsp)                 # 4-byte Spill
	movq	%rax, 256(%rsp)                 # 8-byte Spill
	jne	.LBB0_1
	jmp	.LBB0_4
.LBB0_1:                                # %while.body.0
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_2 Depth 2
	movb	231(%rsp), %dl                  # 1-byte Reload
	movl	224(%rsp), %ecx                 # 4-byte Reload
	movl	252(%rsp), %esi                 # 4-byte Reload
	movq	256(%rsp), %rax                 # 8-byte Reload
	movq	%rax, 184(%rsp)                 # 8-byte Spill
	movl	%esi, 192(%rsp)                 # 4-byte Spill
	imull	$3, %esi, %esi
	movl	%esi, 196(%rsp)                 # 4-byte Spill
	movslq	%ecx, %rsi
	shlq	$2, %rsi
	movq	%rax, %rcx
	addq	%rsi, %rcx
	movq	%rcx, 200(%rsp)                 # 8-byte Spill
	xorl	%ecx, %ecx
	testb	$1, %dl
	movl	%ecx, 212(%rsp)                 # 4-byte Spill
	movq	%rax, 216(%rsp)                 # 8-byte Spill
	jne	.LBB0_2
	jmp	.LBB0_3
.LBB0_2:                                # %while.body.2
                                        #   Parent Loop BB0_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	216(%rsp), %rax                 # 8-byte Reload
	movl	212(%rsp), %ecx                 # 4-byte Reload
	movq	200(%rsp), %rdx                 # 8-byte Reload
	movl	196(%rsp), %esi                 # 4-byte Reload
	addl	%ecx, %esi
	movl	%esi, (%rax)
	addl	$1, %ecx
	addq	$4, %rax
	cmpq	%rdx, %rax
	movl	%ecx, 212(%rsp)                 # 4-byte Spill
	movq	%rax, 216(%rsp)                 # 8-byte Spill
	jne	.LBB0_2
.LBB0_3:                                # %while.end.3
                                        #   in Loop: Header=BB0_1 Depth=1
	movq	240(%rsp), %rdx                 # 8-byte Reload
	movq	184(%rsp), %rax                 # 8-byte Reload
	movl	192(%rsp), %ecx                 # 4-byte Reload
	addl	$1, %ecx
	addq	$4096, %rax                     # imm = 0x1000
	cmpq	%rdx, %rax
	movl	%ecx, 252(%rsp)                 # 4-byte Spill
	movq	%rax, 256(%rsp)                 # 8-byte Spill
	jne	.LBB0_1
.LBB0_4:                                # %while.end.1
	movb	231(%rsp), %dl                  # 1-byte Reload
	movl	224(%rsp), %ecx                 # 4-byte Reload
	movq	spl.global.right@GOTPCREL(%rip), %rax
	movq	%rax, 152(%rsp)                 # 8-byte Spill
	movslq	%ecx, %rsi
	shlq	$12, %rsi
	movq	%rax, %rcx
	addq	%rsi, %rcx
	movq	%rcx, 160(%rsp)                 # 8-byte Spill
	xorl	%ecx, %ecx
	testb	$1, %dl
	movl	%ecx, 172(%rsp)                 # 4-byte Spill
	movq	%rax, 176(%rsp)                 # 8-byte Spill
	jne	.LBB0_5
	jmp	.LBB0_8
.LBB0_5:                                # %while.body.4
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_6 Depth 2
	movb	231(%rsp), %dl                  # 1-byte Reload
	movl	224(%rsp), %ecx                 # 4-byte Reload
	movl	172(%rsp), %esi                 # 4-byte Reload
	movq	176(%rsp), %rax                 # 8-byte Reload
	movq	%rax, 112(%rsp)                 # 8-byte Spill
	movl	%esi, 124(%rsp)                 # 4-byte Spill
	movslq	%ecx, %rsi
	shlq	$2, %rsi
	movq	%rax, %rcx
	addq	%rsi, %rcx
	movq	%rcx, 128(%rsp)                 # 8-byte Spill
	xorl	%ecx, %ecx
	testb	$1, %dl
	movl	%ecx, 140(%rsp)                 # 4-byte Spill
	movq	%rax, 144(%rsp)                 # 8-byte Spill
	jne	.LBB0_6
	jmp	.LBB0_7
.LBB0_6:                                # %while.body.6
                                        #   Parent Loop BB0_5 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	144(%rsp), %rax                 # 8-byte Reload
	movl	140(%rsp), %ecx                 # 4-byte Reload
	movq	128(%rsp), %rdx                 # 8-byte Reload
	movl	124(%rsp), %esi                 # 4-byte Reload
	movl	%ecx, %edi
	shll	%edi
	subl	%edi, %esi
	movl	%esi, (%rax)
	addl	$1, %ecx
	addq	$4, %rax
	cmpq	%rdx, %rax
	movl	%ecx, 140(%rsp)                 # 4-byte Spill
	movq	%rax, 144(%rsp)                 # 8-byte Spill
	jne	.LBB0_6
.LBB0_7:                                # %while.end.7
                                        #   in Loop: Header=BB0_5 Depth=1
	movq	160(%rsp), %rdx                 # 8-byte Reload
	movq	112(%rsp), %rax                 # 8-byte Reload
	movl	124(%rsp), %ecx                 # 4-byte Reload
	addl	$1, %ecx
	addq	$4096, %rax                     # imm = 0x1000
	cmpq	%rdx, %rax
	movl	%ecx, 172(%rsp)                 # 4-byte Spill
	movq	%rax, 176(%rsp)                 # 8-byte Spill
	jne	.LBB0_5
.LBB0_8:                                # %while.end.5
	movq	152(%rsp), %rax                 # 8-byte Reload
	movq	232(%rsp), %rcx                 # 8-byte Reload
	movb	231(%rsp), %sil                 # 1-byte Reload
	movl	224(%rsp), %edi                 # 4-byte Reload
	movq	spl.global.result@GOTPCREL(%rip), %rdx
	movq	%rdx, 72(%rsp)                  # 8-byte Spill
	movslq	%edi, %r8
	shlq	$12, %r8
	movq	%rdx, %rdi
	addq	%r8, %rdi
	movq	%rdi, 80(%rsp)                  # 8-byte Spill
	testb	$1, %sil
	movq	%rdx, 88(%rsp)                  # 8-byte Spill
	movq	%rcx, 96(%rsp)                  # 8-byte Spill
	movq	%rax, 104(%rsp)                 # 8-byte Spill
	jne	.LBB0_9
	jmp	.LBB0_12
.LBB0_9:                                # %while.body.8
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_10 Depth 2
	movb	231(%rsp), %sil                 # 1-byte Reload
	movl	224(%rsp), %edi                 # 4-byte Reload
	movq	88(%rsp), %rdx                  # 8-byte Reload
	movq	96(%rsp), %rcx                  # 8-byte Reload
	movq	104(%rsp), %rax                 # 8-byte Reload
	movq	%rax, 16(%rsp)                  # 8-byte Spill
	movq	%rcx, 24(%rsp)                  # 8-byte Spill
	movq	%rdx, 32(%rsp)                  # 8-byte Spill
	movslq	%edi, %r8
	shlq	$2, %r8
	movq	%rdx, %rdi
	addq	%r8, %rdi
	movq	%rdi, 40(%rsp)                  # 8-byte Spill
	testb	$1, %sil
	movq	%rdx, 48(%rsp)                  # 8-byte Spill
	movq	%rcx, 56(%rsp)                  # 8-byte Spill
	movq	%rax, 64(%rsp)                  # 8-byte Spill
	jne	.LBB0_10
	jmp	.LBB0_11
.LBB0_10:                               # %while.body.10
                                        #   Parent Loop BB0_9 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	64(%rsp), %rax                  # 8-byte Reload
	movq	56(%rsp), %rcx                  # 8-byte Reload
	movq	48(%rsp), %rdx                  # 8-byte Reload
	movq	40(%rsp), %rsi                  # 8-byte Reload
	imull	$3, (%rcx), %edi
	addl	(%rax), %edi
	movl	%edi, (%rdx)
	addq	$4, %rdx
	addq	$4, %rcx
	addq	$4, %rax
	cmpq	%rsi, %rdx
	movq	%rdx, 48(%rsp)                  # 8-byte Spill
	movq	%rcx, 56(%rsp)                  # 8-byte Spill
	movq	%rax, 64(%rsp)                  # 8-byte Spill
	jne	.LBB0_10
.LBB0_11:                               # %while.end.11
                                        #   in Loop: Header=BB0_9 Depth=1
	movq	80(%rsp), %rsi                  # 8-byte Reload
	movq	16(%rsp), %rax                  # 8-byte Reload
	movq	24(%rsp), %rcx                  # 8-byte Reload
	movq	32(%rsp), %rdx                  # 8-byte Reload
	addq	$4096, %rdx                     # imm = 0x1000
	addq	$4096, %rcx                     # imm = 0x1000
	addq	$4096, %rax                     # imm = 0x1000
	cmpq	%rsi, %rdx
	movq	%rdx, 88(%rsp)                  # 8-byte Spill
	movq	%rcx, 96(%rsp)                  # 8-byte Spill
	movq	%rax, 104(%rsp)                 # 8-byte Spill
	jne	.LBB0_9
.LBB0_12:                               # %while.end.9
	movq	72(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %edi
	callq	write@PLT
	movq	72(%rsp), %rcx                  # 8-byte Reload
                                        # kill: def $edx killed $eax
	movl	224(%rsp), %eax                 # 4-byte Reload
	subl	$1, %eax
	movl	%eax, 12(%rsp)                  # 4-byte Spill
	movslq	%eax, %rdx
	movl	(%rcx,%rdx,4), %edi
	cltq
	callq	write@PLT
	movl	12(%rsp), %ecx                  # 4-byte Reload
	movq	spl.global.result@GOTPCREL(%rip), %rax
	movslq	%ecx, %rcx
	shlq	$12, %rcx
	addq	%rcx, %rax
	movq	%rax, (%rsp)                    # 8-byte Spill
	movl	(%rax), %edi
	callq	write@PLT
	movq	(%rsp), %rcx                    # 8-byte Reload
                                        # kill: def $edx killed $eax
	movl	12(%rsp), %eax                  # 4-byte Reload
	movslq	%eax, %rdx
	movl	(%rcx,%rdx,4), %edi
	cltq
	callq	write@PLT
	xorl	%eax, %eax
	addq	$264, %rsp                      # imm = 0x108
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
	.zero	4194304
	.size	spl.global.left, 4194304

	.type	spl.global.right,@object        # @spl.global.right
	.globl	spl.global.right
	.p2align	4, 0x0
spl.global.right:
	.zero	4194304
	.size	spl.global.right, 4194304

	.type	spl.global.result,@object       # @spl.global.result
	.globl	spl.global.result
	.p2align	4, 0x0
spl.global.result:
	.zero	4194304
	.size	spl.global.result, 4194304

	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
	.addrsig_sym spl.global.left
	.addrsig_sym spl.global.right
	.addrsig_sym spl.global.result
