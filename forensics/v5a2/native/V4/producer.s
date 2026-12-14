	.text
	.file	"producer.spl.ll"
	.globl	main0                           # -- Begin function main0
	.p2align	4, 0x90
	.type	main0,@function
main0:                                  # @main0
	.cfi_startproc
# %bb.0:                                # %entry
	subq	$184, %rsp
	.cfi_def_cfa_offset 192
	callq	read@PLT
	movl	%eax, 128(%rsp)                 # 4-byte Spill
	callq	read@PLT
	movl	%eax, 132(%rsp)                 # 4-byte Spill
	movq	spl.global.a@GOTPCREL(%rip), %rsi
	movq	%rsi, %rax
	addq	$16384, %rax                    # imm = 0x4000
	movq	%rax, 136(%rsp)                 # 8-byte Spill
	movq	spl.global.b@GOTPCREL(%rip), %rdx
	movq	spl.global.c@GOTPCREL(%rip), %rcx
	movq	spl.global.d@GOTPCREL(%rip), %rax
	xorl	%edi, %edi
	movl	%edi, 148(%rsp)                 # 4-byte Spill
	movq	%rsi, 152(%rsp)                 # 8-byte Spill
	movq	%rdx, 160(%rsp)                 # 8-byte Spill
	movq	%rcx, 168(%rsp)                 # 8-byte Spill
	movq	%rax, 176(%rsp)                 # 8-byte Spill
.LBB0_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movq	176(%rsp), %rax                 # 8-byte Reload
	movq	168(%rsp), %rcx                 # 8-byte Reload
	movq	160(%rsp), %rdx                 # 8-byte Reload
	movq	152(%rsp), %rsi                 # 8-byte Reload
	movl	148(%rsp), %r10d                # 4-byte Reload
	movq	136(%rsp), %r8                  # 8-byte Reload
	movl	132(%rsp), %r9d                 # 4-byte Reload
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
	movl	%edi, 148(%rsp)                 # 4-byte Spill
	movq	%rsi, 152(%rsp)                 # 8-byte Spill
	movq	%rdx, 160(%rsp)                 # 8-byte Spill
	movq	%rcx, 168(%rsp)                 # 8-byte Spill
	movq	%rax, 176(%rsp)                 # 8-byte Spill
	jne	.LBB0_1
# %bb.2:                                # %while.end.1
	movl	128(%rsp), %ecx                 # 4-byte Reload
	movl	132(%rsp), %edx                 # 4-byte Reload
	xorl	%eax, %eax
	cmpl	%edx, %eax
	setl	%al
	movb	%al, 119(%rsp)                  # 1-byte Spill
	xorl	%eax, %eax
	cmpl	%ecx, %eax
	movl	%eax, %ecx
	movl	%ecx, 120(%rsp)                 # 4-byte Spill
	movl	%eax, 124(%rsp)                 # 4-byte Spill
	jge	.LBB0_8
.LBB0_3:                                # %while.body.2
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_4 Depth 2
                                        #     Child Loop BB0_10 Depth 2
                                        #     Child Loop BB0_12 Depth 2
	movb	119(%rsp), %cl                  # 1-byte Reload
	movl	120(%rsp), %eax                 # 4-byte Reload
	movl	124(%rsp), %edx                 # 4-byte Reload
	movl	%edx, 104(%rsp)                 # 4-byte Spill
	movl	%eax, 108(%rsp)                 # 4-byte Spill
	xorl	%eax, %eax
	testb	$1, %cl
	movl	%eax, 112(%rsp)                 # 4-byte Spill
	jne	.LBB0_4
	jmp	.LBB0_5
.LBB0_4:                                # %while.body.4
                                        #   Parent Loop BB0_3 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movl	132(%rsp), %ecx                 # 4-byte Reload
	movl	112(%rsp), %eax                 # 4-byte Reload
	movl	%eax, 96(%rsp)                  # 4-byte Spill
	addl	$1, %eax
	movl	%eax, 100(%rsp)                 # 4-byte Spill
	cmpl	%ecx, %eax
	jl	.LBB0_13
	jmp	.LBB0_14
.LBB0_5:                                # %while.end.5
                                        #   in Loop: Header=BB0_3 Depth=1
	movl	104(%rsp), %eax                 # 4-byte Reload
	movb	119(%rsp), %cl                  # 1-byte Reload
	testb	$1, %cl
	movl	%eax, 92(%rsp)                  # 4-byte Spill
	jne	.LBB0_6
	jmp	.LBB0_7
.LBB0_6:                                # %while.body.6
                                        #   in Loop: Header=BB0_3 Depth=1
	movl	104(%rsp), %ecx                 # 4-byte Reload
	movl	132(%rsp), %edx                 # 4-byte Reload
	xorl	%eax, %eax
	cmpl	$8, %edx
	movl	%ecx, 84(%rsp)                  # 4-byte Spill
	movl	%eax, 88(%rsp)                  # 4-byte Spill
	jge	.LBB0_9
	jmp	.LBB0_12
.LBB0_7:                                # %while.end.7
                                        #   in Loop: Header=BB0_3 Depth=1
	movl	128(%rsp), %edx                 # 4-byte Reload
	movl	108(%rsp), %ecx                 # 4-byte Reload
	movl	92(%rsp), %eax                  # 4-byte Reload
	addl	$1, %ecx
	cmpl	%edx, %ecx
	movl	%ecx, 120(%rsp)                 # 4-byte Spill
	movl	%eax, 124(%rsp)                 # 4-byte Spill
	jl	.LBB0_3
.LBB0_8:                                # %while.end.3
	movl	124(%rsp), %edi                 # 4-byte Reload
	addl	$1, %edi
	addl	$2, %edi
	addl	$3, %edi
	callq	write@PLT
                                        # kill: def $ecx killed $eax
	movl	132(%rsp), %eax                 # 4-byte Reload
	subl	$1, %eax
	movq	spl.global.a@GOTPCREL(%rip), %rcx
	movslq	%eax, %rdx
	movl	(%rcx,%rdx,4), %edi
	cltq
	callq	write@PLT
	xorl	%eax, %eax
	addq	$184, %rsp
	.cfi_def_cfa_offset 8
	retq
.LBB0_9:                                # %simd.init.82
                                        #   in Loop: Header=BB0_3 Depth=1
	.cfi_def_cfa_offset 192
	xorps	%xmm1, %xmm1
	movaps	%xmm1, %xmm0
	xorl	%eax, %eax
	movl	%eax, 44(%rsp)                  # 4-byte Spill
	movaps	%xmm1, 48(%rsp)                 # 16-byte Spill
	movaps	%xmm0, 64(%rsp)                 # 16-byte Spill
	jmp	.LBB0_10
.LBB0_10:                               # %partial.81
                                        #   Parent Loop BB0_3 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movaps	64(%rsp), %xmm0                 # 16-byte Reload
	movaps	48(%rsp), %xmm1                 # 16-byte Reload
	movl	44(%rsp), %eax                  # 4-byte Reload
	movl	132(%rsp), %ecx                 # 4-byte Reload
	movslq	%eax, %rsi
	movq	spl.global.a@GOTPCREL(%rip), %rdx
	movups	(%rdx,%rsi,4), %xmm5
	movups	16(%rdx,%rsi,4), %xmm4
	movaps	%xmm4, %xmm3
	movaps	%xmm5, %xmm2
	paddd	%xmm2, %xmm2
	paddd	%xmm5, %xmm2
	paddd	%xmm3, %xmm3
	paddd	%xmm4, %xmm3
	paddd	%xmm3, %xmm0
	movaps	%xmm0, (%rsp)                   # 16-byte Spill
	paddd	%xmm2, %xmm1
	movaps	%xmm1, 16(%rsp)                 # 16-byte Spill
	addl	$8, %eax
	movl	%eax, 40(%rsp)                  # 4-byte Spill
	subl	%eax, %ecx
	subl	$7, %ecx
	movl	%eax, 44(%rsp)                  # 4-byte Spill
	movaps	%xmm1, 48(%rsp)                 # 16-byte Spill
	movaps	%xmm0, 64(%rsp)                 # 16-byte Spill
	jg	.LBB0_10
	jmp	.LBB0_11
.LBB0_11:                               # %partial.83
                                        #   in Loop: Header=BB0_3 Depth=1
	movl	40(%rsp), %eax                  # 4-byte Reload
	movl	132(%rsp), %edx                 # 4-byte Reload
	movaps	(%rsp), %xmm0                   # 16-byte Reload
	movaps	16(%rsp), %xmm1                 # 16-byte Reload
	movl	104(%rsp), %ecx                 # 4-byte Reload
	movd	%xmm1, %esi
	addl	%esi, %ecx
	pshufd	$85, %xmm1, %xmm2               # xmm2 = xmm1[1,1,1,1]
	movd	%xmm2, %esi
	addl	%esi, %ecx
	pshufd	$238, %xmm1, %xmm2              # xmm2 = xmm1[2,3,2,3]
	movd	%xmm2, %esi
	addl	%esi, %ecx
	pshufd	$255, %xmm1, %xmm1              # xmm1 = xmm1[3,3,3,3]
	movd	%xmm1, %esi
	addl	%esi, %ecx
	movd	%xmm0, %esi
	addl	%esi, %ecx
	pshufd	$85, %xmm0, %xmm1               # xmm1 = xmm0[1,1,1,1]
	movd	%xmm1, %esi
	addl	%esi, %ecx
	pshufd	$238, %xmm0, %xmm1              # xmm1 = xmm0[2,3,2,3]
	movd	%xmm1, %esi
	addl	%esi, %ecx
	pshufd	$255, %xmm0, %xmm0              # xmm0 = xmm0[3,3,3,3]
	movd	%xmm0, %esi
	addl	%esi, %ecx
	cmpl	%edx, %eax
	movl	%ecx, %edx
	movl	%edx, 92(%rsp)                  # 4-byte Spill
	movl	%ecx, 84(%rsp)                  # 4-byte Spill
	movl	%eax, 88(%rsp)                  # 4-byte Spill
	jge	.LBB0_7
.LBB0_12:                               # %partial.84
                                        #   Parent Loop BB0_3 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movl	88(%rsp), %eax                  # 4-byte Reload
	movl	84(%rsp), %ecx                  # 4-byte Reload
	movl	132(%rsp), %edx                 # 4-byte Reload
	movq	spl.global.a@GOTPCREL(%rip), %rsi
	movslq	%eax, %rdi
	imull	$3, (%rsi,%rdi,4), %esi
	addl	%esi, %ecx
	addl	$1, %eax
	cmpl	%edx, %eax
	movl	%ecx, %edx
	movl	%edx, 92(%rsp)                  # 4-byte Spill
	movl	%ecx, 84(%rsp)                  # 4-byte Spill
	movl	%eax, 88(%rsp)                  # 4-byte Spill
	jl	.LBB0_12
	jmp	.LBB0_7
.LBB0_13:                               # %partial.120
                                        #   in Loop: Header=BB0_4 Depth=2
	movl	100(%rsp), %eax                 # 4-byte Reload
	movl	108(%rsp), %ecx                 # 4-byte Reload
	movl	96(%rsp), %esi                  # 4-byte Reload
	movl	%esi, %edi
	addl	%ecx, %edi
	movq	spl.global.a@GOTPCREL(%rip), %rdx
	movslq	%esi, %rsi
	movl	%edi, (%rdx,%rsi,4)
	movl	%eax, %esi
	addl	%ecx, %esi
	movq	spl.global.a@GOTPCREL(%rip), %rcx
	movslq	%eax, %rdx
	movl	%esi, (%rcx,%rdx,4)
	addl	$1, %eax
	movl	%eax, 112(%rsp)                 # 4-byte Spill
	jmp	.LBB0_4
.LBB0_14:                               # %partial.121
                                        #   in Loop: Header=BB0_3 Depth=1
	movl	96(%rsp), %eax                  # 4-byte Reload
	movl	132(%rsp), %ecx                 # 4-byte Reload
	cmpl	%ecx, %eax
	jge	.LBB0_5
# %bb.15:                               # %partial.122
                                        #   in Loop: Header=BB0_3 Depth=1
	movl	96(%rsp), %ecx                  # 4-byte Reload
	movl	108(%rsp), %eax                 # 4-byte Reload
	movl	%ecx, %edx
	addl	%eax, %edx
	movq	spl.global.a@GOTPCREL(%rip), %rax
	movslq	%ecx, %rcx
	movl	%edx, (%rax,%rcx,4)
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
