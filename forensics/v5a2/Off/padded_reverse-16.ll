declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

@spl.global.x = global [64 x [193 x i32]] zeroinitializer
@spl.global.y = global [64 x [193 x i32]] zeroinitializer


define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v3 = call i32 @read()
  %v5 = call i32 @read()
  %v10 = icmp slt i32 0, %v1
  %v67 = add i32 %v3, %v5
  %v70 = icmp slt i32 1, %v3
  %v118 = add i32 %v67, 1
  %v128 = sub i32 %v3, 1
  br i1 %v10, label %while.body.0, label %while.end.1
while.body.0:
  %merge0 = phi i32 [ 0, %entry ], [ %v101, %while.end.3 ]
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
  %v34 = getelementptr [64 x [193 x i32]], ptr @spl.global.x, i32 0, i32 %v20
  %v37 = mul i64 %v13, 1808407283
  %v38 = ashr i64 %v37, 35
  %v39 = trunc i64 %v38 to i32
  %v41 = sub i32 %v39, %v17
  %v42 = mul i32 %v41, 19
  %v43 = sub i32 %merge0, %v42
  %v44 = getelementptr [193 x i32], ptr %v34, i32 0, i32 %v43
  %v47 = add i32 %merge0, %merge2
  store i32 %v47, ptr %v44
  %v49 = getelementptr [64 x [193 x i32]], ptr @spl.global.y, i32 0, i32 %v32
  %v52 = mul i64 %v13, 2987803337
  %v53 = ashr i64 %v52, 36
  %v54 = trunc i64 %v53 to i32
  %v56 = sub i32 %v54, %v17
  %v57 = mul i32 %v56, 23
  %v58 = sub i32 %merge0, %v57
  %v59 = getelementptr [193 x i32], ptr %v49, i32 0, i32 %v58
  %v62 = sub i32 %merge0, %merge2
  store i32 %v62, ptr %v59
  %v115 = getelementptr [193 x i32], ptr %v49, i32 0, i32 1
  %v119 = getelementptr [193 x i32], ptr %v34, i32 0, i32 %v118
  %v123 = getelementptr [193 x i32], ptr %v49, i32 0, i32 3
  %v126 = getelementptr i32, ptr %v115, i32 %v128
  br i1 %v70, label %while.body.2, label %while.end.3
while.body.2:
  %merge4 = phi i32 [ %merge2, %while.body.0 ], [ %v92, %while.body.2 ]
  %v116 = phi ptr [ %v115, %while.body.0 ], [ %v117, %while.body.2 ]
  %v120 = phi ptr [ %v119, %while.body.0 ], [ %v121, %while.body.2 ]
  %v124 = phi ptr [ %v123, %while.body.0 ], [ %v125, %while.body.2 ]
  %v76 = load i32, ptr %v116
  %v77 = add i32 %merge4, %v76
  %v83 = load i32, ptr %v120
  %v84 = add i32 %v77, %v83
  %v90 = load i32, ptr %v124
  %v91 = mul i32 2, %v90
  %v92 = add i32 %v84, %v91
  %v117 = getelementptr i32, ptr %v116, i32 1
  %v121 = getelementptr i32, ptr %v120, i32 -1
  %v125 = getelementptr i32, ptr %v124, i32 1
  %v127 = icmp ne ptr %v117, %v126
  br i1 %v127, label %while.body.2, label %while.end.3
while.end.3:
  %merge19 = phi i32 [ %merge2, %while.body.0 ], [ %v92, %while.body.2 ]
  %v101 = add i32 %merge0, 1
  %v104 = icmp slt i32 %v101, %v1
  br i1 %v104, label %while.body.0, label %while.end.1
while.end.1:
  %merge12 = phi i32 [ 0, %entry ], [ %merge19, %while.end.3 ]
  %v106 = call i32 @write(i32 %merge12)
  %v107 = getelementptr [64 x [193 x i32]], ptr @spl.global.x, i32 0, i32 0
  %v108 = getelementptr [193 x i32], ptr %v107, i32 0, i32 0
  %v109 = load i32, ptr %v108
  %v110 = call i32 @write(i32 %v109)
  %v111 = getelementptr [64 x [193 x i32]], ptr @spl.global.y, i32 0, i32 0
  %v112 = getelementptr [193 x i32], ptr %v111, i32 0, i32 1
  %v113 = load i32, ptr %v112
  %v114 = call i32 @write(i32 %v113)
  ret i32 0

}
