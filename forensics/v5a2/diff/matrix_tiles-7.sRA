--- R/matrix_tiles-7.s	2026-12-14 18:40:52.037725308 +0800
+++ A/matrix_tiles-7.s	2026-12-14 18:40:59.661701789 +0800
@@ -9,23 +9,18 @@
 	subq	$216, %rsp
 	.cfi_def_cfa_offset 224
 	callq	read@PLT
-	movl	%eax, 152(%rsp)                 # 4-byte Spill
+	movl	%eax, 164(%rsp)                 # 4-byte Spill
 	callq	read@PLT
-	movl	%eax, 156(%rsp)                 # 4-byte Spill
+	movl	%eax, 168(%rsp)                 # 4-byte Spill
 	callq	read@PLT
-	movl	156(%rsp), %edx                 # 4-byte Reload
-	movl	%eax, 160(%rsp)                 # 4-byte Spill
+	movl	168(%rsp), %ecx                 # 4-byte Reload
+	movl	%eax, 172(%rsp)                 # 4-byte Spill
 	xorl	%eax, %eax
-	cmpl	%edx, %eax
+	cmpl	%ecx, %eax
 	setl	%sil
-	movb	%sil, 167(%rsp)                 # 1-byte Spill
+	movb	%sil, 179(%rsp)                 # 1-byte Spill
 	movq	spl.global.left@GOTPCREL(%rip), %rcx
 	movq	spl.global.right@GOTPCREL(%rip), %rax
-	movslq	%edx, %rdi
-	shlq	$8, %rdi
-	movq	%rcx, %rdx
-	addq	%rdi, %rdx
-	movq	%rdx, 168(%rsp)                 # 8-byte Spill
 	xorl	%edx, %edx
 	testb	$1, %sil
 	movl	%edx, 180(%rsp)                 # 4-byte Spill
@@ -36,37 +31,37 @@
 .LBB0_1:                                # %while.body.0
                                         # =>This Loop Header: Depth=1
                                         #     Child Loop BB0_2 Depth 2
-	movb	167(%rsp), %sil                 # 1-byte Reload
-	movl	156(%rsp), %edx                 # 4-byte Reload
+	movb	179(%rsp), %sil                 # 1-byte Reload
+	movl	168(%rsp), %edx                 # 4-byte Reload
 	movl	180(%rsp), %edi                 # 4-byte Reload
 	movq	184(%rsp), %rcx                 # 8-byte Reload
 	movq	192(%rsp), %rax                 # 8-byte Reload
-	movq	%rax, 96(%rsp)                  # 8-byte Spill
-	movq	%rcx, 104(%rsp)                 # 8-byte Spill
-	movl	%edi, 112(%rsp)                 # 4-byte Spill
+	movq	%rax, 104(%rsp)                 # 8-byte Spill
+	movq	%rcx, 112(%rsp)                 # 8-byte Spill
+	movl	%edi, 120(%rsp)                 # 4-byte Spill
 	imull	$0, %edi, %edi
-	movl	%edi, 116(%rsp)                 # 4-byte Spill
+	movl	%edi, 124(%rsp)                 # 4-byte Spill
 	movslq	%edx, %rdi
 	shlq	$2, %rdi
 	movq	%rcx, %rdx
 	addq	%rdi, %rdx
-	movq	%rdx, 120(%rsp)                 # 8-byte Spill
+	movq	%rdx, 128(%rsp)                 # 8-byte Spill
 	xorl	%edx, %edx
 	testb	$1, %sil
-	movl	%edx, 132(%rsp)                 # 4-byte Spill
-	movq	%rcx, 136(%rsp)                 # 8-byte Spill
-	movq	%rax, 144(%rsp)                 # 8-byte Spill
+	movl	%edx, 140(%rsp)                 # 4-byte Spill
+	movq	%rcx, 144(%rsp)                 # 8-byte Spill
+	movq	%rax, 152(%rsp)                 # 8-byte Spill
 	jne	.LBB0_2
 	jmp	.LBB0_3
 .LBB0_2:                                # %while.body.2
                                         #   Parent Loop BB0_1 Depth=1
                                         # =>  This Inner Loop Header: Depth=2
-	movq	144(%rsp), %rax                 # 8-byte Reload
-	movq	136(%rsp), %rcx                 # 8-byte Reload
-	movl	132(%rsp), %edx                 # 4-byte Reload
-	movq	120(%rsp), %rsi                 # 8-byte Reload
-	movl	112(%rsp), %edi                 # 4-byte Reload
-	movl	116(%rsp), %r8d                 # 4-byte Reload
+	movq	152(%rsp), %rax                 # 8-byte Reload
+	movq	144(%rsp), %rcx                 # 8-byte Reload
+	movl	140(%rsp), %edx                 # 4-byte Reload
+	movq	128(%rsp), %rsi                 # 8-byte Reload
+	movl	120(%rsp), %edi                 # 4-byte Reload
+	movl	124(%rsp), %r8d                 # 4-byte Reload
 	addl	%edx, %r8d
 	movl	%r8d, (%rcx)
 	imull	$13, %edx, %r8d
@@ -77,77 +72,74 @@
 	addq	$4, %rcx
 	addq	$4, %rax
 	cmpq	%rsi, %rcx
-	movl	%edx, 132(%rsp)                 # 4-byte Spill
-	movq	%rcx, 136(%rsp)                 # 8-byte Spill
-	movq	%rax, 144(%rsp)                 # 8-byte Spill
+	movl	%edx, 140(%rsp)                 # 4-byte Spill
+	movq	%rcx, 144(%rsp)                 # 8-byte Spill
+	movq	%rax, 152(%rsp)                 # 8-byte Spill
 	jne	.LBB0_2
 .LBB0_3:                                # %while.end.3
                                         #   in Loop: Header=BB0_1 Depth=1
-	movq	168(%rsp), %rsi                 # 8-byte Reload
-	movq	96(%rsp), %rax                  # 8-byte Reload
-	movq	104(%rsp), %rcx                 # 8-byte Reload
-	movl	112(%rsp), %edx                 # 4-byte Reload
+	movl	168(%rsp), %esi                 # 4-byte Reload
+	movq	104(%rsp), %rax                 # 8-byte Reload
+	movq	112(%rsp), %rcx                 # 8-byte Reload
+	movl	120(%rsp), %edx                 # 4-byte Reload
 	addl	$1, %edx
 	addq	$256, %rcx                      # imm = 0x100
 	addq	$256, %rax                      # imm = 0x100
-	cmpq	%rsi, %rcx
+	cmpl	%esi, %edx
 	movl	%edx, 180(%rsp)                 # 4-byte Spill
 	movq	%rcx, 184(%rsp)                 # 8-byte Spill
 	movq	%rax, 192(%rsp)                 # 8-byte Spill
-	jne	.LBB0_1
+	jl	.LBB0_1
 .LBB0_4:                                # %while.end.1
-	movl	152(%rsp), %ecx                 # 4-byte Reload
-	movl	156(%rsp), %edx                 # 4-byte Reload
+	movl	164(%rsp), %ecx                 # 4-byte Reload
+	movl	168(%rsp), %edx                 # 4-byte Reload
 	movl	$2, %eax
 	cmpl	%edx, %eax
 	setl	%al
-	movb	%al, 63(%rsp)                   # 1-byte Spill
+	movb	%al, 79(%rsp)                   # 1-byte Spill
 	movq	spl.global.left@GOTPCREL(%rip), %rax
 	addq	$512, %rax                      # imm = 0x200
-	movq	%rax, 64(%rsp)                  # 8-byte Spill
-	movq	spl.global.out@GOTPCREL(%rip), %rsi
-	addq	$512, %rsi                      # imm = 0x200
-	movq	%rsi, 72(%rsp)                  # 8-byte Spill
-	subl	$2, %edx
-	movslq	%edx, %rdx
-	shlq	$8, %rdx
-	addq	%rdx, %rax
 	movq	%rax, 80(%rsp)                  # 8-byte Spill
+	movq	spl.global.out@GOTPCREL(%rip), %rax
+	addq	$512, %rax                      # imm = 0x200
+	movq	%rax, 88(%rsp)                  # 8-byte Spill
 	xorl	%eax, %eax
 	cmpl	%ecx, %eax
 	movl	%eax, %ecx
-	movl	%ecx, 88(%rsp)                  # 4-byte Spill
-	movl	%eax, 92(%rsp)                  # 4-byte Spill
+	movl	%ecx, 96(%rsp)                  # 4-byte Spill
+	movl	%eax, 100(%rsp)                 # 4-byte Spill
 	jge	.LBB0_12
 .LBB0_5:                                # %while.body.4
                                         # =>This Loop Header: Depth=1
                                         #     Child Loop BB0_6 Depth 2
                                         #       Child Loop BB0_7 Depth 3
                                         #         Child Loop BB0_8 Depth 4
-	movq	64(%rsp), %rcx                  # 8-byte Reload
-	movl	160(%rsp), %r8d                 # 4-byte Reload
-	movl	156(%rsp), %esi                 # 4-byte Reload
-	movl	88(%rsp), %edi                  # 4-byte Reload
-	movl	92(%rsp), %eax                  # 4-byte Reload
-	movl	%eax, 24(%rsp)                  # 4-byte Spill
-	movl	%edi, 28(%rsp)                  # 4-byte Spill
+	movq	80(%rsp), %rcx                  # 8-byte Reload
+	movb	79(%rsp), %sil                  # 1-byte Reload
+	movl	172(%rsp), %r8d                 # 4-byte Reload
+	movl	168(%rsp), %r9d                 # 4-byte Reload
+	movl	96(%rsp), %edi                  # 4-byte Reload
+	movl	100(%rsp), %eax                 # 4-byte Reload
+	movl	%eax, 36(%rsp)                  # 4-byte Spill
+	movl	%edi, 40(%rsp)                  # 4-byte Spill
 	movl	%edi, %eax
 	cltd
-	idivl	%esi
-	movq	72(%rsp), %rax                  # 8-byte Reload
+	idivl	%r9d
+	movq	88(%rsp), %rax                  # 8-byte Reload
 	movl	%edx, %r9d
-	movb	63(%rsp), %dl                   # 1-byte Reload
-	movl	%r9d, 32(%rsp)                  # 4-byte Spill
-	movq	spl.global.left@GOTPCREL(%rip), %rsi
+	movl	%r9d, 44(%rsp)                  # 4-byte Spill
+	movq	spl.global.left@GOTPCREL(%rip), %rdx
 	movslq	%r9d, %r9
 	shlq	$8, %r9
-	addq	%r9, %rsi
+	addq	%r9, %rdx
 	addl	%r8d, %edi
-	movl	%edi, 36(%rsp)                  # 4-byte Spill
-	movl	%edi, (%rsi)
-	testb	$1, %dl
-	movq	%rcx, 40(%rsp)                  # 8-byte Spill
-	movq	%rax, 48(%rsp)                  # 8-byte Spill
+	movl	%edi, 48(%rsp)                  # 4-byte Spill
+	movl	%edi, (%rdx)
+	movl	$2, %edx
+	testb	$1, %sil
+	movl	%edx, 52(%rsp)                  # 4-byte Spill
+	movq	%rcx, 56(%rsp)                  # 8-byte Spill
+	movq	%rax, 64(%rsp)                  # 8-byte Spill
 	jne	.LBB0_6
 	jmp	.LBB0_11
 .LBB0_6:                                # %while.body.6
@@ -155,11 +147,13 @@
                                         # =>  This Loop Header: Depth=2
                                         #       Child Loop BB0_7 Depth 3
                                         #         Child Loop BB0_8 Depth 4
-	movb	167(%rsp), %al                  # 1-byte Reload
-	movq	40(%rsp), %rcx                  # 8-byte Reload
-	movq	48(%rsp), %rdx                  # 8-byte Reload
-	movq	%rdx, 8(%rsp)                   # 8-byte Spill
-	movq	%rcx, 16(%rsp)                  # 8-byte Spill
+	movb	179(%rsp), %al                  # 1-byte Reload
+	movl	52(%rsp), %ecx                  # 4-byte Reload
+	movq	56(%rsp), %rdx                  # 8-byte Reload
+	movq	64(%rsp), %rsi                  # 8-byte Reload
+	movq	%rsi, 16(%rsp)                  # 8-byte Spill
+	movq	%rdx, 24(%rsp)                  # 8-byte Spill
+	movl	%ecx, 32(%rsp)                  # 4-byte Spill
 	movl	$0, 212(%rsp)
 	testb	$1, %al
 	jne	.LBB0_7
@@ -169,11 +163,11 @@
                                         #     Parent Loop BB0_6 Depth=2
                                         # =>    This Loop Header: Depth=3
                                         #         Child Loop BB0_8 Depth 4
-	movb	167(%rsp), %al                  # 1-byte Reload
+	movb	179(%rsp), %al                  # 1-byte Reload
 	movl	$0, 208(%rsp)
 	movl	$0, 204(%rsp)
 	movl	212(%rsp), %ecx
-	movl	%ecx, 4(%rsp)                   # 4-byte Spill
+	movl	%ecx, 12(%rsp)                  # 4-byte Spill
 	testb	$1, %al
 	jne	.LBB0_8
 	jmp	.LBB0_9
@@ -182,9 +176,9 @@
                                         #     Parent Loop BB0_6 Depth=2
                                         #       Parent Loop BB0_7 Depth=3
                                         # =>      This Inner Loop Header: Depth=4
-	movl	156(%rsp), %ecx                 # 4-byte Reload
-	movl	4(%rsp), %r8d                   # 4-byte Reload
-	movq	16(%rsp), %rsi                  # 8-byte Reload
+	movl	168(%rsp), %ecx                 # 4-byte Reload
+	movl	12(%rsp), %r8d                  # 4-byte Reload
+	movq	24(%rsp), %rsi                  # 8-byte Reload
 	movl	204(%rsp), %edx
 	movl	208(%rsp), %eax
 	movslq	%eax, %rdi
@@ -203,8 +197,8 @@
 	jl	.LBB0_8
 .LBB0_9:                                # %while.end.11
                                         #   in Loop: Header=BB0_7 Depth=3
-	movl	156(%rsp), %ecx                 # 4-byte Reload
-	movq	8(%rsp), %rdx                   # 8-byte Reload
+	movl	168(%rsp), %ecx                 # 4-byte Reload
+	movq	16(%rsp), %rdx                  # 8-byte Reload
 	movl	212(%rsp), %eax
 	movl	204(%rsp), %edi
 	movslq	%eax, %rsi
@@ -215,45 +209,48 @@
 	jl	.LBB0_7
 .LBB0_10:                               # %while.end.9
                                         #   in Loop: Header=BB0_6 Depth=2
-	movq	80(%rsp), %rdx                  # 8-byte Reload
-	movq	8(%rsp), %rax                   # 8-byte Reload
-	movq	16(%rsp), %rcx                  # 8-byte Reload
+	movl	168(%rsp), %esi                 # 4-byte Reload
+	movq	16(%rsp), %rax                  # 8-byte Reload
+	movq	24(%rsp), %rcx                  # 8-byte Reload
+	movl	32(%rsp), %edx                  # 4-byte Reload
+	addl	$1, %edx
 	addq	$256, %rcx                      # imm = 0x100
 	addq	$256, %rax                      # imm = 0x100
-	cmpq	%rdx, %rcx
-	movq	%rcx, 40(%rsp)                  # 8-byte Spill
-	movq	%rax, 48(%rsp)                  # 8-byte Spill
-	jne	.LBB0_6
+	cmpl	%esi, %edx
+	movl	%edx, 52(%rsp)                  # 4-byte Spill
+	movq	%rcx, 56(%rsp)                  # 8-byte Spill
+	movq	%rax, 64(%rsp)                  # 8-byte Spill
+	jl	.LBB0_6
 .LBB0_11:                               # %while.end.7
                                         #   in Loop: Header=BB0_5 Depth=1
-	movl	28(%rsp), %ecx                  # 4-byte Reload
-	movl	156(%rsp), %edi                 # 4-byte Reload
-	movl	36(%rsp), %eax                  # 4-byte Reload
-	movl	32(%rsp), %edx                  # 4-byte Reload
+	movl	40(%rsp), %ecx                  # 4-byte Reload
+	movl	168(%rsp), %edi                 # 4-byte Reload
+	movl	48(%rsp), %eax                  # 4-byte Reload
+	movl	44(%rsp), %edx                  # 4-byte Reload
 	movq	spl.global.out@GOTPCREL(%rip), %rsi
 	movslq	%edx, %rdx
 	shlq	$8, %rdx
 	addq	%rdx, %rsi
 	cltd
 	idivl	%edi
-	movl	24(%rsp), %eax                  # 4-byte Reload
+	movl	36(%rsp), %eax                  # 4-byte Reload
 	movl	%edx, %edi
-	movl	152(%rsp), %edx                 # 4-byte Reload
+	movl	164(%rsp), %edx                 # 4-byte Reload
 	movslq	%edi, %rdi
 	addl	(%rsi,%rdi,4), %eax
 	addl	$1, %ecx
 	cmpl	%edx, %ecx
-	movl	%ecx, 88(%rsp)                  # 4-byte Spill
-	movl	%eax, 92(%rsp)                  # 4-byte Spill
+	movl	%ecx, 96(%rsp)                  # 4-byte Spill
+	movl	%eax, 100(%rsp)                 # 4-byte Spill
 	jl	.LBB0_5
 .LBB0_12:                               # %while.end.5
-	movl	92(%rsp), %edi                  # 4-byte Reload
+	movl	100(%rsp), %edi                 # 4-byte Reload
 	callq	write@PLT
 	movq	spl.global.out@GOTPCREL(%rip), %rax
 	movl	(%rax), %edi
 	callq	write@PLT
                                         # kill: def $ecx killed $eax
-	movl	156(%rsp), %eax                 # 4-byte Reload
+	movl	168(%rsp), %eax                 # 4-byte Reload
 	subl	$1, %eax
 	movq	spl.global.out@GOTPCREL(%rip), %rcx
 	movslq	%eax, %rdx
