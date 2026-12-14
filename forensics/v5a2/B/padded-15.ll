declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

@spl.global.x = global [64 x [131 x i32]] zeroinitializer
@spl.global.y = global [64 x [131 x i32]] zeroinitializer


define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v3 = call i32 @read()
  %v5 = call i32 @read()
  %v10 = icmp slt i32 0, %v1
  %v67 = add i32 %v3, %v5
  %v70 = icmp slt i32 1, %v3
  br i1 %v10, label %while.body.0, label %while.end.1
while.body.0:
  %merge0 = phi i32 [ 0, %entry ], [ %v100, %while.end.3 ]
  %merge2 = phi i32 [ 0, %entry ], [ %merge19, %while.end.3 ]
  %v13 = sext i32 %merge0 to i64
  %v14 = mul i64 %v13, 2216757315
  %v15 = ashr i64 %v14, 36
  %v16 = trunc i64 %v15 to i32
  %v17 = ashr i32 %merge0, 31
  %v18 = sub i32 %v16, %v17
  %v19 = mul i32 %v18, 31
  %v20 = sub i32 %merge0, %v19
  %v24 = add i32 %merge0, %v5
  %v25 = sext i32 %v24 to i64
  %v26 = mul i64 %v25, 2216757315
  %v27 = ashr i64 %v26, 36
  %v28 = trunc i64 %v27 to i32
  %v29 = ashr i32 %v24, 31
  %v30 = sub i32 %v28, %v29
  %v31 = mul i32 %v30, 31
  %v32 = sub i32 %v24, %v31
  %v34 = getelementptr [64 x [131 x i32]], ptr @spl.global.x, i32 0, i32 %v20
  %v37 = mul i64 %v13, 1808407283
  %v38 = ashr i64 %v37, 35
  %v39 = trunc i64 %v38 to i32
  %v41 = sub i32 %v39, %v17
  %v42 = mul i32 %v41, 19
  %v43 = sub i32 %merge0, %v42
  %v44 = getelementptr [131 x i32], ptr %v34, i32 0, i32 %v43
  %v47 = add i32 %merge0, %merge2
  store i32 %v47, ptr %v44
  %v49 = getelementptr [64 x [131 x i32]], ptr @spl.global.y, i32 0, i32 %v32
  %v52 = mul i64 %v13, 2987803337
  %v53 = ashr i64 %v52, 36
  %v54 = trunc i64 %v53 to i32
  %v56 = sub i32 %v54, %v17
  %v57 = mul i32 %v56, 23
  %v58 = sub i32 %merge0, %v57
  %v59 = getelementptr [131 x i32], ptr %v49, i32 0, i32 %v58
  %v62 = sub i32 %merge0, %merge2
  store i32 %v62, ptr %v59
  %v85 = getelementptr [64 x [131 x i32]], ptr @spl.global.x, i32 0, i32 %v32
  %v114 = getelementptr [131 x i32], ptr %v34, i32 0, i32 1
  %v117 = add i32 1, 1
  %v118 = getelementptr [131 x i32], ptr %v85, i32 0, i32 %v117
  %v121 = sub i32 %v3, 1
  %v122 = getelementptr i32, ptr %v114, i32 %v121
  br i1 %v70, label %while.body.2, label %while.end.3
while.body.2:
  %merge4 = phi i32 [ %merge2, %while.body.0 ], [ %v91, %while.body.2 ]
  %merge8 = phi i32 [ %v67, %while.body.0 ], [ %v95, %while.body.2 ]
  %v115 = phi ptr [ %v114, %while.body.0 ], [ %v116, %while.body.2 ]
  %v119 = phi ptr [ %v118, %while.body.0 ], [ %v120, %while.body.2 ]
  %v76 = load i32, ptr %v115
  %v77 = add i32 %merge4, %v76
  %v81 = add i32 %merge8, 2
  %v82 = getelementptr [131 x i32], ptr %v49, i32 0, i32 %v81
  %v83 = load i32, ptr %v82
  %v89 = load i32, ptr %v119
  %v90 = mul i32 %v83, %v89
  %v91 = add i32 %v77, %v90
  %v95 = sub i32 %merge8, 1
  %v116 = getelementptr i32, ptr %v115, i32 1
  %v120 = getelementptr i32, ptr %v119, i32 1
  %v123 = icmp ne ptr %v116, %v122
  br i1 %v123, label %while.body.2, label %while.end.3
while.end.3:
  %merge19 = phi i32 [ %merge2, %while.body.0 ], [ %v91, %while.body.2 ]
  %v100 = add i32 %merge0, 1
  %v103 = icmp slt i32 %v100, %v1
  br i1 %v103, label %while.body.0, label %while.end.1
while.end.1:
  %merge12 = phi i32 [ 0, %entry ], [ %merge19, %while.end.3 ]
  %v105 = call i32 @write(i32 %merge12)
  %v106 = getelementptr [64 x [131 x i32]], ptr @spl.global.x, i32 0, i32 0
  %v107 = getelementptr [131 x i32], ptr %v106, i32 0, i32 0
  %v108 = load i32, ptr %v107
  %v109 = call i32 @write(i32 %v108)
  %v110 = getelementptr [64 x [131 x i32]], ptr @spl.global.y, i32 0, i32 0
  %v111 = getelementptr [131 x i32], ptr %v110, i32 0, i32 1
  %v112 = load i32, ptr %v111
  %v113 = call i32 @write(i32 %v112)
  ret i32 0
}
