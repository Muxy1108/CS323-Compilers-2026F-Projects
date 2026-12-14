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
	movl	%ecx, 232(%rsp)                 # 4-byte Spill
	xorl	%eax, %eax
	cmpl	%ecx, %eax
	setl	%dl
	movb	%dl, 239(%rsp)                  # 1-byte Spill
	movq	spl.global.left@GOTPCREL(%rip), %rax
	movq	%rax, 240(%rsp)                 # 8-byte Spill
	xorl	%ecx, %ecx
	testb	$1, %dl
	movl	%ecx, 252(%rsp)                 # 4-byte Spill
	movq	%rax, 256(%rsp)                 # 8-byte Spill
	jne	.LBB0_1
	jmp	.LBB0_4
.LBB0_1:                                # %while.body.0
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_2 Depth 2
	movb	239(%rsp), %dl                  # 1-byte Reload
	movl	232(%rsp), %ecx                 # 4-byte Reload
	movl	252(%rsp), %esi                 # 4-byte Reload
	movq	256(%rsp), %rax                 # 8-byte Reload
	movq	%rax, 192(%rsp)                 # 8-byte Spill
	movl	%esi, 200(%rsp)                 # 4-byte Spill
	imull	$3, %esi, %esi
	movl	%esi, 204(%rsp)                 # 4-byte Spill
	movslq	%ecx, %rsi
	shlq	$2, %rsi
	movq	%rax, %rcx
	addq	%rsi, %rcx
	movq	%rcx, 208(%rsp)                 # 8-byte Spill
	xorl	%ecx, %ecx
	testb	$1, %dl
	movl	%ecx, 220(%rsp)                 # 4-byte Spill
	movq	%rax, 224(%rsp)                 # 8-byte Spill
	jne	.LBB0_2
	jmp	.LBB0_3
.LBB0_2:                                # %while.body.2
                                        #   Parent Loop BB0_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	224(%rsp), %rax                 # 8-byte Reload
	movl	220(%rsp), %ecx                 # 4-byte Reload
	movq	208(%rsp), %rdx                 # 8-byte Reload
	movl	204(%rsp), %esi                 # 4-byte Reload
	addl	%ecx, %esi
	movl	%esi, (%rax)
	addl	$1, %ecx
	addq	$4, %rax
	cmpq	%rdx, %rax
	movl	%ecx, 220(%rsp)                 # 4-byte Spill
	movq	%rax, 224(%rsp)                 # 8-byte Spill
	jne	.LBB0_2
.LBB0_3:                                # %while.end.3
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	232(%rsp), %edx                 # 4-byte Reload
	movq	192(%rsp), %rax                 # 8-byte Reload
	movl	200(%rsp), %ecx                 # 4-byte Reload
	addl	$1, %ecx
	addq	$4096, %rax                     # imm = 0x1000
	cmpl	%edx, %ecx
	movl	%ecx, 252(%rsp)                 # 4-byte Spill
	movq	%rax, 256(%rsp)                 # 8-byte Spill
	jl	.LBB0_1
.LBB0_4:                                # %while.end.1
	movb	239(%rsp), %dl                  # 1-byte Reload
	movq	spl.global.right@GOTPCREL(%rip), %rax
	movq	%rax, 168(%rsp)                 # 8-byte Spill
	xorl	%ecx, %ecx
	testb	$1, %dl
	movl	%ecx, 180(%rsp)                 # 4-byte Spill
	movq	%rax, 184(%rsp)                 # 8-byte Spill
	jne	.LBB0_5
	jmp	.LBB0_8
.LBB0_5:                                # %while.body.4
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_6 Depth 2
	movb	239(%rsp), %dl                  # 1-byte Reload
	movl	232(%rsp), %ecx                 # 4-byte Reload
	movl	180(%rsp), %esi                 # 4-byte Reload
	movq	184(%rsp), %rax                 # 8-byte Reload
	movq	%rax, 128(%rsp)                 # 8-byte Spill
	movl	%esi, 140(%rsp)                 # 4-byte Spill
	movslq	%ecx, %rsi
	shlq	$2, %rsi
	movq	%rax, %rcx
	addq	%rsi, %rcx
	movq	%rcx, 144(%rsp)                 # 8-byte Spill
	xorl	%ecx, %ecx
	testb	$1, %dl
	movl	%ecx, 156(%rsp)                 # 4-byte Spill
	movq	%rax, 160(%rsp)                 # 8-byte Spill
	jne	.LBB0_6
	jmp	.LBB0_7
.LBB0_6:                                # %while.body.6
                                        #   Parent Loop BB0_5 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	160(%rsp), %rax                 # 8-byte Reload
	movl	156(%rsp), %ecx                 # 4-byte Reload
	movq	144(%rsp), %rdx                 # 8-byte Reload
	movl	140(%rsp), %esi                 # 4-byte Reload
	movl	%ecx, %edi
	shll	%edi
	subl	%edi, %esi
	movl	%esi, (%rax)
	addl	$1, %ecx
	addq	$4, %rax
	cmpq	%rdx, %rax
	movl	%ecx, 156(%rsp)                 # 4-byte Spill
	movq	%rax, 160(%rsp)                 # 8-byte Spill
	jne	.LBB0_6
.LBB0_7:                                # %while.end.7
                                        #   in Loop: Header=BB0_5 Depth=1
	movl	232(%rsp), %edx                 # 4-byte Reload
	movq	128(%rsp), %rax                 # 8-byte Reload
	movl	140(%rsp), %ecx                 # 4-byte Reload
	addl	$1, %ecx
	addq	$4096, %rax                     # imm = 0x1000
	cmpl	%edx, %ecx
	movl	%ecx, 180(%rsp)                 # 4-byte Spill
	movq	%rax, 184(%rsp)                 # 8-byte Spill
	jl	.LBB0_5
.LBB0_8:                                # %while.end.5
	movq	168(%rsp), %rax                 # 8-byte Reload
	movq	240(%rsp), %rcx                 # 8-byte Reload
	movb	239(%rsp), %dil                 # 1-byte Reload
	movq	spl.global.result@GOTPCREL(%rip), %rdx
	movq	%rdx, 88(%rsp)                  # 8-byte Spill
	xorl	%esi, %esi
	testb	$1, %dil
	movl	%esi, 100(%rsp)                 # 4-byte Spill
	movq	%rdx, 104(%rsp)                 # 8-byte Spill
	movq	%rcx, 112(%rsp)                 # 8-byte Spill
	movq	%rax, 120(%rsp)                 # 8-byte Spill
	jne	.LBB0_9
	jmp	.LBB0_12
.LBB0_9:                                # %while.body.8
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_10 Depth 2
	movb	239(%rsp), %sil                 # 1-byte Reload
	movl	232(%rsp), %edi                 # 4-byte Reload
	movl	100(%rsp), %r8d                 # 4-byte Reload
	movq	104(%rsp), %rdx                 # 8-byte Reload
	movq	112(%rsp), %rcx                 # 8-byte Reload
	movq	120(%rsp), %rax                 # 8-byte Reload
	movq	%rax, 24(%rsp)                  # 8-byte Spill
	movq	%rcx, 32(%rsp)                  # 8-byte Spill
	movq	%rdx, 40(%rsp)                  # 8-byte Spill
	movl	%r8d, 52(%rsp)                  # 4-byte Spill
	movslq	%edi, %r8
	shlq	$2, %r8
	movq	%rdx, %rdi
	addq	%r8, %rdi
	movq	%rdi, 56(%rsp)                  # 8-byte Spill
	testb	$1, %sil
	movq	%rdx, 64(%rsp)                  # 8-byte Spill
	movq	%rcx, 72(%rsp)                  # 8-byte Spill
	movq	%rax, 80(%rsp)                  # 8-byte Spill
	jne	.LBB0_10
	jmp	.LBB0_11
.LBB0_10:                               # %while.body.10
                                        #   Parent Loop BB0_9 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	80(%rsp), %rax                  # 8-byte Reload
	movq	72(%rsp), %rcx                  # 8-byte Reload
	movq	64(%rsp), %rdx                  # 8-byte Reload
	movq	56(%rsp), %rsi                  # 8-byte Reload
	imull	$3, (%rcx), %edi
	addl	(%rax), %edi
	movl	%edi, (%rdx)
	addq	$4, %rdx
	addq	$4, %rcx
	addq	$4, %rax
	cmpq	%rsi, %rdx
	movq	%rdx, 64(%rsp)                  # 8-byte Spill
	movq	%rcx, 72(%rsp)                  # 8-byte Spill
	movq	%rax, 80(%rsp)                  # 8-byte Spill
	jne	.LBB0_10
.LBB0_11:                               # %while.end.11
                                        #   in Loop: Header=BB0_9 Depth=1
	movl	232(%rsp), %edi                 # 4-byte Reload
	movq	24(%rsp), %rax                  # 8-byte Reload
	movq	32(%rsp), %rcx                  # 8-byte Reload
	movq	40(%rsp), %rdx                  # 8-byte Reload
	movl	52(%rsp), %esi                  # 4-byte Reload
	addl	$1, %esi
	addq	$4096, %rdx                     # imm = 0x1000
	addq	$4096, %rcx                     # imm = 0x1000
	addq	$4096, %rax                     # imm = 0x1000
	cmpl	%edi, %esi
	movl	%esi, 100(%rsp)                 # 4-byte Spill
	movq	%rdx, 104(%rsp)                 # 8-byte Spill
	movq	%rcx, 112(%rsp)                 # 8-byte Spill
	movq	%rax, 120(%rsp)                 # 8-byte Spill
	jl	.LBB0_9
.LBB0_12:                               # %while.end.9
	movq	88(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %edi
	callq	write@PLT
	movq	88(%rsp), %rcx                  # 8-byte Reload
                                        # kill: def $edx killed $eax
	movl	232(%rsp), %eax                 # 4-byte Reload
	subl	$1, %eax
	movl	%eax, 20(%rsp)                  # 4-byte Spill
	movslq	%eax, %rdx
	movl	(%rcx,%rdx,4), %edi
	cltq
	callq	write@PLT
	movl	20(%rsp), %ecx                  # 4-byte Reload
	movq	spl.global.result@GOTPCREL(%rip), %rax
	movslq	%ecx, %rcx
	shlq	$12, %rcx
	addq	%rcx, %rax
	movq	%rax, 8(%rsp)                   # 8-byte Spill
	movl	(%rax), %edi
	callq	write@PLT
	movq	8(%rsp), %rcx                   # 8-byte Reload
                                        # kill: def $edx killed $eax
	movl	20(%rsp), %eax                  # 4-byte Reload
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
