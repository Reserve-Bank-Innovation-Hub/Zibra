	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"original.c"
	.def	eval_prog;
	.scl	2;
	.type	32;
	.endef
	.text
	.globl	eval_prog                       # -- Begin function eval_prog
	.p2align	4
eval_prog:                              # @eval_prog
.Lfunc_begin0:
	.cv_func_id 0
	.cv_file	1 "<prior-workspace>/zibra/evidence/numeric-operator-boundaries/original.c" "C9262F39D4754AFC952C9F3C71B95812" 1
	.cv_loc	0 1 3 0                         # evidence/numeric-operator-boundaries/original.c:3:0
.seh_proc eval_prog
# %bb.0:
	#DEBUG_VALUE: eval_prog:a <- $ecx
	#DEBUG_VALUE: eval_prog:b <- $edx
	#DEBUG_VALUE: eval_prog:op <- $r8d
	pushq	%rbp
	.seh_pushreg %rbp
	movq	%rsp, %rbp
	.seh_setframe %rbp, 0
	.seh_endprologue
	movl	%ecx, %eax
.Ltmp0:
	cmpl	$1, %r8d
	je	.LBB0_4
.Ltmp1:
# %bb.1:
	#DEBUG_VALUE: eval_prog:a <- $ecx
	#DEBUG_VALUE: eval_prog:b <- $edx
	#DEBUG_VALUE: eval_prog:op <- $r8d
	testl	%r8d, %r8d
	jne	.LBB0_5
.Ltmp2:
# %bb.2:
	#DEBUG_VALUE: eval_prog:a <- $ecx
	#DEBUG_VALUE: eval_prog:b <- $edx
	#DEBUG_VALUE: eval_prog:op <- $r8d
	.cv_loc	0 1 3 0                         # evidence/numeric-operator-boundaries/original.c:3:0
	movl	%edx, %ecx
.Ltmp3:
	#DEBUG_VALUE: eval_prog:a <- $eax
	shll	%cl, %eax
.Ltmp4:
	#DEBUG_VALUE: eval_prog:a <- [DW_OP_LLVM_entry_value 1] $ecx
	.cv_loc	0 1 3 0                         # evidence/numeric-operator-boundaries/original.c:3:0
	.seh_startepilogue
	popq	%rbp
	.seh_endepilogue
	retq
.Ltmp5:
.LBB0_4:
	#DEBUG_VALUE: eval_prog:a <- $ecx
	#DEBUG_VALUE: eval_prog:b <- $edx
	#DEBUG_VALUE: eval_prog:op <- $r8d
	.cv_loc	0 1 3 0                         # evidence/numeric-operator-boundaries/original.c:3:0
	movl	%edx, %ecx
.Ltmp6:
	#DEBUG_VALUE: eval_prog:a <- $eax
	sarl	%cl, %eax
.Ltmp7:
	#DEBUG_VALUE: eval_prog:a <- [DW_OP_LLVM_entry_value 1] $ecx
	.cv_loc	0 1 3 0                         # evidence/numeric-operator-boundaries/original.c:3:0
	.seh_startepilogue
	popq	%rbp
	.seh_endepilogue
	retq
.Ltmp8:
.LBB0_5:
	#DEBUG_VALUE: eval_prog:a <- $ecx
	#DEBUG_VALUE: eval_prog:b <- $edx
	#DEBUG_VALUE: eval_prog:op <- $r8d
	movl	%edx, %ecx
.Ltmp9:
	#DEBUG_VALUE: eval_prog:a <- $eax
	cltd
.Ltmp10:
	#DEBUG_VALUE: eval_prog:b <- $ecx
	#DEBUG_VALUE: eval_prog:a <- [DW_OP_LLVM_entry_value 1] $ecx
	idivl	%ecx
	movl	%edx, %eax
	.seh_startepilogue
	popq	%rbp
	.seh_endepilogue
	retq
.Ltmp11:
.Lfunc_end0:
	.seh_endproc
                                        # -- End function
	.def	main;
	.scl	2;
	.type	32;
	.endef
	.globl	main                            # -- Begin function main
	.p2align	4
main:                                   # @main
.Lfunc_begin1:
	.cv_func_id 1
	.cv_loc	1 1 4 0                         # evidence/numeric-operator-boundaries/original.c:4:0
.seh_proc main
# %bb.0:
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	subq	$80, %rsp
	.seh_stackalloc 80
	leaq	80(%rsp), %rbp
	.seh_setframe %rbp, 80
	.seh_endprologue
	movl	$-128, %esi
	callq	__main
	#DEBUG_VALUE: value <- [DW_OP_constu 4, DW_OP_minus, DW_OP_deref] $rbp
	#DEBUG_VALUE: shift <- [DW_OP_constu 8, DW_OP_minus, DW_OP_deref] $rbp
	#DEBUG_VALUE: positive <- [DW_OP_constu 16, DW_OP_minus, DW_OP_deref] $rbp
	#DEBUG_VALUE: negative <- [DW_OP_constu 12, DW_OP_minus, DW_OP_deref] $rbp
	#DEBUG_VALUE: count <- -128
	leaq	.L.str(%rip), %rdi
	.p2align	4
.LBB1_1:                                # =>This Inner Loop Header: Depth=1
.Ltmp12:
	#DEBUG_VALUE: count <- $esi
	#DEBUG_VALUE: i <- 0
	.cv_loc	1 1 8 0                         # evidence/numeric-operator-boundaries/original.c:8:0
	movl	$0, -4(%rbp)
.Ltmp13:
	#DEBUG_VALUE: value <- [DW_OP_constu 4, DW_OP_minus, DW_OP_deref] $rbp
	movl	%esi, -8(%rbp)
.Ltmp14:
	#DEBUG_VALUE: shift <- [DW_OP_constu 8, DW_OP_minus, DW_OP_deref] $rbp
	movl	$3, -16(%rbp)
.Ltmp15:
	#DEBUG_VALUE: positive <- [DW_OP_constu 16, DW_OP_minus, DW_OP_deref] $rbp
	movl	$-3, -12(%rbp)
.Ltmp16:
	#DEBUG_VALUE: negative <- [DW_OP_constu 12, DW_OP_minus, DW_OP_deref] $rbp
	.cv_loc	1 1 9 0                         # evidence/numeric-operator-boundaries/original.c:9:0
	movl	-4(%rbp), %r8d
	movl	-4(%rbp), %r9d
	movl	-8(%rbp), %ecx
.Ltmp17:
	#DEBUG_VALUE: eval_prog:b <- $ecx
	#DEBUG_VALUE: eval_prog:a <- $r9d
	#DEBUG_VALUE: eval_prog:op <- 0
	.cv_inline_site_id 2 within 1 inlined_at 1 9 0
	.cv_loc	2 1 3 0                         # evidence/numeric-operator-boundaries/original.c:3:0
                                        # kill: def $cl killed $cl killed $ecx
	shll	%cl, %r9d
.Ltmp18:
	.cv_loc	1 1 9 0                         # evidence/numeric-operator-boundaries/original.c:9:0
	movl	-4(%rbp), %r10d
	movl	-8(%rbp), %ecx
.Ltmp19:
	#DEBUG_VALUE: eval_prog:b <- $ecx
	#DEBUG_VALUE: eval_prog:a <- $r10d
	#DEBUG_VALUE: eval_prog:op <- 1
	.cv_inline_site_id 3 within 1 inlined_at 1 9 0
	.cv_loc	3 1 3 0                         # evidence/numeric-operator-boundaries/original.c:3:0
                                        # kill: def $cl killed $cl killed $ecx
	sarl	%cl, %r10d
.Ltmp20:
	.cv_loc	1 1 9 0                         # evidence/numeric-operator-boundaries/original.c:9:0
	movl	-4(%rbp), %eax
.Ltmp21:
	#DEBUG_VALUE: eval_prog:a <- $eax
	#DEBUG_VALUE: eval_prog:b <- undef
	#DEBUG_VALUE: eval_prog:op <- 2
	.cv_inline_site_id 4 within 1 inlined_at 1 9 0
	.cv_loc	4 1 3 0                         # evidence/numeric-operator-boundaries/original.c:3:0
	cltd
.Ltmp22:
	idivl	-16(%rbp)
	movl	%edx, %ecx
.Ltmp23:
	.cv_loc	1 1 9 0                         # evidence/numeric-operator-boundaries/original.c:9:0
	movl	-4(%rbp), %eax
.Ltmp24:
	#DEBUG_VALUE: eval_prog:a <- $eax
	#DEBUG_VALUE: eval_prog:b <- undef
	#DEBUG_VALUE: eval_prog:op <- 2
	.cv_inline_site_id 5 within 1 inlined_at 1 9 0
	.cv_loc	5 1 3 0                         # evidence/numeric-operator-boundaries/original.c:3:0
	cltd
.Ltmp25:
	idivl	-12(%rbp)
.Ltmp26:
	.cv_loc	1 1 9 0                         # evidence/numeric-operator-boundaries/original.c:9:0
	movl	%edx, 48(%rsp)
	movl	%ecx, 40(%rsp)
	movl	%r10d, 32(%rsp)
	movq	%rdi, %rcx
	movl	%esi, %edx
	callq	printf
.Ltmp27:
	#DEBUG_VALUE: i <- 1
	.cv_loc	1 1 8 0                         # evidence/numeric-operator-boundaries/original.c:8:0
	movl	$1, -4(%rbp)
.Ltmp28:
	#DEBUG_VALUE: value <- 0
	movl	%esi, -8(%rbp)
.Ltmp29:
	#DEBUG_VALUE: shift <- $esi
	movl	$3, -16(%rbp)
.Ltmp30:
	#DEBUG_VALUE: positive <- 3
	movl	$-3, -12(%rbp)
.Ltmp31:
	#DEBUG_VALUE: negative <- -3
	.cv_loc	1 1 9 0                         # evidence/numeric-operator-boundaries/original.c:9:0
	movl	-4(%rbp), %r8d
	movl	-4(%rbp), %r9d
	movl	-8(%rbp), %ecx
.Ltmp32:
	#DEBUG_VALUE: eval_prog:b <- $ecx
	#DEBUG_VALUE: eval_prog:a <- $r9d
	.cv_loc	2 1 3 0                         # evidence/numeric-operator-boundaries/original.c:3:0
                                        # kill: def $cl killed $cl killed $ecx
	shll	%cl, %r9d
.Ltmp33:
	.cv_loc	1 1 9 0                         # evidence/numeric-operator-boundaries/original.c:9:0
	movl	-4(%rbp), %r10d
	movl	-8(%rbp), %ecx
.Ltmp34:
	#DEBUG_VALUE: eval_prog:b <- $ecx
	#DEBUG_VALUE: eval_prog:a <- $r10d
	.cv_loc	3 1 3 0                         # evidence/numeric-operator-boundaries/original.c:3:0
                                        # kill: def $cl killed $cl killed $ecx
	sarl	%cl, %r10d
.Ltmp35:
	.cv_loc	1 1 9 0                         # evidence/numeric-operator-boundaries/original.c:9:0
	movl	-4(%rbp), %eax
.Ltmp36:
	#DEBUG_VALUE: eval_prog:a <- $eax
	.cv_loc	4 1 3 0                         # evidence/numeric-operator-boundaries/original.c:3:0
	cltd
.Ltmp37:
	idivl	-16(%rbp)
	movl	%edx, %ecx
.Ltmp38:
	.cv_loc	1 1 9 0                         # evidence/numeric-operator-boundaries/original.c:9:0
	movl	-4(%rbp), %eax
.Ltmp39:
	#DEBUG_VALUE: eval_prog:a <- $eax
	.cv_loc	5 1 3 0                         # evidence/numeric-operator-boundaries/original.c:3:0
	cltd
.Ltmp40:
	idivl	-12(%rbp)
.Ltmp41:
	.cv_loc	1 1 9 0                         # evidence/numeric-operator-boundaries/original.c:9:0
	movl	%edx, 48(%rsp)
	movl	%ecx, 40(%rsp)
	movl	%r10d, 32(%rsp)
	movq	%rdi, %rcx
	movl	%esi, %edx
	callq	printf
.Ltmp42:
	#DEBUG_VALUE: i <- 2
	.cv_loc	1 1 8 0                         # evidence/numeric-operator-boundaries/original.c:8:0
	movl	$-128, -4(%rbp)
	movl	%esi, -8(%rbp)
	movl	$3, -16(%rbp)
	movl	$-3, -12(%rbp)
	.cv_loc	1 1 9 0                         # evidence/numeric-operator-boundaries/original.c:9:0
	movl	-4(%rbp), %r8d
	movl	-4(%rbp), %r9d
	movl	-8(%rbp), %ecx
.Ltmp43:
	#DEBUG_VALUE: eval_prog:b <- $ecx
	#DEBUG_VALUE: eval_prog:a <- $r9d
	.cv_loc	2 1 3 0                         # evidence/numeric-operator-boundaries/original.c:3:0
                                        # kill: def $cl killed $cl killed $ecx
	shll	%cl, %r9d
.Ltmp44:
	.cv_loc	1 1 9 0                         # evidence/numeric-operator-boundaries/original.c:9:0
	movl	-4(%rbp), %r10d
	movl	-8(%rbp), %ecx
.Ltmp45:
	#DEBUG_VALUE: eval_prog:b <- $ecx
	#DEBUG_VALUE: eval_prog:a <- $r10d
	.cv_loc	3 1 3 0                         # evidence/numeric-operator-boundaries/original.c:3:0
                                        # kill: def $cl killed $cl killed $ecx
	sarl	%cl, %r10d
.Ltmp46:
	.cv_loc	1 1 9 0                         # evidence/numeric-operator-boundaries/original.c:9:0
	movl	-4(%rbp), %eax
.Ltmp47:
	#DEBUG_VALUE: eval_prog:a <- $eax
	.cv_loc	4 1 3 0                         # evidence/numeric-operator-boundaries/original.c:3:0
	cltd
.Ltmp48:
	idivl	-16(%rbp)
	movl	%edx, %ecx
.Ltmp49:
	.cv_loc	1 1 9 0                         # evidence/numeric-operator-boundaries/original.c:9:0
	movl	-4(%rbp), %eax
.Ltmp50:
	#DEBUG_VALUE: eval_prog:a <- $eax
	.cv_loc	5 1 3 0                         # evidence/numeric-operator-boundaries/original.c:3:0
	cltd
.Ltmp51:
	idivl	-12(%rbp)
.Ltmp52:
	.cv_loc	1 1 9 0                         # evidence/numeric-operator-boundaries/original.c:9:0
	movl	%edx, 48(%rsp)
	movl	%ecx, 40(%rsp)
	movl	%r10d, 32(%rsp)
	movq	%rdi, %rcx
	movl	%esi, %edx
	callq	printf
.Ltmp53:
	#DEBUG_VALUE: i <- 3
	.cv_loc	1 1 8 0                         # evidence/numeric-operator-boundaries/original.c:8:0
	movl	$-2147483648, -4(%rbp)          # imm = 0x80000000
	movl	%esi, -8(%rbp)
	movl	$3, -16(%rbp)
	movl	$-3, -12(%rbp)
	.cv_loc	1 1 9 0                         # evidence/numeric-operator-boundaries/original.c:9:0
	movl	-4(%rbp), %r8d
	movl	-4(%rbp), %r9d
	movl	-8(%rbp), %ecx
.Ltmp54:
	#DEBUG_VALUE: eval_prog:b <- $ecx
	#DEBUG_VALUE: eval_prog:a <- $r9d
	.cv_loc	2 1 3 0                         # evidence/numeric-operator-boundaries/original.c:3:0
                                        # kill: def $cl killed $cl killed $ecx
	shll	%cl, %r9d
.Ltmp55:
	.cv_loc	1 1 9 0                         # evidence/numeric-operator-boundaries/original.c:9:0
	movl	-4(%rbp), %r10d
	movl	-8(%rbp), %ecx
.Ltmp56:
	#DEBUG_VALUE: eval_prog:b <- $ecx
	#DEBUG_VALUE: eval_prog:a <- $r10d
	.cv_loc	3 1 3 0                         # evidence/numeric-operator-boundaries/original.c:3:0
                                        # kill: def $cl killed $cl killed $ecx
	sarl	%cl, %r10d
.Ltmp57:
	.cv_loc	1 1 9 0                         # evidence/numeric-operator-boundaries/original.c:9:0
	movl	-4(%rbp), %eax
.Ltmp58:
	#DEBUG_VALUE: eval_prog:a <- $eax
	.cv_loc	4 1 3 0                         # evidence/numeric-operator-boundaries/original.c:3:0
	cltd
.Ltmp59:
	idivl	-16(%rbp)
	movl	%edx, %ecx
.Ltmp60:
	.cv_loc	1 1 9 0                         # evidence/numeric-operator-boundaries/original.c:9:0
	movl	-4(%rbp), %eax
.Ltmp61:
	#DEBUG_VALUE: eval_prog:a <- $eax
	.cv_loc	5 1 3 0                         # evidence/numeric-operator-boundaries/original.c:3:0
	cltd
.Ltmp62:
	idivl	-12(%rbp)
.Ltmp63:
	.cv_loc	1 1 9 0                         # evidence/numeric-operator-boundaries/original.c:9:0
	movl	%edx, 48(%rsp)
	movl	%ecx, 40(%rsp)
	movl	%r10d, 32(%rsp)
	movq	%rdi, %rcx
	movl	%esi, %edx
	callq	printf
.Ltmp64:
	#DEBUG_VALUE: i <- 4
	.cv_loc	1 1 6 0                         # evidence/numeric-operator-boundaries/original.c:6:0
	addl	$1, %esi
.Ltmp65:
	#DEBUG_VALUE: count <- $esi
	.cv_loc	1 1 6 0                         # evidence/numeric-operator-boundaries/original.c:6:0
	cmpl	$128, %esi
	jne	.LBB1_1
.Ltmp66:
# %bb.2:
	.cv_loc	1 1 13 0                        # evidence/numeric-operator-boundaries/original.c:13:0
	xorl	%eax, %eax
	.seh_startepilogue
	addq	$80, %rsp
	popq	%rdi
	popq	%rsi
	popq	%rbp
	.seh_endepilogue
	retq
.Ltmp67:
.Lfunc_end1:
	.seh_endproc
                                        # -- End function
	.section	.rdata,"dr"
.L.str:                                 # @.str
	.asciz	"%d %d %d %d %d %d\n"

	.section	.debug$S,"dr"
	.p2align	2, 0x0
	.long	4                               # Debug section magic
	.long	241
	.long	.Ltmp69-.Ltmp68                 # Subsection size
.Ltmp68:
	.short	.Ltmp71-.Ltmp70                 # Record length
.Ltmp70:
	.short	4353                            # Record kind: S_OBJNAME
	.long	0                               # Signature
	.asciz	"<prior-workspace>/zibra/.zig-cache/tmp/53b2914583764ef5-original.s" # Object name
	.p2align	2, 0x0
.Ltmp71:
	.short	.Ltmp73-.Ltmp72                 # Record length
.Ltmp72:
	.short	4412                            # Record kind: S_COMPILE3
	.long	0                               # Flags and language
	.short	208                             # CPUType
	.short	22                              # Frontend version
	.short	1
	.short	8
	.short	0
	.short	22018                           # Backend version
	.short	0
	.short	0
	.short	0
	.asciz	"clang version 22.1.8"          # Null-terminated compiler version string
	.p2align	2, 0x0
.Ltmp73:
.Ltmp69:
	.p2align	2, 0x0
	.long	246                             # Inlinee lines subsection
	.long	.Ltmp75-.Ltmp74                 # Subsection size
.Ltmp74:
	.long	0                               # Inlinee lines signature

                                        # Inlined function eval_prog starts at evidence/numeric-operator-boundaries/original.c:3
	.long	4098                            # Type index of inlined function
	.cv_filechecksumoffset	1               # Offset into filechecksum table
	.long	3                               # Starting line number
.Ltmp75:
	.p2align	2, 0x0
	.long	241                             # Symbol subsection for eval_prog
	.long	.Ltmp77-.Ltmp76                 # Subsection size
.Ltmp76:
	.short	.Ltmp79-.Ltmp78                 # Record length
.Ltmp78:
	.short	4423                            # Record kind: S_GPROC32_ID
	.long	0                               # PtrParent
	.long	0                               # PtrEnd
	.long	0                               # PtrNext
	.long	.Lfunc_end0-eval_prog           # Code size
	.long	0                               # Offset after prologue
	.long	0                               # Offset before epilogue
	.long	4098                            # Function type index
	.secrel32	eval_prog               # Function section relative address
	.secidx	eval_prog                       # Function section index
	.byte	129                             # Flags
	.asciz	"eval_prog"                     # Function name
	.p2align	2, 0x0
.Ltmp79:
	.short	.Ltmp81-.Ltmp80                 # Record length
.Ltmp80:
	.short	4114                            # Record kind: S_FRAMEPROC
	.long	8                               # FrameSize
	.long	0                               # Padding
	.long	0                               # Offset of padding
	.long	0                               # Bytes of callee saved registers
	.long	0                               # Exception handler offset
	.short	0                               # Exception handler section
	.long	1220608                         # Flags (defines frame register)
	.p2align	2, 0x0
.Ltmp81:
	.short	.Ltmp83-.Ltmp82                 # Record length
.Ltmp82:
	.short	4414                            # Record kind: S_LOCAL
	.long	116                             # TypeIndex
	.short	1                               # Flags
	.asciz	"a"
	.p2align	2, 0x0
.Ltmp83:
	.cv_def_range	 .Lfunc_begin0 .Ltmp3 .Ltmp5 .Ltmp6 .Ltmp8 .Ltmp9, reg, 18
	.cv_def_range	 .Ltmp3 .Ltmp4 .Ltmp6 .Ltmp7 .Ltmp9 .Ltmp10, reg, 17
	.short	.Ltmp85-.Ltmp84                 # Record length
.Ltmp84:
	.short	4414                            # Record kind: S_LOCAL
	.long	116                             # TypeIndex
	.short	1                               # Flags
	.asciz	"b"
	.p2align	2, 0x0
.Ltmp85:
	.cv_def_range	 .Lfunc_begin0 .Ltmp10, reg, 19
	.cv_def_range	 .Ltmp10 .Lfunc_end0, reg, 18
	.short	.Ltmp87-.Ltmp86                 # Record length
.Ltmp86:
	.short	4414                            # Record kind: S_LOCAL
	.long	116                             # TypeIndex
	.short	1                               # Flags
	.asciz	"op"
	.p2align	2, 0x0
.Ltmp87:
	.cv_def_range	 .Lfunc_begin0 .Lfunc_end0, reg, 360
	.short	2                               # Record length
	.short	4431                            # Record kind: S_PROC_ID_END
.Ltmp77:
	.p2align	2, 0x0
	.cv_linetable	0, eval_prog, .Lfunc_end0
	.long	241                             # Symbol subsection for main
	.long	.Ltmp89-.Ltmp88                 # Subsection size
.Ltmp88:
	.short	.Ltmp91-.Ltmp90                 # Record length
.Ltmp90:
	.short	4423                            # Record kind: S_GPROC32_ID
	.long	0                               # PtrParent
	.long	0                               # PtrEnd
	.long	0                               # PtrNext
	.long	.Lfunc_end1-main                # Code size
	.long	0                               # Offset after prologue
	.long	0                               # Offset before epilogue
	.long	4101                            # Function type index
	.secrel32	main                    # Function section relative address
	.secidx	main                            # Function section index
	.byte	129                             # Flags
	.asciz	"main"                          # Function name
	.p2align	2, 0x0
.Ltmp91:
	.short	.Ltmp93-.Ltmp92                 # Record length
.Ltmp92:
	.short	4114                            # Record kind: S_FRAMEPROC
	.long	88                              # FrameSize
	.long	0                               # Padding
	.long	0                               # Offset of padding
	.long	16                              # Bytes of callee saved registers
	.long	0                               # Exception handler offset
	.short	0                               # Exception handler section
	.long	1220608                         # Flags (defines frame register)
	.p2align	2, 0x0
.Ltmp93:
	.short	.Ltmp95-.Ltmp94                 # Record length
.Ltmp94:
	.short	4456                            # Record kind: S_INLINEES
	.long	1                               # Count
	.long	4098                            # Inlinee
	.p2align	2, 0x0
.Ltmp95:
	.short	.Ltmp97-.Ltmp96                 # Record length
.Ltmp96:
	.short	4355                            # Record kind: S_BLOCK32
	.long	0                               # PtrParent
	.long	0                               # PtrEnd
	.long	.Ltmp66-.Ltmp12                 # Code size
	.secrel32	.Ltmp12                 # Function section relative address
	.secidx	.Lfunc_begin1                   # Function section index
	.byte	0                               # Lexical block name
	.p2align	2, 0x0
.Ltmp97:
	.short	.Ltmp99-.Ltmp98                 # Record length
.Ltmp98:
	.short	4414                            # Record kind: S_LOCAL
	.long	116                             # TypeIndex
	.short	0                               # Flags
	.asciz	"count"
	.p2align	2, 0x0
.Ltmp99:
	.cv_def_range	 .Ltmp12 .Ltmp66, reg, 23
	.short	.Ltmp101-.Ltmp100               # Record length
.Ltmp100:
	.short	4355                            # Record kind: S_BLOCK32
	.long	0                               # PtrParent
	.long	0                               # PtrEnd
	.long	.Ltmp64-.Ltmp12                 # Code size
	.secrel32	.Ltmp12                 # Function section relative address
	.secidx	.Lfunc_begin1                   # Function section index
	.byte	0                               # Lexical block name
	.p2align	2, 0x0
.Ltmp101:
	.short	.Ltmp103-.Ltmp102               # Record length
.Ltmp102:
	.short	4359                            # Record kind: S_CONSTANT
	.long	116                             # Type
	.byte	0x04, 0x00                      # Value
	.asciz	"i"                             # Name
	.p2align	2, 0x0
.Ltmp103:
	.short	.Ltmp105-.Ltmp104               # Record length
.Ltmp104:
	.short	4355                            # Record kind: S_BLOCK32
	.long	0                               # PtrParent
	.long	0                               # PtrEnd
	.long	.Ltmp64-.Ltmp12                 # Code size
	.secrel32	.Ltmp12                 # Function section relative address
	.secidx	.Lfunc_begin1                   # Function section index
	.byte	0                               # Lexical block name
	.p2align	2, 0x0
.Ltmp105:
	.short	.Ltmp107-.Ltmp106               # Record length
.Ltmp106:
	.short	4359                            # Record kind: S_CONSTANT
	.long	4102                            # Type
	.byte	0x00, 0x00                      # Value
	.asciz	"value"                         # Name
	.p2align	2, 0x0
.Ltmp107:
	.short	.Ltmp109-.Ltmp108               # Record length
.Ltmp108:
	.short	4414                            # Record kind: S_LOCAL
	.long	4102                            # TypeIndex
	.short	0                               # Flags
	.asciz	"shift"
	.p2align	2, 0x0
.Ltmp109:
	.cv_def_range	 .Ltmp14 .Ltmp29, frame_ptr_rel, -8
	.cv_def_range	 .Ltmp29 .Ltmp65, reg, 23
	.short	.Ltmp111-.Ltmp110               # Record length
.Ltmp110:
	.short	4359                            # Record kind: S_CONSTANT
	.long	4102                            # Type
	.byte	0x03, 0x00                      # Value
	.asciz	"positive"                      # Name
	.p2align	2, 0x0
.Ltmp111:
	.short	.Ltmp113-.Ltmp112               # Record length
.Ltmp112:
	.short	4359                            # Record kind: S_CONSTANT
	.long	4102                            # Type
	.byte	0x00, 0x80, 0xfd                # Value
	.asciz	"negative"                      # Name
	.p2align	2, 0x0
.Ltmp113:
	.short	2                               # Record length
	.short	6                               # Record kind: S_END
	.short	2                               # Record length
	.short	6                               # Record kind: S_END
	.short	2                               # Record length
	.short	6                               # Record kind: S_END
	.short	.Ltmp115-.Ltmp114               # Record length
.Ltmp114:
	.short	4429                            # Record kind: S_INLINESITE
	.long	0                               # PtrParent
	.long	0                               # PtrEnd
	.long	4098                            # Inlinee type index
	.cv_inline_linetable	2 1 3 .Lfunc_begin1 .Lfunc_end1
	.p2align	2, 0x0
.Ltmp115:
	.short	.Ltmp117-.Ltmp116               # Record length
.Ltmp116:
	.short	4414                            # Record kind: S_LOCAL
	.long	116                             # TypeIndex
	.short	1                               # Flags
	.asciz	"a"
	.p2align	2, 0x0
.Ltmp117:
	.cv_def_range	 .Ltmp17 .Ltmp18 .Ltmp32 .Ltmp33 .Ltmp43 .Ltmp44 .Ltmp54 .Ltmp55, reg, 361
	.short	.Ltmp119-.Ltmp118               # Record length
.Ltmp118:
	.short	4414                            # Record kind: S_LOCAL
	.long	116                             # TypeIndex
	.short	1                               # Flags
	.asciz	"b"
	.p2align	2, 0x0
.Ltmp119:
	.cv_def_range	 .Ltmp17 .Ltmp19 .Ltmp32 .Ltmp34 .Ltmp43 .Ltmp45 .Ltmp54 .Ltmp56, reg, 18
	.short	.Ltmp121-.Ltmp120               # Record length
.Ltmp120:
	.short	4414                            # Record kind: S_LOCAL
	.long	116                             # TypeIndex
	.short	257                             # Flags
	.asciz	"op"
	.p2align	2, 0x0
.Ltmp121:
	.short	2                               # Record length
	.short	4430                            # Record kind: S_INLINESITE_END
	.short	.Ltmp123-.Ltmp122               # Record length
.Ltmp122:
	.short	4429                            # Record kind: S_INLINESITE
	.long	0                               # PtrParent
	.long	0                               # PtrEnd
	.long	4098                            # Inlinee type index
	.cv_inline_linetable	3 1 3 .Lfunc_begin1 .Lfunc_end1
	.p2align	2, 0x0
.Ltmp123:
	.short	.Ltmp125-.Ltmp124               # Record length
.Ltmp124:
	.short	4414                            # Record kind: S_LOCAL
	.long	116                             # TypeIndex
	.short	1                               # Flags
	.asciz	"a"
	.p2align	2, 0x0
.Ltmp125:
	.cv_def_range	 .Ltmp19 .Ltmp20 .Ltmp34 .Ltmp35 .Ltmp45 .Ltmp46 .Ltmp56 .Ltmp57, reg, 362
	.short	.Ltmp127-.Ltmp126               # Record length
.Ltmp126:
	.short	4414                            # Record kind: S_LOCAL
	.long	116                             # TypeIndex
	.short	1                               # Flags
	.asciz	"b"
	.p2align	2, 0x0
.Ltmp127:
	.cv_def_range	 .Ltmp19 .Ltmp23 .Ltmp34 .Ltmp38 .Ltmp45 .Ltmp49 .Ltmp56 .Ltmp60, reg, 18
	.short	.Ltmp129-.Ltmp128               # Record length
.Ltmp128:
	.short	4414                            # Record kind: S_LOCAL
	.long	116                             # TypeIndex
	.short	257                             # Flags
	.asciz	"op"
	.p2align	2, 0x0
.Ltmp129:
	.short	2                               # Record length
	.short	4430                            # Record kind: S_INLINESITE_END
	.short	.Ltmp131-.Ltmp130               # Record length
.Ltmp130:
	.short	4429                            # Record kind: S_INLINESITE
	.long	0                               # PtrParent
	.long	0                               # PtrEnd
	.long	4098                            # Inlinee type index
	.cv_inline_linetable	4 1 3 .Lfunc_begin1 .Lfunc_end1
	.p2align	2, 0x0
.Ltmp131:
	.short	.Ltmp133-.Ltmp132               # Record length
.Ltmp132:
	.short	4414                            # Record kind: S_LOCAL
	.long	116                             # TypeIndex
	.short	1                               # Flags
	.asciz	"a"
	.p2align	2, 0x0
.Ltmp133:
	.cv_def_range	 .Ltmp21 .Ltmp22 .Ltmp36 .Ltmp37 .Ltmp47 .Ltmp48 .Ltmp58 .Ltmp59, reg, 17
	.short	.Ltmp135-.Ltmp134               # Record length
.Ltmp134:
	.short	4414                            # Record kind: S_LOCAL
	.long	116                             # TypeIndex
	.short	257                             # Flags
	.asciz	"b"
	.p2align	2, 0x0
.Ltmp135:
	.short	.Ltmp137-.Ltmp136               # Record length
.Ltmp136:
	.short	4414                            # Record kind: S_LOCAL
	.long	116                             # TypeIndex
	.short	257                             # Flags
	.asciz	"op"
	.p2align	2, 0x0
.Ltmp137:
	.short	2                               # Record length
	.short	4430                            # Record kind: S_INLINESITE_END
	.short	.Ltmp139-.Ltmp138               # Record length
.Ltmp138:
	.short	4429                            # Record kind: S_INLINESITE
	.long	0                               # PtrParent
	.long	0                               # PtrEnd
	.long	4098                            # Inlinee type index
	.cv_inline_linetable	5 1 3 .Lfunc_begin1 .Lfunc_end1
	.p2align	2, 0x0
.Ltmp139:
	.short	.Ltmp141-.Ltmp140               # Record length
.Ltmp140:
	.short	4414                            # Record kind: S_LOCAL
	.long	116                             # TypeIndex
	.short	1                               # Flags
	.asciz	"a"
	.p2align	2, 0x0
.Ltmp141:
	.cv_def_range	 .Ltmp24 .Ltmp25 .Ltmp39 .Ltmp40 .Ltmp50 .Ltmp51 .Ltmp61 .Ltmp62, reg, 17
	.short	.Ltmp143-.Ltmp142               # Record length
.Ltmp142:
	.short	4414                            # Record kind: S_LOCAL
	.long	116                             # TypeIndex
	.short	257                             # Flags
	.asciz	"b"
	.p2align	2, 0x0
.Ltmp143:
	.short	.Ltmp145-.Ltmp144               # Record length
.Ltmp144:
	.short	4414                            # Record kind: S_LOCAL
	.long	116                             # TypeIndex
	.short	257                             # Flags
	.asciz	"op"
	.p2align	2, 0x0
.Ltmp145:
	.short	2                               # Record length
	.short	4430                            # Record kind: S_INLINESITE_END
	.short	2                               # Record length
	.short	4431                            # Record kind: S_PROC_ID_END
.Ltmp89:
	.p2align	2, 0x0
	.cv_linetable	1, main, .Lfunc_end1
	.cv_filechecksums                       # File index to string table offset subsection
	.cv_stringtable                         # String table
	.long	241
	.long	.Ltmp147-.Ltmp146               # Subsection size
.Ltmp146:
	.short	.Ltmp149-.Ltmp148               # Record length
.Ltmp148:
	.short	4428                            # Record kind: S_BUILDINFO
	.long	4108                            # LF_BUILDINFO index
	.p2align	2, 0x0
.Ltmp149:
.Ltmp147:
	.p2align	2, 0x0
	.section	.debug$T,"dr"
	.p2align	2, 0x0
	.long	4                               # Debug section magic
	# ArgList (0x1000)
	.short	0x12                            # Record length
	.short	0x1201                          # Record kind: LF_ARGLIST
	.long	0x3                             # NumArgs
	.long	0x74                            # Argument: int
	.long	0x74                            # Argument: int
	.long	0x74                            # Argument: int
	# Procedure (0x1001)
	.short	0xe                             # Record length
	.short	0x1008                          # Record kind: LF_PROCEDURE
	.long	0x74                            # ReturnType: int
	.byte	0x0                             # CallingConvention: NearC
	.byte	0x0                             # FunctionOptions
	.short	0x3                             # NumParameters
	.long	0x1000                          # ArgListType: (int, int, int)
	# FuncId (0x1002)
	.short	0x16                            # Record length
	.short	0x1601                          # Record kind: LF_FUNC_ID
	.long	0x0                             # ParentScope
	.long	0x1001                          # FunctionType: int (int, int, int)
	.asciz	"eval_prog"                     # Name
	.byte	242
	.byte	241
	# ArgList (0x1003)
	.short	0x6                             # Record length
	.short	0x1201                          # Record kind: LF_ARGLIST
	.long	0x0                             # NumArgs
	# Procedure (0x1004)
	.short	0xe                             # Record length
	.short	0x1008                          # Record kind: LF_PROCEDURE
	.long	0x74                            # ReturnType: int
	.byte	0x0                             # CallingConvention: NearC
	.byte	0x0                             # FunctionOptions
	.short	0x0                             # NumParameters
	.long	0x1003                          # ArgListType: ()
	# FuncId (0x1005)
	.short	0x12                            # Record length
	.short	0x1601                          # Record kind: LF_FUNC_ID
	.long	0x0                             # ParentScope
	.long	0x1004                          # FunctionType: int ()
	.asciz	"main"                          # Name
	.byte	243
	.byte	242
	.byte	241
	# Modifier (0x1006)
	.short	0xa                             # Record length
	.short	0x1001                          # Record kind: LF_MODIFIER
	.long	0x74                            # ModifiedType: int
	.short	0x2                             # Modifiers ( Volatile (0x2) )
	.byte	242
	.byte	241
	# StringId (0x1007)
	.short	0x2a                            # Record length
	.short	0x1605                          # Record kind: LF_STRING_ID
	.long	0x0                             # Id
	.asciz	"<prior-workspace>/zibra" # StringData
	.byte	241
	# StringId (0x1008)
	.short	0x36                            # Record length
	.short	0x1605                          # Record kind: LF_STRING_ID
	.long	0x0                             # Id
	.asciz	"evidence/numeric-operator-boundaries/original.c" # StringData
	# StringId (0x1009)
	.short	0xa                             # Record length
	.short	0x1605                          # Record kind: LF_STRING_ID
	.long	0x0                             # Id
	.byte	0                               # StringData
	.byte	243
	.byte	242
	.byte	241
	# StringId (0x100A)
	.short	0x36                            # Record length
	.short	0x1605                          # Record kind: LF_STRING_ID
	.long	0x0                             # Id
	.asciz	"/home/a/code/phase2-center/dependencies/zig/zig" # StringData
	# StringId (0x100B)
	.short	0x1e76                          # Record length
	.short	0x1605                          # Record kind: LF_STRING_ID
	.long	0x0                             # Id
	.asciz	"\"-cc1\" \"-triple\" \"x86_64-unknown-windows-gnu\" \"-O2\" \"-S\" \"-disable-free\" \"-clear-ast-before-backend\" \"-disable-llvm-verifier\" \"-discard-value-names\" \"-mrelocation-model\" \"pic\" \"-pic-level\" \"2\" \"-mframe-pointer=all\" \"-fmath-errno\" \"-ffp-contract=on\" \"-fno-rounding-math\" \"-mconstructor-aliases\" \"-funwind-tables=2\" \"-fno-sized-deallocation\" \"-fno-use-init-array\" \"-target-cpu\" \"x86-64\" \"-tune-cpu\" \"generic\" \"-gno-column-info\" \"-gcodeview\" \"-debug-info-kind=constructor\" \"-debugger-tuning=gdb\" \"-fdebug-compilation-dir=<prior-workspace>/zibra\" \"-fcoverage-compilation-dir=<prior-workspace>/zibra\" \"-nostdsysteminc\" \"-nobuiltininc\" \"-resource-dir\" \"/home/a/code/phase2-center/dependencies/lib/clang/22\" \"-dependency-file\" \".zig-cache/tmp/53b2914583764ef5-original.s.d\" \"-MT\" \".zig-cache/tmp/53b2914583764ef5-original.s\" \"-sys-header-deps\" \"-MV\" \"-isystem\" \"/home/a/code/phase2-center/dependencies/zig/lib/include\" \"-isystem\" \"/home/a/code/phase2-center/dependencies/zig/lib/libc/include/x86_64-windows-gnu\" \"-isystem\" \"/home/a/code/phase2-center/dependencies/zig/lib/libc/include/generic-mingw\" \"-isystem\" \"/home/a/code/phase2-center/dependencies/zig/lib/libc/include/x86_64-windows-any\" \"-isystem\" \"/home/a/code/phase2-center/dependencies/zig/lib/libc/include/any-windows-any\" \"-D\" \"NDEBUG\" \"-D\" \"__MSVCRT_VERSION__=0xE00\" \"-D\" \"_WIN32_WINNT=0x0a00\" \"-D\" \"__CRT__NO_INLINE\" \"-U\" \"NDEBUG\" \"-Wno-pragma-pack\" \"-Werror=date-time\" \"-ferror-limit\" \"19\" \"-fno-use-cxa-atexit\" \"-fgnuc-version=4.2.1\" \"-fskip-odr-check-in-gmf\" \"-exception-model=seh\" \"-fno-spell-checking\" \"-vectorize-loops\" \"-vectorize-slp\" \"-target-cpu\" \"x86-64\" \"-target-feature\" \"-16bit-mode\" \"-target-feature\" \"-32bit-mode\" \"-target-feature\" \"+64bit\" \"-target-feature\" \"-adx\" \"-target-feature\" \"-aes\" \"-target-feature\" \"-allow-light-256-bit\" \"-target-feature\" \"-amx-avx512\" \"-target-feature\" \"-amx-bf16\" \"-target-feature\" \"-amx-complex\" \"-target-feature\" \"-amx-fp16\" \"-target-feature\" \"-amx-fp8\" \"-target-feature\" \"-amx-int8\" \"-target-feature\" \"-amx-movrs\" \"-target-feature\" \"-amx-tf32\" \"-target-feature\" \"-amx-tile\" \"-target-feature\" \"-avx\" \"-target-feature\" \"-avx10.1\" \"-target-feature\" \"-avx10.2\" \"-target-feature\" \"-avx2\" \"-target-feature\" \"-avx512bf16\" \"-target-feature\" \"-avx512bitalg\" \"-target-feature\" \"-avx512bw\" \"-target-feature\" \"-avx512cd\" \"-target-feature\" \"-avx512dq\" \"-target-feature\" \"-avx512f\" \"-target-feature\" \"-avx512fp16\" \"-target-feature\" \"-avx512ifma\" \"-target-feature\" \"-avx512vbmi\" \"-target-feature\" \"-avx512vbmi2\" \"-target-feature\" \"-avx512vl\" \"-target-feature\" \"-avx512vnni\" \"-target-feature\" \"-avx512vp2intersect\" \"-target-feature\" \"-avx512vpopcntdq\" \"-target-feature\" \"-avxifma\" \"-target-feature\" \"-avxneconvert\" \"-target-feature\" \"-avxvnni\" \"-target-feature\" \"-avxvnniint16\" \"-target-feature\" \"-avxvnniint8\" \"-target-feature\" \"-bmi\" \"-target-feature\" \"-bmi2\" \"-target-feature\" \"-branch-hint\" \"-target-feature\" \"-branchfusion\" \"-target-feature\" \"-ccmp\" \"-target-feature\" \"-cf\" \"-target-feature\" \"-cldemote\" \"-target-feature\" \"-clflushopt\" \"-target-feature\" \"-clwb\" \"-target-feature\" \"-clzero\" \"-target-feature\" \"+cmov\" \"-target-feature\" \"-cmpccxadd\" \"-target-feature\" \"-crc32\" \"-target-feature\" \"-cx16\" \"-target-feature\" \"+cx8\" \"-target-feature\" \"-egpr\" \"-target-feature\" \"-enqcmd\" \"-target-feature\" \"-ermsb\" \"-target-feature\" \"-f16c\" \"-target-feature\" \"-false-deps-getmant\" \"-target-feature\" \"-false-deps-lzcnt-tzcnt\" \"-target-feature\" \"-false-deps-mulc\" \"-target-feature\" \"-false-deps-mullq\" \"-target-feature\" \"-false-deps-perm\" \"-target-feature\" \"-false-deps-popcnt\" \"-target-feature\" \"-false-deps-range\" \"-target-feature\" \"-fast-11bytenop\" \"-target-feature\" \"-fast-15bytenop\" \"-target-feature\" \"-fast-7bytenop\" \"-target-feature\" \"-fast-bextr\" \"-target-feature\" \"-fast-dpwssd\" \"-target-feature\" \"-fast-gather\" \"-target-feature\" \"-fast-hops\" \"-target-feature\" \"-fast-imm16\" \"-target-feature\" \"-fast-lzcnt\" \"-target-feature\" \"-fast-movbe\" \"-target-feature\" \"-fast-scalar-fsqrt\" \"-target-feature\" \"-fast-scalar-shift-masks\" \"-target-feature\" \"-fast-shld-rotate\" \"-target-feature\" \"-fast-variable-crosslane-shuffle\" \"-target-feature\" \"-fast-variable-perlane-shuffle\" \"-target-feature\" \"-fast-vector-fsqrt\" \"-target-feature\" \"-fast-vector-shift-masks\" \"-target-feature\" \"-faster-shift-than-shuffle\" \"-target-feature\" \"-fma\" \"-target-feature\" \"-fma4\" \"-target-feature\" \"-fsgsbase\" \"-target-feature\" \"-fsrm\" \"-target-feature\" \"+fxsr\" \"-target-feature\" \"-gfni\" \"-target-feature\" \"-harden-sls-ijmp\" \"-target-feature\" \"-harden-sls-ret\" \"-target-feature\" \"-hreset\" \"-target-feature\" \"-idivl-to-divb\" \"-target-feature\" \"+idivq-to-divl\" \"-target-feature\" \"-inline-asm-use-gpr32\" \"-target-feature\" \"-invpcid\" \"-target-feature\" \"-kl\" \"-target-feature\" \"-lea-sp\" \"-target-feature\" \"-lea-uses-ag\" \"-target-feature\" \"-lvi-cfi\" \"-target-feature\" \"-lvi-load-hardening\" \"-target-feature\" \"-lwp\" \"-target-feature\" \"-lzcnt\" \"-target-feature\" \"+macrofusion\" \"-target-feature\" \"+mmx\" \"-target-feature\" \"-movbe\" \"-target-feature\" \"-movdir64b\" \"-target-feature\" \"-movdiri\" \"-target-feature\" \"-movrs\" \"-target-feature\" \"-mwaitx\" \"-target-feature\" \"-ndd\" \"-target-feature\" \"-nf\" \"-target-feature\" \"-no-bypass-delay\" \"-target-feature\" \"-no-bypass-delay-blend\" \"-target-feature\" \"-no-bypass-delay-mov\" \"-target-feature\" \"-no-bypass-delay-shuffle\" \"-target-feature\" \"+nopl\" \"-target-feature\" \"-pad-short-functions\" \"-target-feature\" \"-pclmul\" \"-target-feature\" \"-pconfig\" \"-target-feature\" \"-pku\" \"-target-feature\" \"-popcnt\" \"-target-feature\" \"-ppx\" \"-target-feature\" \"-prefer-128-bit\" \"-target-feature\" \"-prefer-256-bit\" \"-target-feature\" \"-prefer-legacy-setcc\" \"-target-feature\" \"-prefer-mask-registers\" \"-target-feature\" \"-prefer-movmsk-over-vtest\" \"-target-feature\" \"-prefer-no-gather\" \"-target-feature\" \"-prefer-no-scatter\" \"-target-feature\" \"-prefetchi\" \"-target-feature\" \"-prfchw\" \"-target-feature\" \"-ptwrite\" \"-target-feature\" \"-push2pop2\" \"-target-feature\" \"-raoint\" \"-target-feature\" \"-rdpid\" \"-target-feature\" \"-rdpru\" \"-target-feature\" \"-rdrnd\" \"-target-feature\" \"-rdseed\" \"-target-feature\" \"-retpoline\" \"-target-feature\" \"-retpoline-external-thunk\" \"-target-feature\" \"-retpoline-indirect-branches\" \"-target-feature\" \"-retpoline-indirect-calls\" \"-target-feature\" \"-rtm\" \"-target-feature\" \"-sahf\" \"-target-feature\" \"-sbb-dep-breaking\" \"-target-feature\" \"-serialize\" \"-target-feature\" \"-seses\" \"-target-feature\" \"-sgx\" \"-target-feature\" \"-sha\" \"-target-feature\" \"-sha512\" \"-target-feature\" \"-shstk\" \"-target-feature\" \"+slow-3ops-lea\" \"-target-feature\" \"+slow-incdec\" \"-target-feature\" \"-slow-lea\" \"-target-feature\" \"-slow-pmaddwd\" \"-target-feature\" \"-slow-pmulld\" \"-target-feature\" \"-slow-pmullq\" \"-target-feature\" \"-slow-shld\" \"-target-feature\" \"-slow-two-mem-ops\" \"-target-feature\" \"-slow-unaligned-mem-16\" \"-target-feature\" \"-slow-unaligned-mem-32\" \"-target-feature\" \"-sm3\" \"-target-feature\" \"-sm4\" \"-target-feature\" \"+sse\" \"-target-feature\" \"+sse2\" \"-target-feature\" \"-sse3\" \"-target-feature\" \"-sse4.1\" \"-target-feature\" \"-sse4.2\" \"-target-feature\" \"-sse4a\" \"-target-feature\" \"-sse-unaligned-mem\" \"-target-feature\" \"-ssse3\" \"-target-feature\" \"-tagged-globals\" \"-target-feature\" \"-tbm\" \"-target-feature\" \"-tsxldtrk\" \"-target-feature\" \"-tuning-fast-imm-vector-shift\" \"-target-feature\" \"-uintr\" \"-target-feature\" \"-use-glm-div-sqrt-costs\" \"-target-feature\" \"-use-slm-arith-costs\" \"-target-feature\" \"-usermsr\" \"-target-feature\" \"-vaes\" \"-target-feature\" \"-vpclmulqdq\" \"-target-feature\" \"+vzeroupper\" \"-target-feature\" \"-waitpkg\" \"-target-feature\" \"-wbnoinvd\" \"-target-feature\" \"-widekl\" \"-target-feature\" \"+x87\" \"-target-feature\" \"-xop\" \"-target-feature\" \"-xsave\" \"-target-feature\" \"-xsavec\" \"-target-feature\" \"-xsaveopt\" \"-target-feature\" \"-xsaves\" \"-target-feature\" \"-zu\" \"-faddrsig\" \"-x\" \"c\"" # StringData
	.byte	243
	.byte	242
	.byte	241
	# BuildInfo (0x100C)
	.short	0x1a                            # Record length
	.short	0x1603                          # Record kind: LF_BUILDINFO
	.short	0x5                             # NumArgs
	.long	0x1007                          # Argument: <prior-workspace>/zibra
	.long	0x100a                          # Argument: /home/a/code/phase2-center/dependencies/zig/zig
	.long	0x1008                          # Argument: evidence/numeric-operator-boundaries/original.c
	.long	0x1009                          # Argument
	.long	0x100b                          # Argument: "-cc1" "-triple" "x86_64-unknown-windows-gnu" "-O2" "-S" "-disable-free" "-clear-ast-before-backend" "-disable-llvm-verifier" "-discard-value-names" "-mrelocation-model" "pic" "-pic-level" "2" "-mframe-pointer=all" "-fmath-errno" "-ffp-contract=on" "-fno-rounding-math" "-mconstructor-aliases" "-funwind-tables=2" "-fno-sized-deallocation" "-fno-use-init-array" "-target-cpu" "x86-64" "-tune-cpu" "generic" "-gno-column-info" "-gcodeview" "-debug-info-kind=constructor" "-debugger-tuning=gdb" "-fdebug-compilation-dir=<prior-workspace>/zibra" "-fcoverage-compilation-dir=<prior-workspace>/zibra" "-nostdsysteminc" "-nobuiltininc" "-resource-dir" "/home/a/code/phase2-center/dependencies/lib/clang/22" "-dependency-file" ".zig-cache/tmp/53b2914583764ef5-original.s.d" "-MT" ".zig-cache/tmp/53b2914583764ef5-original.s" "-sys-header-deps" "-MV" "-isystem" "/home/a/code/phase2-center/dependencies/zig/lib/include" "-isystem" "/home/a/code/phase2-center/dependencies/zig/lib/libc/include/x86_64-windows-gnu" "-isystem" "/home/a/code/phase2-center/dependencies/zig/lib/libc/include/generic-mingw" "-isystem" "/home/a/code/phase2-center/dependencies/zig/lib/libc/include/x86_64-windows-any" "-isystem" "/home/a/code/phase2-center/dependencies/zig/lib/libc/include/any-windows-any" "-D" "NDEBUG" "-D" "__MSVCRT_VERSION__=0xE00" "-D" "_WIN32_WINNT=0x0a00" "-D" "__CRT__NO_INLINE" "-U" "NDEBUG" "-Wno-pragma-pack" "-Werror=date-time" "-ferror-limit" "19" "-fno-use-cxa-atexit" "-fgnuc-version=4.2.1" "-fskip-odr-check-in-gmf" "-exception-model=seh" "-fno-spell-checking" "-vectorize-loops" "-vectorize-slp" "-target-cpu" "x86-64" "-target-feature" "-16bit-mode" "-target-feature" "-32bit-mode" "-target-feature" "+64bit" "-target-feature" "-adx" "-target-feature" "-aes" "-target-feature" "-allow-light-256-bit" "-target-feature" "-amx-avx512" "-target-feature" "-amx-bf16" "-target-feature" "-amx-complex" "-target-feature" "-amx-fp16" "-target-feature" "-amx-fp8" "-target-feature" "-amx-int8" "-target-feature" "-amx-movrs" "-target-feature" "-amx-tf32" "-target-feature" "-amx-tile" "-target-feature" "-avx" "-target-feature" "-avx10.1" "-target-feature" "-avx10.2" "-target-feature" "-avx2" "-target-feature" "-avx512bf16" "-target-feature" "-avx512bitalg" "-target-feature" "-avx512bw" "-target-feature" "-avx512cd" "-target-feature" "-avx512dq" "-target-feature" "-avx512f" "-target-feature" "-avx512fp16" "-target-feature" "-avx512ifma" "-target-feature" "-avx512vbmi" "-target-feature" "-avx512vbmi2" "-target-feature" "-avx512vl" "-target-feature" "-avx512vnni" "-target-feature" "-avx512vp2intersect" "-target-feature" "-avx512vpopcntdq" "-target-feature" "-avxifma" "-target-feature" "-avxneconvert" "-target-feature" "-avxvnni" "-target-feature" "-avxvnniint16" "-target-feature" "-avxvnniint8" "-target-feature" "-bmi" "-target-feature" "-bmi2" "-target-feature" "-branch-hint" "-target-feature" "-branchfusion" "-target-feature" "-ccmp" "-target-feature" "-cf" "-target-feature" "-cldemote" "-target-feature" "-clflushopt" "-target-feature" "-clwb" "-target-feature" "-clzero" "-target-feature" "+cmov" "-target-feature" "-cmpccxadd" "-target-feature" "-crc32" "-target-feature" "-cx16" "-target-feature" "+cx8" "-target-feature" "-egpr" "-target-feature" "-enqcmd" "-target-feature" "-ermsb" "-target-feature" "-f16c" "-target-feature" "-false-deps-getmant" "-target-feature" "-false-deps-lzcnt-tzcnt" "-target-feature" "-false-deps-mulc" "-target-feature" "-false-deps-mullq" "-target-feature" "-false-deps-perm" "-target-feature" "-false-deps-popcnt" "-target-feature" "-false-deps-range" "-target-feature" "-fast-11bytenop" "-target-feature" "-fast-15bytenop" "-target-feature" "-fast-7bytenop" "-target-feature" "-fast-bextr" "-target-feature" "-fast-dpwssd" "-target-feature" "-fast-gather" "-target-feature" "-fast-hops" "-target-feature" "-fast-imm16" "-target-feature" "-fast-lzcnt" "-target-feature" "-fast-movbe" "-target-feature" "-fast-scalar-fsqrt" "-target-feature" "-fast-scalar-shift-masks" "-target-feature" "-fast-shld-rotate" "-target-feature" "-fast-variable-crosslane-shuffle" "-target-feature" "-fast-variable-perlane-shuffle" "-target-feature" "-fast-vector-fsqrt" "-target-feature" "-fast-vector-shift-masks" "-target-feature" "-faster-shift-than-shuffle" "-target-feature" "-fma" "-target-feature" "-fma4" "-target-feature" "-fsgsbase" "-target-feature" "-fsrm" "-target-feature" "+fxsr" "-target-feature" "-gfni" "-target-feature" "-harden-sls-ijmp" "-target-feature" "-harden-sls-ret" "-target-feature" "-hreset" "-target-feature" "-idivl-to-divb" "-target-feature" "+idivq-to-divl" "-target-feature" "-inline-asm-use-gpr32" "-target-feature" "-invpcid" "-target-feature" "-kl" "-target-feature" "-lea-sp" "-target-feature" "-lea-uses-ag" "-target-feature" "-lvi-cfi" "-target-feature" "-lvi-load-hardening" "-target-feature" "-lwp" "-target-feature" "-lzcnt" "-target-feature" "+macrofusion" "-target-feature" "+mmx" "-target-feature" "-movbe" "-target-feature" "-movdir64b" "-target-feature" "-movdiri" "-target-feature" "-movrs" "-target-feature" "-mwaitx" "-target-feature" "-ndd" "-target-feature" "-nf" "-target-feature" "-no-bypass-delay" "-target-feature" "-no-bypass-delay-blend" "-target-feature" "-no-bypass-delay-mov" "-target-feature" "-no-bypass-delay-shuffle" "-target-feature" "+nopl" "-target-feature" "-pad-short-functions" "-target-feature" "-pclmul" "-target-feature" "-pconfig" "-target-feature" "-pku" "-target-feature" "-popcnt" "-target-feature" "-ppx" "-target-feature" "-prefer-128-bit" "-target-feature" "-prefer-256-bit" "-target-feature" "-prefer-legacy-setcc" "-target-feature" "-prefer-mask-registers" "-target-feature" "-prefer-movmsk-over-vtest" "-target-feature" "-prefer-no-gather" "-target-feature" "-prefer-no-scatter" "-target-feature" "-prefetchi" "-target-feature" "-prfchw" "-target-feature" "-ptwrite" "-target-feature" "-push2pop2" "-target-feature" "-raoint" "-target-feature" "-rdpid" "-target-feature" "-rdpru" "-target-feature" "-rdrnd" "-target-feature" "-rdseed" "-target-feature" "-retpoline" "-target-feature" "-retpoline-external-thunk" "-target-feature" "-retpoline-indirect-branches" "-target-feature" "-retpoline-indirect-calls" "-target-feature" "-rtm" "-target-feature" "-sahf" "-target-feature" "-sbb-dep-breaking" "-target-feature" "-serialize" "-target-feature" "-seses" "-target-feature" "-sgx" "-target-feature" "-sha" "-target-feature" "-sha512" "-target-feature" "-shstk" "-target-feature" "+slow-3ops-lea" "-target-feature" "+slow-incdec" "-target-feature" "-slow-lea" "-target-feature" "-slow-pmaddwd" "-target-feature" "-slow-pmulld" "-target-feature" "-slow-pmullq" "-target-feature" "-slow-shld" "-target-feature" "-slow-two-mem-ops" "-target-feature" "-slow-unaligned-mem-16" "-target-feature" "-slow-unaligned-mem-32" "-target-feature" "-sm3" "-target-feature" "-sm4" "-target-feature" "+sse" "-target-feature" "+sse2" "-target-feature" "-sse3" "-target-feature" "-sse4.1" "-target-feature" "-sse4.2" "-target-feature" "-sse4a" "-target-feature" "-sse-unaligned-mem" "-target-feature" "-ssse3" "-target-feature" "-tagged-globals" "-target-feature" "-tbm" "-target-feature" "-tsxldtrk" "-target-feature" "-tuning-fast-imm-vector-shift" "-target-feature" "-uintr" "-target-feature" "-use-glm-div-sqrt-costs" "-target-feature" "-use-slm-arith-costs" "-target-feature" "-usermsr" "-target-feature" "-vaes" "-target-feature" "-vpclmulqdq" "-target-feature" "+vzeroupper" "-target-feature" "-waitpkg" "-target-feature" "-wbnoinvd" "-target-feature" "-widekl" "-target-feature" "+x87" "-target-feature" "-xop" "-target-feature" "-xsave" "-target-feature" "-xsavec" "-target-feature" "-xsaveopt" "-target-feature" "-xsaves" "-target-feature" "-zu" "-faddrsig" "-x" "c"
	.byte	242
	.byte	241
	.addrsig
