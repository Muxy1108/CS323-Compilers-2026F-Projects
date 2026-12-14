--- R/padded-15.s	2026-12-14 18:41:04.993483202 +0800
+++ A/padded-15.s	2026-12-14 18:41:00.753701798 +0800
@@ -28,12 +28,11 @@
 	movl	%esi, 56(%rsp)                  # 4-byte Spill
 	movl	%eax, %edx
 	addl	%esi, %edx
-	movl	$1, %esi
-	cmpl	%eax, %esi
-	setl	%sil
-	movb	%sil, 63(%rsp)                  # 1-byte Spill
-	addl	$2, %edx
-	movl	%edx, 64(%rsp)                  # 4-byte Spill
+	movl	%edx, 60(%rsp)                  # 4-byte Spill
+	movl	$1, %edx
+	cmpl	%eax, %edx
+	setl	%dl
+	movb	%dl, 67(%rsp)                   # 1-byte Spill
 	subl	$1, %eax
 	movl	%eax, 68(%rsp)                  # 4-byte Spill
 	xorl	%eax, %eax
@@ -45,84 +44,82 @@
 .LBB0_1:                                # %while.body.0
                                         # =>This Loop Header: Depth=1
                                         #     Child Loop BB0_2 Depth 2
-	movb	63(%rsp), %dil                  # 1-byte Reload
+	movl	60(%rsp), %edx                  # 4-byte Reload
+	movb	67(%rsp), %dil                  # 1-byte Reload
 	movl	68(%rsp), %r8d                  # 4-byte Reload
-	movl	64(%rsp), %r9d                  # 4-byte Reload
-	movl	56(%rsp), %edx                  # 4-byte Reload
+	movl	56(%rsp), %ecx                  # 4-byte Reload
 	movl	72(%rsp), %r11d                 # 4-byte Reload
 	movl	76(%rsp), %esi                  # 4-byte Reload
 	movl	%r11d, 4(%rsp)                  # 4-byte Spill
-	movslq	%r11d, %rax
-	movabsq	$2216757315, %r10               # imm = 0x84210843
-	movq	%rax, %rcx
-	imulq	%r10, %rcx
-	sarq	$36, %rcx
-                                        # kill: def $ecx killed $ecx killed $rcx
+	movslq	%r11d, %r10
+	movabsq	$2216757315, %r9                # imm = 0x84210843
+	movq	%r10, %rax
+	imulq	%r9, %rax
+	sarq	$36, %rax
+                                        # kill: def $eax killed $eax killed $rax
 	movl	%r11d, %ebx
 	sarl	$31, %ebx
-	subl	%ebx, %ecx
-	imull	$31, %ecx, %r10d
-	movl	%r11d, %ecx
-	subl	%r10d, %ecx
-	movl	%r11d, %r10d
-	addl	%edx, %r10d
-	movslq	%r10d, %rdx
+	subl	%ebx, %eax
+	imull	$31, %eax, %r9d
+	movl	%r11d, %eax
+	subl	%r9d, %eax
+	movl	%r11d, %r9d
+	addl	%ecx, %r9d
+	movslq	%r9d, %rcx
 	movabsq	$2216757315, %r14               # imm = 0x84210843
-	imulq	%r14, %rdx
-	sarq	$36, %rdx
-                                        # kill: def $edx killed $edx killed $rdx
-	movl	%r10d, %ebp
-	sarl	$31, %ebp
-	subl	%ebp, %edx
-	imull	$31, %edx, %edx
-	subl	%edx, %r10d
-	movq	spl.global.x@GOTPCREL(%rip), %rdx
-	movslq	%ecx, %rcx
-	imulq	$524, %rcx, %rcx                # imm = 0x20C
-	addq	%rcx, %rdx
-	imulq	$1808407283, %rax, %rcx         # imm = 0x6BCA1AF3
-	sarq	$35, %rcx
+	imulq	%r14, %rcx
+	sarq	$36, %rcx
                                         # kill: def $ecx killed $ecx killed $rcx
-	subl	%ebx, %ecx
-	imull	$19, %ecx, %ebp
-	movl	%r11d, %ecx
+	movl	%r9d, %ebp
+	sarl	$31, %ebp
 	subl	%ebp, %ecx
+	imull	$31, %ecx, %ecx
+	subl	%ecx, %r9d
+	movq	spl.global.x@GOTPCREL(%rip), %rcx
+	cltq
+	imulq	$524, %rax, %rax                # imm = 0x20C
+	addq	%rax, %rcx
+	imulq	$1808407283, %r10, %rax         # imm = 0x6BCA1AF3
+	sarq	$35, %rax
+                                        # kill: def $eax killed $eax killed $rax
+	subl	%ebx, %eax
+	imull	$19, %eax, %ebp
+	movl	%r11d, %eax
+	subl	%ebp, %eax
 	movl	%r11d, %ebp
 	addl	%esi, %ebp
-	movslq	%ecx, %rcx
-	movl	%ebp, (%rdx,%rcx,4)
-	movq	spl.global.y@GOTPCREL(%rip), %rcx
-	movslq	%r10d, %r14
+	cltq
+	movl	%ebp, (%rcx,%rax,4)
+	movq	spl.global.y@GOTPCREL(%rip), %rax
+	movslq	%r9d, %r14
 	imulq	$524, %r14, %r14                # imm = 0x20C
-	addq	%r14, %rcx
+	addq	%r14, %rax
+	movq	%rax, 8(%rsp)                   # 8-byte Spill
 	movabsq	$2987803337, %r14               # imm = 0xB21642C9
-	imulq	%r14, %rax
-	sarq	$36, %rax
-                                        # kill: def $eax killed $eax killed $rax
-	subl	%ebx, %eax
-	imull	$23, %eax, %ebx
-	movl	%r11d, %eax
-	subl	%ebx, %eax
+	imulq	%r14, %r10
+	sarq	$36, %r10
+                                        # kill: def $r10d killed $r10d killed $r10
+	subl	%ebx, %r10d
+	imull	$23, %r10d, %ebx
+	movl	%r11d, %r10d
+	subl	%ebx, %r10d
 	subl	%esi, %r11d
-	cltq
-	movl	%r11d, (%rcx,%rax,4)
-	movq	spl.global.x@GOTPCREL(%rip), %rax
 	movslq	%r10d, %r10
-	imulq	$524, %r10, %r10                # imm = 0x20C
-	addq	%r10, %rax
-	addq	$4, %rdx
+	movl	%r11d, (%rax,%r10,4)
+	movq	spl.global.x@GOTPCREL(%rip), %rax
 	movslq	%r9d, %r9
-	shlq	$2, %r9
-	addq	%r9, %rcx
+	imulq	$524, %r9, %r9                  # imm = 0x20C
+	addq	%r9, %rax
+	addq	$4, %rcx
 	addq	$8, %rax
 	movslq	%r8d, %r9
 	shlq	$2, %r9
-	movq	%rdx, %r8
+	movq	%rcx, %r8
 	addq	%r9, %r8
-	movq	%r8, 8(%rsp)                    # 8-byte Spill
+	movq	%r8, 16(%rsp)                   # 8-byte Spill
 	testb	$1, %dil
-	movl	%esi, 20(%rsp)                  # 4-byte Spill
-	movq	%rdx, 24(%rsp)                  # 8-byte Spill
+	movl	%esi, 24(%rsp)                  # 4-byte Spill
+	movl	%edx, 28(%rsp)                  # 4-byte Spill
 	movq	%rcx, 32(%rsp)                  # 8-byte Spill
 	movq	%rax, 40(%rsp)                  # 8-byte Spill
 	jne	.LBB0_2
@@ -132,19 +129,23 @@
                                         # =>  This Inner Loop Header: Depth=2
 	movq	40(%rsp), %rax                  # 8-byte Reload
 	movq	32(%rsp), %rcx                  # 8-byte Reload
-	movq	24(%rsp), %rdx                  # 8-byte Reload
-	movl	20(%rsp), %esi                  # 4-byte Reload
-	movq	8(%rsp), %rdi                   # 8-byte Reload
-	addl	(%rdx), %esi
-	movl	(%rcx), %r8d
+	movl	28(%rsp), %edx                  # 4-byte Reload
+	movl	24(%rsp), %esi                  # 4-byte Reload
+	movq	16(%rsp), %rdi                  # 8-byte Reload
+	movq	8(%rsp), %r8                    # 8-byte Reload
+	addl	(%rcx), %esi
+	movl	%edx, %r9d
+	addl	$2, %r9d
+	movslq	%r9d, %r9
+	movl	(%r8,%r9,4), %r8d
 	imull	(%rax), %r8d
 	addl	%r8d, %esi
-	addq	$4, %rdx
-	addq	$-4, %rcx
+	subl	$1, %edx
+	addq	$4, %rcx
 	addq	$4, %rax
-	cmpq	%rdi, %rdx
-	movl	%esi, 20(%rsp)                  # 4-byte Spill
-	movq	%rdx, 24(%rsp)                  # 8-byte Spill
+	cmpq	%rdi, %rcx
+	movl	%esi, 24(%rsp)                  # 4-byte Spill
+	movl	%edx, 28(%rsp)                  # 4-byte Spill
 	movq	%rcx, 32(%rsp)                  # 8-byte Spill
 	movq	%rax, 40(%rsp)                  # 8-byte Spill
 	jne	.LBB0_2
@@ -152,7 +153,7 @@
                                         #   in Loop: Header=BB0_1 Depth=1
 	movl	48(%rsp), %edx                  # 4-byte Reload
 	movl	4(%rsp), %ecx                   # 4-byte Reload
-	movl	20(%rsp), %eax                  # 4-byte Reload
+	movl	24(%rsp), %eax                  # 4-byte Reload
 	addl	$1, %ecx
 	cmpl	%edx, %ecx
 	movl	%ecx, 72(%rsp)                  # 4-byte Spill
