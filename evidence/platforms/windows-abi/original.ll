; ModuleID = 'evidence/platforms/windows-abi/original.c'
source_filename = "evidence/platforms/windows-abi/original.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-windows-gnu"

; Function Attrs: nounwind uwtable
define dso_local i64 @probe(i32 noundef %0) local_unnamed_addr #0 !dbg !17 {
    #dbg_value(i32 %0, !22, !DIExpression(), !23)
  switch i32 %0, label %16 [
    i32 0, label %2
    i32 1, label %4
    i32 2, label %6
    i32 3, label %8
    i32 4, label %12
    i32 6, label %14
    i32 7, label %15
  ], !dbg !24

2:                                                ; preds = %1
  %3 = tail call i64 (i32, ...) @isum(i32 noundef 0) #4, !dbg !25
  br label %19, !dbg !25

4:                                                ; preds = %1
  %5 = tail call i64 (i32, ...) @isum(i32 noundef 1, i64 noundef 7) #4, !dbg !27
  br label %19, !dbg !27

6:                                                ; preds = %1
  %7 = tail call i64 (i32, ...) @isum(i32 noundef 7, i64 noundef 1, i64 noundef 2, i64 noundef 3, i64 noundef 4, i64 noundef 5, i64 noundef 6, i64 noundef 7) #4, !dbg !28
  br label %19, !dbg !28

8:                                                ; preds = %1
  %9 = tail call double (i32, ...) @dsum(i32 poison, double noundef 1.500000e+00, double noundef 2.250000e+00, double noundef 3.500000e+00, double noundef 4.000000e+00, double noundef 5.000000e+00, double noundef 0.000000e+00) #4, !dbg !29
  %10 = fmul double %9, 1.000000e+02, !dbg !29
  %11 = fptosi double %10 to i64, !dbg !29
  br label %19, !dbg !29

12:                                               ; preds = %1
  %13 = tail call i64 (i32, i32, i32, i32, i32, ...) @fixed_many(i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i64 noundef 7, i64 noundef 8) #4, !dbg !30
  br label %19, !dbg !30

14:                                               ; preds = %1
  tail call void asm sideeffect "int $($$$)3", "~{dirflag},~{fpsr},~{flags}"() #5, !dbg !31, !srcloc !36
  br label %19, !dbg !37

15:                                               ; preds = %1
    #dbg_value(i32 19, !38, !DIExpression(), !44)
  tail call void asm sideeffect "int $($$$)0x29", "{cx},~{dirflag},~{fpsr},~{flags}"(i32 19) #5, !dbg !46, !srcloc !47
  unreachable, !dbg !46

16:                                               ; preds = %1
  %17 = tail call i32 @actual_windows_symbol(i32 noundef 32) #6, !dbg !48
  %18 = sext i32 %17 to i64, !dbg !48
  br label %19, !dbg !48

19:                                               ; preds = %16, %14, %12, %8, %6, %4, %2
  %20 = phi i64 [ %18, %16 ], [ %3, %2 ], [ %5, %4 ], [ %7, %6 ], [ %11, %8 ], [ %13, %12 ], [ 13, %14 ], !dbg !49
  ret i64 %20, !dbg !50
}

; Function Attrs: nounwind uwtable
define internal i64 @isum(i32 noundef range(i32 0, 8) %0, ...) unnamed_addr #0 !dbg !51 {
  %2 = alloca ptr, align 8, !DIAssignID !61
    #dbg_assign(i1 poison, !56, !DIExpression(), !61, ptr %2, !DIExpression(), !62)
    #dbg_value(i32 %0, !55, !DIExpression(), !62)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #5, !dbg !63
  call void @llvm.va_start.p0(ptr nonnull %2), !dbg !63
  %3 = load ptr, ptr %2, align 8, !dbg !64, !tbaa !65
  %4 = call i64 @consume_ints(i32 noundef %0, ptr noundef %3) #6, !dbg !64
    #dbg_value(i64 %4, !60, !DIExpression(), !62)
  call void @llvm.va_end.p0(ptr nonnull %2), !dbg !68
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #5, !dbg !69
  ret i64 %4, !dbg !68
}

; Function Attrs: nounwind uwtable
define internal double @dsum(i32 %0, ...) unnamed_addr #0 !dbg !70 {
  %2 = alloca ptr, align 8, !DIAssignID !78
    #dbg_assign(i1 poison, !76, !DIExpression(), !78, ptr %2, !DIExpression(), !79)
    #dbg_value(i32 6, !75, !DIExpression(), !79)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #5, !dbg !80
  call void @llvm.va_start.p0(ptr nonnull %2), !dbg !80
  %3 = load ptr, ptr %2, align 8, !dbg !81, !tbaa !65
  %4 = call double @consume_doubles(i32 noundef 6, ptr noundef %3) #6, !dbg !81
    #dbg_value(double %4, !77, !DIExpression(), !79)
  call void @llvm.va_end.p0(ptr nonnull %2), !dbg !82
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #5, !dbg !83
  ret double %4, !dbg !82
}

; Function Attrs: nounwind uwtable
define internal range(i64 -9223372036854775708, -9223372036854775808) i64 @fixed_many(i32 %0, i32 %1, i32 %2, i32 %3, i32 %4, ...) unnamed_addr #0 !dbg !84 {
  %6 = alloca ptr, align 8, !DIAssignID !95
    #dbg_assign(i1 poison, !93, !DIExpression(), !95, ptr %6, !DIExpression(), !96)
    #dbg_value(i32 10, !88, !DIExpression(), !96)
    #dbg_value(i32 20, !89, !DIExpression(), !96)
    #dbg_value(i32 30, !90, !DIExpression(), !96)
    #dbg_value(i32 40, !91, !DIExpression(), !96)
    #dbg_value(i32 2, !92, !DIExpression(), !96)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #5, !dbg !97
  call void @llvm.va_start.p0(ptr nonnull %6), !dbg !97
  %7 = load ptr, ptr %6, align 8, !dbg !98, !tbaa !65
  %8 = call i64 @consume_ints(i32 noundef 2, ptr noundef %7) #6, !dbg !98
  %9 = add nsw i64 %8, 100, !dbg !98
    #dbg_value(i64 %9, !94, !DIExpression(), !96)
  call void @llvm.va_end.p0(ptr nonnull %6), !dbg !99
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #5, !dbg !100
  ret i64 %9, !dbg !99
}

declare dso_local i32 @actual_windows_symbol(i32 noundef) local_unnamed_addr #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #3

declare dso_local i64 @consume_ints(i32 noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #2

declare dso_local double @consume_doubles(i32 noundef, ptr noundef) local_unnamed_addr #1

attributes #0 = { nounwind uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+64bit,+cmov,+cx8,+fxsr,+idivq-to-divl,+macrofusion,+mmx,+nopl,+slow-3ops-lea,+slow-incdec,+sse,+sse2,+vzeroupper,+x87,-16bit-mode,-32bit-mode,-adx,-aes,-allow-light-256-bit,-amx-avx512,-amx-bf16,-amx-complex,-amx-fp16,-amx-fp8,-amx-int8,-amx-movrs,-amx-tf32,-amx-tile,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-bmi,-bmi2,-branch-hint,-branchfusion,-ccmp,-cf,-cldemote,-clflushopt,-clwb,-clzero,-cmpccxadd,-crc32,-cx16,-egpr,-enqcmd,-ermsb,-f16c,-false-deps-getmant,-false-deps-lzcnt-tzcnt,-false-deps-mulc,-false-deps-mullq,-false-deps-perm,-false-deps-popcnt,-false-deps-range,-fast-11bytenop,-fast-15bytenop,-fast-7bytenop,-fast-bextr,-fast-dpwssd,-fast-gather,-fast-hops,-fast-imm16,-fast-lzcnt,-fast-movbe,-fast-scalar-fsqrt,-fast-scalar-shift-masks,-fast-shld-rotate,-fast-variable-crosslane-shuffle,-fast-variable-perlane-shuffle,-fast-vector-fsqrt,-fast-vector-shift-masks,-faster-shift-than-shuffle,-fma,-fma4,-fsgsbase,-fsrm,-gfni,-harden-sls-ijmp,-harden-sls-ret,-hreset,-idivl-to-divb,-inline-asm-use-gpr32,-invpcid,-kl,-lea-sp,-lea-uses-ag,-lvi-cfi,-lvi-load-hardening,-lwp,-lzcnt,-movbe,-movdir64b,-movdiri,-movrs,-mwaitx,-ndd,-nf,-no-bypass-delay,-no-bypass-delay-blend,-no-bypass-delay-mov,-no-bypass-delay-shuffle,-pad-short-functions,-pclmul,-pconfig,-pku,-popcnt,-ppx,-prefer-128-bit,-prefer-256-bit,-prefer-legacy-setcc,-prefer-mask-registers,-prefer-movmsk-over-vtest,-prefer-no-gather,-prefer-no-scatter,-prefetchi,-prfchw,-ptwrite,-push2pop2,-raoint,-rdpid,-rdpru,-rdrnd,-rdseed,-retpoline,-retpoline-external-thunk,-retpoline-indirect-branches,-retpoline-indirect-calls,-rtm,-sahf,-sbb-dep-breaking,-serialize,-seses,-sgx,-sha,-sha512,-shstk,-slow-lea,-slow-pmaddwd,-slow-pmulld,-slow-pmullq,-slow-shld,-slow-two-mem-ops,-slow-unaligned-mem-16,-slow-unaligned-mem-32,-sm3,-sm4,-sse-unaligned-mem,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-tagged-globals,-tbm,-tsxldtrk,-tuning-fast-imm-vector-shift,-uintr,-use-glm-div-sqrt-costs,-use-slm-arith-costs,-usermsr,-vaes,-vpclmulqdq,-waitpkg,-wbnoinvd,-widekl,-xop,-xsave,-xsavec,-xsaveopt,-xsaves,-zu" "tune-cpu"="generic" }
attributes #1 = { "frame-pointer"="all" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+64bit,+cmov,+cx8,+fxsr,+idivq-to-divl,+macrofusion,+mmx,+nopl,+slow-3ops-lea,+slow-incdec,+sse,+sse2,+vzeroupper,+x87,-16bit-mode,-32bit-mode,-adx,-aes,-allow-light-256-bit,-amx-avx512,-amx-bf16,-amx-complex,-amx-fp16,-amx-fp8,-amx-int8,-amx-movrs,-amx-tf32,-amx-tile,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-bmi,-bmi2,-branch-hint,-branchfusion,-ccmp,-cf,-cldemote,-clflushopt,-clwb,-clzero,-cmpccxadd,-crc32,-cx16,-egpr,-enqcmd,-ermsb,-f16c,-false-deps-getmant,-false-deps-lzcnt-tzcnt,-false-deps-mulc,-false-deps-mullq,-false-deps-perm,-false-deps-popcnt,-false-deps-range,-fast-11bytenop,-fast-15bytenop,-fast-7bytenop,-fast-bextr,-fast-dpwssd,-fast-gather,-fast-hops,-fast-imm16,-fast-lzcnt,-fast-movbe,-fast-scalar-fsqrt,-fast-scalar-shift-masks,-fast-shld-rotate,-fast-variable-crosslane-shuffle,-fast-variable-perlane-shuffle,-fast-vector-fsqrt,-fast-vector-shift-masks,-faster-shift-than-shuffle,-fma,-fma4,-fsgsbase,-fsrm,-gfni,-harden-sls-ijmp,-harden-sls-ret,-hreset,-idivl-to-divb,-inline-asm-use-gpr32,-invpcid,-kl,-lea-sp,-lea-uses-ag,-lvi-cfi,-lvi-load-hardening,-lwp,-lzcnt,-movbe,-movdir64b,-movdiri,-movrs,-mwaitx,-ndd,-nf,-no-bypass-delay,-no-bypass-delay-blend,-no-bypass-delay-mov,-no-bypass-delay-shuffle,-pad-short-functions,-pclmul,-pconfig,-pku,-popcnt,-ppx,-prefer-128-bit,-prefer-256-bit,-prefer-legacy-setcc,-prefer-mask-registers,-prefer-movmsk-over-vtest,-prefer-no-gather,-prefer-no-scatter,-prefetchi,-prfchw,-ptwrite,-push2pop2,-raoint,-rdpid,-rdpru,-rdrnd,-rdseed,-retpoline,-retpoline-external-thunk,-retpoline-indirect-branches,-retpoline-indirect-calls,-rtm,-sahf,-sbb-dep-breaking,-serialize,-seses,-sgx,-sha,-sha512,-shstk,-slow-lea,-slow-pmaddwd,-slow-pmulld,-slow-pmullq,-slow-shld,-slow-two-mem-ops,-slow-unaligned-mem-16,-slow-unaligned-mem-32,-sm3,-sm4,-sse-unaligned-mem,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-tagged-globals,-tbm,-tsxldtrk,-tuning-fast-imm-vector-shift,-uintr,-use-glm-div-sqrt-costs,-use-slm-arith-costs,-usermsr,-vaes,-vpclmulqdq,-waitpkg,-wbnoinvd,-widekl,-xop,-xsave,-xsavec,-xsaveopt,-xsaves,-zu" "tune-cpu"="generic" }
attributes #2 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #3 = { mustprogress nocallback nofree nosync nounwind willreturn }
attributes #4 = { nobuiltin "no-builtins" }
attributes #5 = { nounwind }
attributes #6 = { nobuiltin nounwind "no-builtins" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!4, !5, !6, !7, !8, !9, !10, !11}
!llvm.ident = !{!12}
!llvm.errno.tbaa = !{!13}

!0 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "evidence/platforms/windows-abi/original.c", directory: "/home/a/research/zibra", checksumkind: CSK_MD5, checksum: "465d4b6b0ae44b0121b3e39570e22d40")
!2 = !{!3}
!3 = !DIBasicType(name: "long long", size: 64, encoding: DW_ATE_signed)
!4 = !{i32 2, !"CodeView", i32 1}
!5 = !{i32 2, !"Debug Info Version", i32 3}
!6 = !{i32 1, !"wchar_size", i32 2}
!7 = !{i32 8, !"PIC Level", i32 2}
!8 = !{i32 7, !"uwtable", i32 2}
!9 = !{i32 7, !"frame-pointer", i32 2}
!10 = !{i32 1, !"MaxTLSAlign", i32 65536}
!11 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!12 = !{!"clang version 22.1.8"}
!13 = !{!14, !14, i64 0}
!14 = !{!"int", !15, i64 0}
!15 = !{!"omnipotent char", !16, i64 0}
!16 = !{!"Simple C/C++ TBAA"}
!17 = distinct !DISubprogram(name: "probe", scope: !1, file: !1, line: 22, type: !18, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !21)
!18 = !DISubroutineType(types: !19)
!19 = !{!3, !20}
!20 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!21 = !{!22}
!22 = !DILocalVariable(name: "mode", arg: 1, scope: !17, file: !1, line: 22, type: !20)
!23 = !DILocation(line: 0, scope: !17)
!24 = !DILocation(line: 23, scope: !17)
!25 = !DILocation(line: 24, scope: !26)
!26 = distinct !DILexicalBlock(scope: !17, file: !1, line: 23)
!27 = !DILocation(line: 25, scope: !26)
!28 = !DILocation(line: 26, scope: !26)
!29 = !DILocation(line: 27, scope: !26)
!30 = !DILocation(line: 28, scope: !26)
!31 = !DILocation(line: 3, scope: !32, inlinedAt: !35)
!32 = distinct !DISubprogram(name: "debugbreak", scope: !1, file: !1, line: 3, type: !33, scopeLine: 3, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!33 = !DISubroutineType(types: !34)
!34 = !{null}
!35 = distinct !DILocation(line: 29, scope: !26)
!36 = !{i64 164}
!37 = !DILocation(line: 29, scope: !26)
!38 = !DILocalVariable(name: "_Code", arg: 1, scope: !39, file: !1, line: 4, type: !42)
!39 = distinct !DISubprogram(name: "fastfail", scope: !1, file: !1, line: 4, type: !40, scopeLine: 4, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !43)
!40 = !DISubroutineType(types: !41)
!41 = !{null, !42}
!42 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!43 = !{!38}
!44 = !DILocation(line: 0, scope: !39, inlinedAt: !45)
!45 = distinct !DILocation(line: 30, scope: !26)
!46 = !DILocation(line: 4, scope: !39, inlinedAt: !45)
!47 = !{i64 244}
!48 = !DILocation(line: 31, scope: !26)
!49 = !DILocation(line: 0, scope: !26)
!50 = !DILocation(line: 33, scope: !17)
!51 = distinct !DISubprogram(name: "isum", scope: !1, file: !1, line: 5, type: !52, scopeLine: 5, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !54)
!52 = !DISubroutineType(types: !53)
!53 = !{!3, !20, null}
!54 = !{!55, !56, !60}
!55 = !DILocalVariable(name: "count", arg: 1, scope: !51, file: !1, line: 5, type: !20)
!56 = !DILocalVariable(name: "ap", scope: !51, file: !1, line: 6, type: !57)
!57 = !DIDerivedType(tag: DW_TAG_typedef, name: "__builtin_va_list", file: !1, baseType: !58)
!58 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !59, size: 64)
!59 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!60 = !DILocalVariable(name: "total", scope: !51, file: !1, line: 7, type: !3)
!61 = distinct !DIAssignID()
!62 = !DILocation(line: 0, scope: !51)
!63 = !DILocation(line: 6, scope: !51)
!64 = !DILocation(line: 7, scope: !51)
!65 = !{!66, !66, i64 0}
!66 = !{!"p1 omnipotent char", !67, i64 0}
!67 = !{!"any pointer", !15, i64 0}
!68 = !DILocation(line: 8, scope: !51)
!69 = !DILocation(line: 9, scope: !51)
!70 = distinct !DISubprogram(name: "dsum", scope: !1, file: !1, line: 15, type: !71, scopeLine: 15, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !74)
!71 = !DISubroutineType(types: !72)
!72 = !{!73, !20, null}
!73 = !DIBasicType(name: "double", size: 64, encoding: DW_ATE_float)
!74 = !{!75, !76, !77}
!75 = !DILocalVariable(name: "count", arg: 1, scope: !70, file: !1, line: 15, type: !20)
!76 = !DILocalVariable(name: "ap", scope: !70, file: !1, line: 16, type: !57)
!77 = !DILocalVariable(name: "total", scope: !70, file: !1, line: 17, type: !73)
!78 = distinct !DIAssignID()
!79 = !DILocation(line: 0, scope: !70)
!80 = !DILocation(line: 16, scope: !70)
!81 = !DILocation(line: 17, scope: !70)
!82 = !DILocation(line: 18, scope: !70)
!83 = !DILocation(line: 19, scope: !70)
!84 = distinct !DISubprogram(name: "fixed_many", scope: !1, file: !1, line: 10, type: !85, scopeLine: 10, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !87)
!85 = !DISubroutineType(types: !86)
!86 = !{!3, !20, !20, !20, !20, !20, null}
!87 = !{!88, !89, !90, !91, !92, !93, !94}
!88 = !DILocalVariable(name: "a", arg: 1, scope: !84, file: !1, line: 10, type: !20)
!89 = !DILocalVariable(name: "b", arg: 2, scope: !84, file: !1, line: 10, type: !20)
!90 = !DILocalVariable(name: "c", arg: 3, scope: !84, file: !1, line: 10, type: !20)
!91 = !DILocalVariable(name: "d", arg: 4, scope: !84, file: !1, line: 10, type: !20)
!92 = !DILocalVariable(name: "count", arg: 5, scope: !84, file: !1, line: 10, type: !20)
!93 = !DILocalVariable(name: "ap", scope: !84, file: !1, line: 11, type: !57)
!94 = !DILocalVariable(name: "total", scope: !84, file: !1, line: 12, type: !3)
!95 = distinct !DIAssignID()
!96 = !DILocation(line: 0, scope: !84)
!97 = !DILocation(line: 11, scope: !84)
!98 = !DILocation(line: 12, scope: !84)
!99 = !DILocation(line: 13, scope: !84)
!100 = !DILocation(line: 14, scope: !84)
