; ModuleID = 'evidence/numeric-cast-boundaries/original.c'
source_filename = "evidence/numeric-cast-boundaries/original.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux5.10.0-musl"

@.str = private unnamed_addr constant [2 x i8] c"0\00", align 1, !dbg !0
@.str.1 = private unnamed_addr constant [3 x i8] c"-0\00", align 1, !dbg !7
@.str.2 = private unnamed_addr constant [5 x i8] c"0.25\00", align 1, !dbg !12
@.str.3 = private unnamed_addr constant [6 x i8] c"-0.25\00", align 1, !dbg !17
@.str.4 = private unnamed_addr constant [4 x i8] c"0.5\00", align 1, !dbg !22
@.str.5 = private unnamed_addr constant [5 x i8] c"-0.5\00", align 1, !dbg !27
@.str.6 = private unnamed_addr constant [4 x i8] c"1.5\00", align 1, !dbg !29
@.str.7 = private unnamed_addr constant [5 x i8] c"-1.5\00", align 1, !dbg !31
@.str.8 = private unnamed_addr constant [6 x i8] c"32767\00", align 1, !dbg !33
@.str.9 = private unnamed_addr constant [6 x i8] c"32768\00", align 1, !dbg !35
@.str.10 = private unnamed_addr constant [7 x i8] c"-32768\00", align 1, !dbg !37
@.str.11 = private unnamed_addr constant [7 x i8] c"-32769\00", align 1, !dbg !42
@.str.12 = private unnamed_addr constant [6 x i8] c"65535\00", align 1, !dbg !44
@.str.13 = private unnamed_addr constant [6 x i8] c"65536\00", align 1, !dbg !46
@.str.14 = private unnamed_addr constant [11 x i8] c"2147483520\00", align 1, !dbg !48
@.str.15 = private unnamed_addr constant [11 x i8] c"2147483647\00", align 1, !dbg !53
@.str.16 = private unnamed_addr constant [11 x i8] c"2147483648\00", align 1, !dbg !55
@.str.17 = private unnamed_addr constant [11 x i8] c"2147483904\00", align 1, !dbg !57
@.str.18 = private unnamed_addr constant [12 x i8] c"-2147483648\00", align 1, !dbg !59
@.str.19 = private unnamed_addr constant [12 x i8] c"-2147483904\00", align 1, !dbg !64
@.str.20 = private unnamed_addr constant [11 x i8] c"4294967040\00", align 1, !dbg !66
@.str.21 = private unnamed_addr constant [11 x i8] c"4294967295\00", align 1, !dbg !68
@.str.22 = private unnamed_addr constant [11 x i8] c"4294967296\00", align 1, !dbg !70
@.str.23 = private unnamed_addr constant [20 x i8] c"9223372036854775807\00", align 1, !dbg !72
@.str.24 = private unnamed_addr constant [21 x i8] c"18446744073709551615\00", align 1, !dbg !77
@.str.25 = private unnamed_addr constant [15 x i8] c"3.402823466e38\00", align 1, !dbg !82
@.str.26 = private unnamed_addr constant [16 x i8] c"-3.402823466e38\00", align 1, !dbg !87
@.str.27 = private unnamed_addr constant [5 x i8] c"1e39\00", align 1, !dbg !92
@.str.28 = private unnamed_addr constant [6 x i8] c"-1e39\00", align 1, !dbg !94
@.str.29 = private unnamed_addr constant [6 x i8] c"1e-50\00", align 1, !dbg !96
@.str.30 = private unnamed_addr constant [16 x i8] c"1.401298464e-45\00", align 1, !dbg !98
@.str.31 = private unnamed_addr constant [4 x i8] c"inf\00", align 1, !dbg !100
@.str.32 = private unnamed_addr constant [5 x i8] c"-inf\00", align 1, !dbg !102
@.str.33 = private unnamed_addr constant [4 x i8] c"nan\00", align 1, !dbg !104
@__const.main.values = private unnamed_addr constant [34 x ptr] [ptr @.str, ptr @.str.1, ptr @.str.2, ptr @.str.3, ptr @.str.4, ptr @.str.5, ptr @.str.6, ptr @.str.7, ptr @.str.8, ptr @.str.9, ptr @.str.10, ptr @.str.11, ptr @.str.12, ptr @.str.13, ptr @.str.14, ptr @.str.15, ptr @.str.16, ptr @.str.17, ptr @.str.18, ptr @.str.19, ptr @.str.20, ptr @.str.21, ptr @.str.22, ptr @.str.23, ptr @.str.24, ptr @.str.25, ptr @.str.26, ptr @.str.27, ptr @.str.28, ptr @.str.29, ptr @.str.30, ptr @.str.31, ptr @.str.32, ptr @.str.33], align 16
@.str.34 = private unnamed_addr constant [20 x i8] c"%s %d %d %zu %d %u\0A\00", align 1, !dbg !106

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local i32 @print_args(float noundef %0) local_unnamed_addr #0 !dbg !123 {
    #dbg_value(float %0, !128, !DIExpression(), !129)
  %2 = fptosi float %0 to i32, !dbg !130
  ret i32 %2, !dbg !131
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local signext i16 @val2str(float noundef %0) local_unnamed_addr #0 !dbg !132 {
    #dbg_value(float %0, !137, !DIExpression(), !139)
  %2 = fptosi float %0 to i16, !dbg !140
    #dbg_value(i16 %2, !138, !DIExpression(), !139)
  ret i16 %2, !dbg !141
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local i64 @eval_aname(float noundef %0) local_unnamed_addr #0 !dbg !142 {
    #dbg_value(float %0, !149, !DIExpression(), !150)
  %2 = fptoui float %0 to i64, !dbg !151
  ret i64 %2, !dbg !152
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local i32 @get_var(double noundef %0) local_unnamed_addr #0 !dbg !153 {
    #dbg_value(double %0, !158, !DIExpression(), !159)
  %2 = fptosi double %0 to i32, !dbg !160
  ret i32 %2, !dbg !161
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local i32 @mk_var(float noundef %0) local_unnamed_addr #0 !dbg !162 {
    #dbg_value(float %0, !167, !DIExpression(), !168)
  %2 = fptoui float %0 to i32, !dbg !169
  ret i32 %2, !dbg !170
}

; Function Attrs: nofree nounwind uwtable
define dso_local noundef i32 @main() local_unnamed_addr #2 !dbg !171 {
  %1 = alloca float, align 4, !DIAssignID !188
    #dbg_assign(i1 poison, !182, !DIExpression(), !188, ptr %1, !DIExpression(), !189)
  %2 = alloca double, align 8, !DIAssignID !190
    #dbg_assign(i1 poison, !186, !DIExpression(), !190, ptr %2, !DIExpression(), !189)
    #dbg_value(i32 0, !180, !DIExpression(), !191)
  br label %4, !dbg !192

3:                                                ; preds = %4
  ret i32 0, !dbg !193

4:                                                ; preds = %0, %4
  %5 = phi i64 [ 0, %0 ], [ %23, %4 ]
    #dbg_value(i64 %5, !180, !DIExpression(), !191)
  call void @llvm.lifetime.start.p0(ptr nonnull %1), !dbg !194
  %6 = getelementptr inbounds nuw ptr, ptr @__const.main.values, i64 %5, !dbg !195
  %7 = load ptr, ptr %6, align 8, !dbg !195, !tbaa !196
  %8 = tail call double @atof(ptr noundef %7), !dbg !199
  %9 = fptrunc double %8 to float, !dbg !200
  store volatile float %9, ptr %1, align 4, !dbg !201, !tbaa !202, !DIAssignID !204
    #dbg_assign(float %9, !182, !DIExpression(), !204, ptr %1, !DIExpression(), !189)
  call void @llvm.lifetime.start.p0(ptr nonnull %2), !dbg !205
  %10 = tail call double @atof(ptr noundef %7), !dbg !206
  store volatile double %10, ptr %2, align 8, !dbg !207, !tbaa !208, !DIAssignID !210
    #dbg_assign(double %10, !186, !DIExpression(), !210, ptr %2, !DIExpression(), !189)
  %11 = load volatile float, ptr %1, align 4, !dbg !211, !tbaa !202
    #dbg_value(float %11, !128, !DIExpression(), !212)
  %12 = fptosi float %11 to i32, !dbg !214
  %13 = load volatile float, ptr %1, align 4, !dbg !215, !tbaa !202
    #dbg_value(float %13, !137, !DIExpression(), !216)
  %14 = fptosi float %13 to i16, !dbg !218
    #dbg_value(i16 %14, !138, !DIExpression(), !216)
  %15 = sext i16 %14 to i32, !dbg !219
  %16 = load volatile float, ptr %1, align 4, !dbg !220, !tbaa !202
    #dbg_value(float %16, !149, !DIExpression(), !221)
  %17 = fptoui float %16 to i64, !dbg !223
  %18 = load volatile double, ptr %2, align 8, !dbg !224, !tbaa !208
    #dbg_value(double %18, !158, !DIExpression(), !225)
  %19 = fptosi double %18 to i32, !dbg !227
  %20 = load volatile float, ptr %1, align 4, !dbg !228, !tbaa !202
    #dbg_value(float %20, !167, !DIExpression(), !229)
  %21 = fptoui float %20 to i32, !dbg !231
  %22 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.34, ptr noundef %7, i32 noundef %12, i32 noundef %15, i64 noundef %17, i32 noundef %19, i32 noundef %21), !dbg !232
  call void @llvm.lifetime.end.p0(ptr nonnull %2), !dbg !233
  call void @llvm.lifetime.end.p0(ptr nonnull %1), !dbg !233
  %23 = add nuw nsw i64 %5, 1, !dbg !234
    #dbg_value(i64 %23, !180, !DIExpression(), !191)
  %24 = icmp eq i64 %23, 34, !dbg !235
  br i1 %24, label %3, label %4, !dbg !236, !llvm.loop !237
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(read)
declare !dbg !241 dso_local double @atof(ptr noundef captures(none)) local_unnamed_addr #3

; Function Attrs: nofree nounwind
declare !dbg !245 dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #4

attributes #0 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+64bit,+cmov,+cx8,+fxsr,+idivq-to-divl,+macrofusion,+mmx,+nopl,+slow-3ops-lea,+slow-incdec,+sse,+sse2,+vzeroupper,+x87,-16bit-mode,-32bit-mode,-adx,-aes,-allow-light-256-bit,-amx-avx512,-amx-bf16,-amx-complex,-amx-fp16,-amx-fp8,-amx-int8,-amx-movrs,-amx-tf32,-amx-tile,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-bmi,-bmi2,-branch-hint,-branchfusion,-ccmp,-cf,-cldemote,-clflushopt,-clwb,-clzero,-cmpccxadd,-crc32,-cx16,-egpr,-enqcmd,-ermsb,-f16c,-false-deps-getmant,-false-deps-lzcnt-tzcnt,-false-deps-mulc,-false-deps-mullq,-false-deps-perm,-false-deps-popcnt,-false-deps-range,-fast-11bytenop,-fast-15bytenop,-fast-7bytenop,-fast-bextr,-fast-dpwssd,-fast-gather,-fast-hops,-fast-imm16,-fast-lzcnt,-fast-movbe,-fast-scalar-fsqrt,-fast-scalar-shift-masks,-fast-shld-rotate,-fast-variable-crosslane-shuffle,-fast-variable-perlane-shuffle,-fast-vector-fsqrt,-fast-vector-shift-masks,-faster-shift-than-shuffle,-fma,-fma4,-fsgsbase,-fsrm,-gfni,-harden-sls-ijmp,-harden-sls-ret,-hreset,-idivl-to-divb,-inline-asm-use-gpr32,-invpcid,-kl,-lea-sp,-lea-uses-ag,-lvi-cfi,-lvi-load-hardening,-lwp,-lzcnt,-movbe,-movdir64b,-movdiri,-movrs,-mwaitx,-ndd,-nf,-no-bypass-delay,-no-bypass-delay-blend,-no-bypass-delay-mov,-no-bypass-delay-shuffle,-pad-short-functions,-pclmul,-pconfig,-pku,-popcnt,-ppx,-prefer-128-bit,-prefer-256-bit,-prefer-legacy-setcc,-prefer-mask-registers,-prefer-movmsk-over-vtest,-prefer-no-gather,-prefer-no-scatter,-prefetchi,-prfchw,-ptwrite,-push2pop2,-raoint,-rdpid,-rdpru,-rdrnd,-rdseed,-retpoline,-retpoline-external-thunk,-retpoline-indirect-branches,-retpoline-indirect-calls,-rtm,-sahf,-sbb-dep-breaking,-serialize,-seses,-sgx,-sha,-sha512,-shstk,-slow-lea,-slow-pmaddwd,-slow-pmulld,-slow-pmullq,-slow-shld,-slow-two-mem-ops,-slow-unaligned-mem-16,-slow-unaligned-mem-32,-sm3,-sm4,-sse-unaligned-mem,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-tagged-globals,-tbm,-tsxldtrk,-tuning-fast-imm-vector-shift,-uintr,-use-glm-div-sqrt-costs,-use-slm-arith-costs,-usermsr,-vaes,-vpclmulqdq,-waitpkg,-wbnoinvd,-widekl,-xop,-xsave,-xsavec,-xsaveopt,-xsaves,-zu" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { nofree nounwind uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+64bit,+cmov,+cx8,+fxsr,+idivq-to-divl,+macrofusion,+mmx,+nopl,+slow-3ops-lea,+slow-incdec,+sse,+sse2,+vzeroupper,+x87,-16bit-mode,-32bit-mode,-adx,-aes,-allow-light-256-bit,-amx-avx512,-amx-bf16,-amx-complex,-amx-fp16,-amx-fp8,-amx-int8,-amx-movrs,-amx-tf32,-amx-tile,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-bmi,-bmi2,-branch-hint,-branchfusion,-ccmp,-cf,-cldemote,-clflushopt,-clwb,-clzero,-cmpccxadd,-crc32,-cx16,-egpr,-enqcmd,-ermsb,-f16c,-false-deps-getmant,-false-deps-lzcnt-tzcnt,-false-deps-mulc,-false-deps-mullq,-false-deps-perm,-false-deps-popcnt,-false-deps-range,-fast-11bytenop,-fast-15bytenop,-fast-7bytenop,-fast-bextr,-fast-dpwssd,-fast-gather,-fast-hops,-fast-imm16,-fast-lzcnt,-fast-movbe,-fast-scalar-fsqrt,-fast-scalar-shift-masks,-fast-shld-rotate,-fast-variable-crosslane-shuffle,-fast-variable-perlane-shuffle,-fast-vector-fsqrt,-fast-vector-shift-masks,-faster-shift-than-shuffle,-fma,-fma4,-fsgsbase,-fsrm,-gfni,-harden-sls-ijmp,-harden-sls-ret,-hreset,-idivl-to-divb,-inline-asm-use-gpr32,-invpcid,-kl,-lea-sp,-lea-uses-ag,-lvi-cfi,-lvi-load-hardening,-lwp,-lzcnt,-movbe,-movdir64b,-movdiri,-movrs,-mwaitx,-ndd,-nf,-no-bypass-delay,-no-bypass-delay-blend,-no-bypass-delay-mov,-no-bypass-delay-shuffle,-pad-short-functions,-pclmul,-pconfig,-pku,-popcnt,-ppx,-prefer-128-bit,-prefer-256-bit,-prefer-legacy-setcc,-prefer-mask-registers,-prefer-movmsk-over-vtest,-prefer-no-gather,-prefer-no-scatter,-prefetchi,-prfchw,-ptwrite,-push2pop2,-raoint,-rdpid,-rdpru,-rdrnd,-rdseed,-retpoline,-retpoline-external-thunk,-retpoline-indirect-branches,-retpoline-indirect-calls,-rtm,-sahf,-sbb-dep-breaking,-serialize,-seses,-sgx,-sha,-sha512,-shstk,-slow-lea,-slow-pmaddwd,-slow-pmulld,-slow-pmullq,-slow-shld,-slow-two-mem-ops,-slow-unaligned-mem-16,-slow-unaligned-mem-32,-sm3,-sm4,-sse-unaligned-mem,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-tagged-globals,-tbm,-tsxldtrk,-tuning-fast-imm-vector-shift,-uintr,-use-glm-div-sqrt-costs,-use-slm-arith-costs,-usermsr,-vaes,-vpclmulqdq,-waitpkg,-wbnoinvd,-widekl,-xop,-xsave,-xsavec,-xsaveopt,-xsaves,-zu" "tune-cpu"="generic" }
attributes #3 = { mustprogress nocallback nofree nounwind willreturn memory(read) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+64bit,+cmov,+cx8,+fxsr,+idivq-to-divl,+macrofusion,+mmx,+nopl,+slow-3ops-lea,+slow-incdec,+sse,+sse2,+vzeroupper,+x87,-16bit-mode,-32bit-mode,-adx,-aes,-allow-light-256-bit,-amx-avx512,-amx-bf16,-amx-complex,-amx-fp16,-amx-fp8,-amx-int8,-amx-movrs,-amx-tf32,-amx-tile,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-bmi,-bmi2,-branch-hint,-branchfusion,-ccmp,-cf,-cldemote,-clflushopt,-clwb,-clzero,-cmpccxadd,-crc32,-cx16,-egpr,-enqcmd,-ermsb,-f16c,-false-deps-getmant,-false-deps-lzcnt-tzcnt,-false-deps-mulc,-false-deps-mullq,-false-deps-perm,-false-deps-popcnt,-false-deps-range,-fast-11bytenop,-fast-15bytenop,-fast-7bytenop,-fast-bextr,-fast-dpwssd,-fast-gather,-fast-hops,-fast-imm16,-fast-lzcnt,-fast-movbe,-fast-scalar-fsqrt,-fast-scalar-shift-masks,-fast-shld-rotate,-fast-variable-crosslane-shuffle,-fast-variable-perlane-shuffle,-fast-vector-fsqrt,-fast-vector-shift-masks,-faster-shift-than-shuffle,-fma,-fma4,-fsgsbase,-fsrm,-gfni,-harden-sls-ijmp,-harden-sls-ret,-hreset,-idivl-to-divb,-inline-asm-use-gpr32,-invpcid,-kl,-lea-sp,-lea-uses-ag,-lvi-cfi,-lvi-load-hardening,-lwp,-lzcnt,-movbe,-movdir64b,-movdiri,-movrs,-mwaitx,-ndd,-nf,-no-bypass-delay,-no-bypass-delay-blend,-no-bypass-delay-mov,-no-bypass-delay-shuffle,-pad-short-functions,-pclmul,-pconfig,-pku,-popcnt,-ppx,-prefer-128-bit,-prefer-256-bit,-prefer-legacy-setcc,-prefer-mask-registers,-prefer-movmsk-over-vtest,-prefer-no-gather,-prefer-no-scatter,-prefetchi,-prfchw,-ptwrite,-push2pop2,-raoint,-rdpid,-rdpru,-rdrnd,-rdseed,-retpoline,-retpoline-external-thunk,-retpoline-indirect-branches,-retpoline-indirect-calls,-rtm,-sahf,-sbb-dep-breaking,-serialize,-seses,-sgx,-sha,-sha512,-shstk,-slow-lea,-slow-pmaddwd,-slow-pmulld,-slow-pmullq,-slow-shld,-slow-two-mem-ops,-slow-unaligned-mem-16,-slow-unaligned-mem-32,-sm3,-sm4,-sse-unaligned-mem,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-tagged-globals,-tbm,-tsxldtrk,-tuning-fast-imm-vector-shift,-uintr,-use-glm-div-sqrt-costs,-use-slm-arith-costs,-usermsr,-vaes,-vpclmulqdq,-waitpkg,-wbnoinvd,-widekl,-xop,-xsave,-xsavec,-xsaveopt,-xsaves,-zu" "tune-cpu"="generic" }
attributes #4 = { nofree nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+64bit,+cmov,+cx8,+fxsr,+idivq-to-divl,+macrofusion,+mmx,+nopl,+slow-3ops-lea,+slow-incdec,+sse,+sse2,+vzeroupper,+x87,-16bit-mode,-32bit-mode,-adx,-aes,-allow-light-256-bit,-amx-avx512,-amx-bf16,-amx-complex,-amx-fp16,-amx-fp8,-amx-int8,-amx-movrs,-amx-tf32,-amx-tile,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-bmi,-bmi2,-branch-hint,-branchfusion,-ccmp,-cf,-cldemote,-clflushopt,-clwb,-clzero,-cmpccxadd,-crc32,-cx16,-egpr,-enqcmd,-ermsb,-f16c,-false-deps-getmant,-false-deps-lzcnt-tzcnt,-false-deps-mulc,-false-deps-mullq,-false-deps-perm,-false-deps-popcnt,-false-deps-range,-fast-11bytenop,-fast-15bytenop,-fast-7bytenop,-fast-bextr,-fast-dpwssd,-fast-gather,-fast-hops,-fast-imm16,-fast-lzcnt,-fast-movbe,-fast-scalar-fsqrt,-fast-scalar-shift-masks,-fast-shld-rotate,-fast-variable-crosslane-shuffle,-fast-variable-perlane-shuffle,-fast-vector-fsqrt,-fast-vector-shift-masks,-faster-shift-than-shuffle,-fma,-fma4,-fsgsbase,-fsrm,-gfni,-harden-sls-ijmp,-harden-sls-ret,-hreset,-idivl-to-divb,-inline-asm-use-gpr32,-invpcid,-kl,-lea-sp,-lea-uses-ag,-lvi-cfi,-lvi-load-hardening,-lwp,-lzcnt,-movbe,-movdir64b,-movdiri,-movrs,-mwaitx,-ndd,-nf,-no-bypass-delay,-no-bypass-delay-blend,-no-bypass-delay-mov,-no-bypass-delay-shuffle,-pad-short-functions,-pclmul,-pconfig,-pku,-popcnt,-ppx,-prefer-128-bit,-prefer-256-bit,-prefer-legacy-setcc,-prefer-mask-registers,-prefer-movmsk-over-vtest,-prefer-no-gather,-prefer-no-scatter,-prefetchi,-prfchw,-ptwrite,-push2pop2,-raoint,-rdpid,-rdpru,-rdrnd,-rdseed,-retpoline,-retpoline-external-thunk,-retpoline-indirect-branches,-retpoline-indirect-calls,-rtm,-sahf,-sbb-dep-breaking,-serialize,-seses,-sgx,-sha,-sha512,-shstk,-slow-lea,-slow-pmaddwd,-slow-pmulld,-slow-pmullq,-slow-shld,-slow-two-mem-ops,-slow-unaligned-mem-16,-slow-unaligned-mem-32,-sm3,-sm4,-sse-unaligned-mem,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-tagged-globals,-tbm,-tsxldtrk,-tuning-fast-imm-vector-shift,-uintr,-use-glm-div-sqrt-costs,-use-slm-arith-costs,-usermsr,-vaes,-vpclmulqdq,-waitpkg,-wbnoinvd,-widekl,-xop,-xsave,-xsavec,-xsaveopt,-xsaves,-zu" "tune-cpu"="generic" }

!llvm.dbg.cu = !{!108}
!llvm.module.flags = !{!112, !113, !114, !115, !116, !117}
!llvm.ident = !{!118}
!llvm.errno.tbaa = !{!119}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(scope: null, file: !2, line: 10, type: !3, isLocal: true, isDefinition: true)
!2 = !DIFile(filename: "evidence/numeric-cast-boundaries/original.c", directory: "<prior-workspace>/zibra")
!3 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 16, elements: !5)
!4 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!5 = !{!6}
!6 = !DISubrange(count: 2)
!7 = !DIGlobalVariableExpression(var: !8, expr: !DIExpression())
!8 = distinct !DIGlobalVariable(scope: null, file: !2, line: 10, type: !9, isLocal: true, isDefinition: true)
!9 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 24, elements: !10)
!10 = !{!11}
!11 = !DISubrange(count: 3)
!12 = !DIGlobalVariableExpression(var: !13, expr: !DIExpression())
!13 = distinct !DIGlobalVariable(scope: null, file: !2, line: 10, type: !14, isLocal: true, isDefinition: true)
!14 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 40, elements: !15)
!15 = !{!16}
!16 = !DISubrange(count: 5)
!17 = !DIGlobalVariableExpression(var: !18, expr: !DIExpression())
!18 = distinct !DIGlobalVariable(scope: null, file: !2, line: 10, type: !19, isLocal: true, isDefinition: true)
!19 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 48, elements: !20)
!20 = !{!21}
!21 = !DISubrange(count: 6)
!22 = !DIGlobalVariableExpression(var: !23, expr: !DIExpression())
!23 = distinct !DIGlobalVariable(scope: null, file: !2, line: 10, type: !24, isLocal: true, isDefinition: true)
!24 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 32, elements: !25)
!25 = !{!26}
!26 = !DISubrange(count: 4)
!27 = !DIGlobalVariableExpression(var: !28, expr: !DIExpression())
!28 = distinct !DIGlobalVariable(scope: null, file: !2, line: 10, type: !14, isLocal: true, isDefinition: true)
!29 = !DIGlobalVariableExpression(var: !30, expr: !DIExpression())
!30 = distinct !DIGlobalVariable(scope: null, file: !2, line: 10, type: !24, isLocal: true, isDefinition: true)
!31 = !DIGlobalVariableExpression(var: !32, expr: !DIExpression())
!32 = distinct !DIGlobalVariable(scope: null, file: !2, line: 10, type: !14, isLocal: true, isDefinition: true)
!33 = !DIGlobalVariableExpression(var: !34, expr: !DIExpression())
!34 = distinct !DIGlobalVariable(scope: null, file: !2, line: 10, type: !19, isLocal: true, isDefinition: true)
!35 = !DIGlobalVariableExpression(var: !36, expr: !DIExpression())
!36 = distinct !DIGlobalVariable(scope: null, file: !2, line: 10, type: !19, isLocal: true, isDefinition: true)
!37 = !DIGlobalVariableExpression(var: !38, expr: !DIExpression())
!38 = distinct !DIGlobalVariable(scope: null, file: !2, line: 10, type: !39, isLocal: true, isDefinition: true)
!39 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 56, elements: !40)
!40 = !{!41}
!41 = !DISubrange(count: 7)
!42 = !DIGlobalVariableExpression(var: !43, expr: !DIExpression())
!43 = distinct !DIGlobalVariable(scope: null, file: !2, line: 10, type: !39, isLocal: true, isDefinition: true)
!44 = !DIGlobalVariableExpression(var: !45, expr: !DIExpression())
!45 = distinct !DIGlobalVariable(scope: null, file: !2, line: 10, type: !19, isLocal: true, isDefinition: true)
!46 = !DIGlobalVariableExpression(var: !47, expr: !DIExpression())
!47 = distinct !DIGlobalVariable(scope: null, file: !2, line: 10, type: !19, isLocal: true, isDefinition: true)
!48 = !DIGlobalVariableExpression(var: !49, expr: !DIExpression())
!49 = distinct !DIGlobalVariable(scope: null, file: !2, line: 10, type: !50, isLocal: true, isDefinition: true)
!50 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 88, elements: !51)
!51 = !{!52}
!52 = !DISubrange(count: 11)
!53 = !DIGlobalVariableExpression(var: !54, expr: !DIExpression())
!54 = distinct !DIGlobalVariable(scope: null, file: !2, line: 10, type: !50, isLocal: true, isDefinition: true)
!55 = !DIGlobalVariableExpression(var: !56, expr: !DIExpression())
!56 = distinct !DIGlobalVariable(scope: null, file: !2, line: 10, type: !50, isLocal: true, isDefinition: true)
!57 = !DIGlobalVariableExpression(var: !58, expr: !DIExpression())
!58 = distinct !DIGlobalVariable(scope: null, file: !2, line: 10, type: !50, isLocal: true, isDefinition: true)
!59 = !DIGlobalVariableExpression(var: !60, expr: !DIExpression())
!60 = distinct !DIGlobalVariable(scope: null, file: !2, line: 10, type: !61, isLocal: true, isDefinition: true)
!61 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 96, elements: !62)
!62 = !{!63}
!63 = !DISubrange(count: 12)
!64 = !DIGlobalVariableExpression(var: !65, expr: !DIExpression())
!65 = distinct !DIGlobalVariable(scope: null, file: !2, line: 10, type: !61, isLocal: true, isDefinition: true)
!66 = !DIGlobalVariableExpression(var: !67, expr: !DIExpression())
!67 = distinct !DIGlobalVariable(scope: null, file: !2, line: 10, type: !50, isLocal: true, isDefinition: true)
!68 = !DIGlobalVariableExpression(var: !69, expr: !DIExpression())
!69 = distinct !DIGlobalVariable(scope: null, file: !2, line: 10, type: !50, isLocal: true, isDefinition: true)
!70 = !DIGlobalVariableExpression(var: !71, expr: !DIExpression())
!71 = distinct !DIGlobalVariable(scope: null, file: !2, line: 10, type: !50, isLocal: true, isDefinition: true)
!72 = !DIGlobalVariableExpression(var: !73, expr: !DIExpression())
!73 = distinct !DIGlobalVariable(scope: null, file: !2, line: 10, type: !74, isLocal: true, isDefinition: true)
!74 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 160, elements: !75)
!75 = !{!76}
!76 = !DISubrange(count: 20)
!77 = !DIGlobalVariableExpression(var: !78, expr: !DIExpression())
!78 = distinct !DIGlobalVariable(scope: null, file: !2, line: 10, type: !79, isLocal: true, isDefinition: true)
!79 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 168, elements: !80)
!80 = !{!81}
!81 = !DISubrange(count: 21)
!82 = !DIGlobalVariableExpression(var: !83, expr: !DIExpression())
!83 = distinct !DIGlobalVariable(scope: null, file: !2, line: 10, type: !84, isLocal: true, isDefinition: true)
!84 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 120, elements: !85)
!85 = !{!86}
!86 = !DISubrange(count: 15)
!87 = !DIGlobalVariableExpression(var: !88, expr: !DIExpression())
!88 = distinct !DIGlobalVariable(scope: null, file: !2, line: 10, type: !89, isLocal: true, isDefinition: true)
!89 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 128, elements: !90)
!90 = !{!91}
!91 = !DISubrange(count: 16)
!92 = !DIGlobalVariableExpression(var: !93, expr: !DIExpression())
!93 = distinct !DIGlobalVariable(scope: null, file: !2, line: 10, type: !14, isLocal: true, isDefinition: true)
!94 = !DIGlobalVariableExpression(var: !95, expr: !DIExpression())
!95 = distinct !DIGlobalVariable(scope: null, file: !2, line: 10, type: !19, isLocal: true, isDefinition: true)
!96 = !DIGlobalVariableExpression(var: !97, expr: !DIExpression())
!97 = distinct !DIGlobalVariable(scope: null, file: !2, line: 10, type: !19, isLocal: true, isDefinition: true)
!98 = !DIGlobalVariableExpression(var: !99, expr: !DIExpression())
!99 = distinct !DIGlobalVariable(scope: null, file: !2, line: 10, type: !89, isLocal: true, isDefinition: true)
!100 = !DIGlobalVariableExpression(var: !101, expr: !DIExpression())
!101 = distinct !DIGlobalVariable(scope: null, file: !2, line: 10, type: !24, isLocal: true, isDefinition: true)
!102 = !DIGlobalVariableExpression(var: !103, expr: !DIExpression())
!103 = distinct !DIGlobalVariable(scope: null, file: !2, line: 10, type: !14, isLocal: true, isDefinition: true)
!104 = !DIGlobalVariableExpression(var: !105, expr: !DIExpression())
!105 = distinct !DIGlobalVariable(scope: null, file: !2, line: 10, type: !24, isLocal: true, isDefinition: true)
!106 = !DIGlobalVariableExpression(var: !107, expr: !DIExpression())
!107 = distinct !DIGlobalVariable(scope: null, file: !2, line: 13, type: !74, isLocal: true, isDefinition: true)
!108 = distinct !DICompileUnit(language: DW_LANG_C11, file: !2, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !109, globals: !111, splitDebugInlining: false, nameTableKind: None)
!109 = !{!110}
!110 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!111 = !{!0, !7, !12, !17, !22, !27, !29, !31, !33, !35, !37, !42, !44, !46, !48, !53, !55, !57, !59, !64, !66, !68, !70, !72, !77, !82, !87, !92, !94, !96, !98, !100, !102, !104, !106}
!112 = !{i32 7, !"Dwarf Version", i32 4}
!113 = !{i32 2, !"Debug Info Version", i32 3}
!114 = !{i32 1, !"wchar_size", i32 4}
!115 = !{i32 7, !"uwtable", i32 2}
!116 = !{i32 7, !"frame-pointer", i32 2}
!117 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!118 = !{!"clang version 22.1.8"}
!119 = !{!120, !120, i64 0}
!120 = !{!"int", !121, i64 0}
!121 = !{!"omnipotent char", !122, i64 0}
!122 = !{!"Simple C/C++ TBAA"}
!123 = distinct !DISubprogram(name: "print_args", scope: !2, file: !2, line: 4, type: !124, scopeLine: 4, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !108, retainedNodes: !127, keyInstructions: true)
!124 = !DISubroutineType(types: !125)
!125 = !{!110, !126}
!126 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!127 = !{!128}
!128 = !DILocalVariable(name: "v", arg: 1, scope: !123, file: !2, line: 4, type: !126)
!129 = !DILocation(line: 0, scope: !123)
!130 = !DILocation(line: 4, column: 34, scope: !123, atomGroup: 1, atomRank: 2)
!131 = !DILocation(line: 4, column: 27, scope: !123, atomGroup: 1, atomRank: 1)
!132 = distinct !DISubprogram(name: "val2str", scope: !2, file: !2, line: 5, type: !133, scopeLine: 5, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !108, retainedNodes: !136, keyInstructions: true)
!133 = !DISubroutineType(types: !134)
!134 = !{!135, !126}
!135 = !DIBasicType(name: "short", size: 16, encoding: DW_ATE_signed)
!136 = !{!137, !138}
!137 = !DILocalVariable(name: "v", arg: 1, scope: !132, file: !2, line: 5, type: !126)
!138 = !DILocalVariable(name: "result", scope: !132, file: !2, line: 5, type: !135)
!139 = !DILocation(line: 0, scope: !132)
!140 = !DILocation(line: 5, column: 39, scope: !132, atomGroup: 1, atomRank: 2)
!141 = !DILocation(line: 5, column: 42, scope: !132, atomGroup: 3, atomRank: 1)
!142 = distinct !DISubprogram(name: "eval_aname", scope: !2, file: !2, line: 6, type: !143, scopeLine: 6, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !108, retainedNodes: !148, keyInstructions: true)
!143 = !DISubroutineType(types: !144)
!144 = !{!145, !126}
!145 = !DIDerivedType(tag: DW_TAG_typedef, name: "size_t", file: !146, line: 18, baseType: !147)
!146 = !DIFile(filename: "code/phase2-center/dependencies/zig/lib/include/__stddef_size_t.h", directory: "/home/a")
!147 = !DIBasicType(name: "unsigned long", size: 64, encoding: DW_ATE_unsigned)
!148 = !{!149}
!149 = !DILocalVariable(name: "v", arg: 1, scope: !142, file: !2, line: 6, type: !126)
!150 = !DILocation(line: 0, scope: !142)
!151 = !DILocation(line: 6, column: 37, scope: !142, atomGroup: 1, atomRank: 2)
!152 = !DILocation(line: 6, column: 30, scope: !142, atomGroup: 1, atomRank: 1)
!153 = distinct !DISubprogram(name: "get_var", scope: !2, file: !2, line: 7, type: !154, scopeLine: 7, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !108, retainedNodes: !157, keyInstructions: true)
!154 = !DISubroutineType(types: !155)
!155 = !{!110, !156}
!156 = !DIBasicType(name: "double", size: 64, encoding: DW_ATE_float)
!157 = !{!158}
!158 = !DILocalVariable(name: "v", arg: 1, scope: !153, file: !2, line: 7, type: !156)
!159 = !DILocation(line: 0, scope: !153)
!160 = !DILocation(line: 7, column: 32, scope: !153, atomGroup: 1, atomRank: 2)
!161 = !DILocation(line: 7, column: 25, scope: !153, atomGroup: 1, atomRank: 1)
!162 = distinct !DISubprogram(name: "mk_var", scope: !2, file: !2, line: 8, type: !163, scopeLine: 8, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !108, retainedNodes: !166, keyInstructions: true)
!163 = !DISubroutineType(types: !164)
!164 = !{!165, !126}
!165 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!166 = !{!167}
!167 = !DILocalVariable(name: "v", arg: 1, scope: !162, file: !2, line: 8, type: !126)
!168 = !DILocation(line: 0, scope: !162)
!169 = !DILocation(line: 8, column: 39, scope: !162, atomGroup: 1, atomRank: 2)
!170 = !DILocation(line: 8, column: 32, scope: !162, atomGroup: 1, atomRank: 1)
!171 = distinct !DISubprogram(name: "main", scope: !2, file: !2, line: 9, type: !172, scopeLine: 9, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !108, retainedNodes: !173, keyInstructions: true)
!172 = !DISubroutineType(types: !109)
!173 = !{!174, !180, !182, !186}
!174 = !DILocalVariable(name: "values", scope: !171, file: !2, line: 10, type: !175)
!175 = !DICompositeType(tag: DW_TAG_array_type, baseType: !176, size: 2176, elements: !178)
!176 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !177, size: 64)
!177 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !4)
!178 = !{!179}
!179 = !DISubrange(count: 34)
!180 = !DILocalVariable(name: "i", scope: !181, file: !2, line: 11, type: !110)
!181 = distinct !DILexicalBlock(scope: !171, file: !2, line: 11, column: 2)
!182 = !DILocalVariable(name: "f", scope: !183, file: !2, line: 12, type: !185)
!183 = distinct !DILexicalBlock(scope: !184, file: !2, line: 11, column: 62)
!184 = distinct !DILexicalBlock(scope: !181, file: !2, line: 11, column: 2)
!185 = !DIDerivedType(tag: DW_TAG_volatile_type, baseType: !126)
!186 = !DILocalVariable(name: "d", scope: !183, file: !2, line: 12, type: !187)
!187 = !DIDerivedType(tag: DW_TAG_volatile_type, baseType: !156)
!188 = distinct !DIAssignID()
!189 = !DILocation(line: 0, scope: !183)
!190 = distinct !DIAssignID()
!191 = !DILocation(line: 0, scope: !181)
!192 = !DILocation(line: 11, column: 2, scope: !181, atomGroup: 12, atomRank: 1)
!193 = !DILocation(line: 15, column: 2, scope: !171, atomGroup: 10, atomRank: 1)
!194 = !DILocation(line: 12, column: 3, scope: !183)
!195 = !DILocation(line: 12, column: 25, scope: !183)
!196 = !{!197, !197, i64 0}
!197 = !{!"p1 omnipotent char", !198, i64 0}
!198 = !{!"any pointer", !121, i64 0}
!199 = !DILocation(line: 12, column: 20, scope: !183, atomGroup: 5, atomRank: 3)
!200 = !DILocation(line: 12, column: 20, scope: !183, atomGroup: 5, atomRank: 2)
!201 = !DILocation(line: 12, column: 18, scope: !183, atomGroup: 5, atomRank: 1)
!202 = !{!203, !203, i64 0}
!203 = !{!"float", !121, i64 0}
!204 = distinct !DIAssignID()
!205 = !DILocation(line: 12, column: 37, scope: !183)
!206 = !DILocation(line: 12, column: 55, scope: !183, atomGroup: 6, atomRank: 2)
!207 = !DILocation(line: 12, column: 53, scope: !183, atomGroup: 6, atomRank: 1)
!208 = !{!209, !209, i64 0}
!209 = !{!"double", !121, i64 0}
!210 = distinct !DIAssignID()
!211 = !DILocation(line: 13, column: 54, scope: !183)
!212 = !DILocation(line: 0, scope: !123, inlinedAt: !213)
!213 = distinct !DILocation(line: 13, column: 43, scope: !183)
!214 = !DILocation(line: 4, column: 34, scope: !123, inlinedAt: !213, atomGroup: 1, atomRank: 2)
!215 = !DILocation(line: 13, column: 65, scope: !183)
!216 = !DILocation(line: 0, scope: !132, inlinedAt: !217)
!217 = distinct !DILocation(line: 13, column: 57, scope: !183)
!218 = !DILocation(line: 5, column: 39, scope: !132, inlinedAt: !217, atomGroup: 1, atomRank: 2)
!219 = !DILocation(line: 13, column: 57, scope: !183)
!220 = !DILocation(line: 13, column: 79, scope: !183)
!221 = !DILocation(line: 0, scope: !142, inlinedAt: !222)
!222 = distinct !DILocation(line: 13, column: 68, scope: !183)
!223 = !DILocation(line: 6, column: 37, scope: !142, inlinedAt: !222, atomGroup: 1, atomRank: 2)
!224 = !DILocation(line: 13, column: 90, scope: !183)
!225 = !DILocation(line: 0, scope: !153, inlinedAt: !226)
!226 = distinct !DILocation(line: 13, column: 82, scope: !183)
!227 = !DILocation(line: 7, column: 32, scope: !153, inlinedAt: !226, atomGroup: 1, atomRank: 2)
!228 = !DILocation(line: 13, column: 100, scope: !183)
!229 = !DILocation(line: 0, scope: !162, inlinedAt: !230)
!230 = distinct !DILocation(line: 13, column: 93, scope: !183)
!231 = !DILocation(line: 8, column: 39, scope: !162, inlinedAt: !230, atomGroup: 1, atomRank: 2)
!232 = !DILocation(line: 13, column: 3, scope: !183)
!233 = !DILocation(line: 14, column: 2, scope: !184)
!234 = !DILocation(line: 11, column: 58, scope: !184, atomGroup: 7, atomRank: 2)
!235 = !DILocation(line: 11, column: 16, scope: !184, atomGroup: 3, atomRank: 1)
!236 = !DILocation(line: 11, column: 2, scope: !181, atomGroup: 4, atomRank: 1)
!237 = distinct !{!237, !238, !239, !240}
!238 = !DILocation(line: 11, column: 2, scope: !181)
!239 = !DILocation(line: 14, column: 2, scope: !181)
!240 = !{!"llvm.loop.mustprogress"}
!241 = !DISubprogram(name: "atof", scope: !242, file: !242, line: 26, type: !243, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!242 = !DIFile(filename: "code/phase2-center/dependencies/zig/lib/libc/include/generic-musl/stdlib.h", directory: "/home/a")
!243 = !DISubroutineType(types: !244)
!244 = !{!156, !176}
!245 = !DISubprogram(name: "printf", scope: !246, file: !246, line: 109, type: !247, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!246 = !DIFile(filename: "code/phase2-center/dependencies/zig/lib/libc/include/generic-musl/stdio.h", directory: "/home/a")
!247 = !DISubroutineType(types: !248)
!248 = !{!110, !249, null}
!249 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !176)
