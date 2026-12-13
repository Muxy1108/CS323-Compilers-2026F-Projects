declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

@spl.global.data = global [16 x [32 x i32]] zeroinitializer


define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v3 = call i32 @read()
  %v5 = call i32 @read()
  br label %while.body.0
while.body.0:
  %merge27 = phi i32 [ 0, %entry ], [ %v27, %while.end.3 ]
  %v13 = getelementptr [16 x [32 x i32]], ptr @spl.global.data, i32 0, i32 %merge27
  %v18 = add i32 %v5, %merge27
  %v129 = getelementptr [32 x i32], ptr %v13, i32 0, i32 0
  %v132 = getelementptr i32, ptr %v129, i32 32
  br label %while.body.2
while.body.2:
  %merge1 = phi i32 [ 0, %while.body.0 ], [ %v23, %while.body.2 ]
  %v130 = phi ptr [ %v129, %while.body.0 ], [ %v131, %while.body.2 ]
  %v20 = mul i32 %merge1, 3
  %v21 = add i32 %v18, %v20
  store i32 %v21, ptr %v130
  %v23 = add i32 %merge1, 1
  %v131 = getelementptr i32, ptr %v130, i64 1
  %v133 = icmp ne ptr %v131, %v132
  br i1 %v133, label %while.body.2, label %while.end.3
while.end.3:
  %v27 = add i32 %merge27, 1
  %v29 = icmp slt i32 %v27, 16
  br i1 %v29, label %while.body.0, label %while.end.1
while.end.1:
  %v34 = icmp slt i32 0, %v1
  %v53 = icmp slt i32 0, %v3
  br i1 %v34, label %while.body.4, label %while.end.5
while.body.4:
  %merge5 = phi i32 [ 0, %while.end.1 ], [ %v79, %while.end.7 ]
  %merge29 = phi i32 [ 0, %while.end.1 ], [ %merge30, %while.end.7 ]
  %v37 = ashr i32 %merge5, 31
  %v38 = and i32 %v37, 15
  %v39 = add i32 %merge5, %v38
  %v40 = and i32 %v39, -16
  %v41 = sub i32 %merge5, %v40
  %v44 = add i32 %v41, 3
  %v45 = ashr i32 %v44, 31
  %v46 = and i32 %v45, 15
  %v47 = add i32 %v44, %v46
  %v48 = and i32 %v47, -16
  %v49 = sub i32 %v44, %v48
  %v96 = getelementptr [16 x [32 x i32]], ptr @spl.global.data, i32 0, i32 %v41
  %v99 = getelementptr [16 x [32 x i32]], ptr @spl.global.data, i32 0, i32 %v49
  br i1 %v53, label %while.body.6, label %while.end.7
while.body.6:
  %merge10 = phi i32 [ %merge29, %while.body.4 ], [ %v114, %partial.93 ]
  %merge8 = phi i32 [ 0, %while.body.4 ], [ %v115, %partial.93 ]
  %v116 = add i32 %merge8, 1
  %v117 = icmp slt i32 %v116, %v3
  br i1 %v117, label %partial.93, label %partial.94
while.end.7:
  %merge30 = phi i32 [ %merge29, %while.body.4 ], [ %merge10, %partial.94 ], [ %v127, %partial.95 ]
  %v79 = add i32 %merge5, 1
  %v82 = icmp slt i32 %v79, %v1
  br i1 %v82, label %while.body.4, label %while.end.5
while.end.5:
  %merge14 = phi i32 [ 0, %while.end.1 ], [ %merge30, %while.end.7 ]
  %v84 = call i32 @write(i32 %merge14)
  %v85 = getelementptr [16 x [32 x i32]], ptr @spl.global.data, i32 0, i32 3
  %v86 = getelementptr [32 x i32], ptr %v85, i32 0, i32 0
  %v87 = load i32, ptr %v86
  %v88 = call i32 @write(i32 %v87)
  %v89 = getelementptr [16 x [32 x i32]], ptr @spl.global.data, i32 0, i32 7
  %v90 = getelementptr [32 x i32], ptr %v89, i32 0, i32 31
  %v91 = load i32, ptr %v90
  %v92 = call i32 @write(i32 %v91)
  ret i32 0
partial.93:
  %v97 = getelementptr [32 x i32], ptr %v96, i32 0, i32 %merge8
  %v98 = load i32, ptr %v97
  %v100 = getelementptr [32 x i32], ptr %v99, i32 0, i32 %merge8
  %v101 = load i32, ptr %v100
  %v102 = add i32 %merge10, %v98
  %v103 = add i32 %v102, %v101
  %v104 = add i32 %v103, %v98
  %v107 = getelementptr [32 x i32], ptr %v96, i32 0, i32 %v116
  %v108 = load i32, ptr %v107
  %v110 = getelementptr [32 x i32], ptr %v99, i32 0, i32 %v116
  %v111 = load i32, ptr %v110
  %v112 = add i32 %v104, %v108
  %v113 = add i32 %v112, %v111
  %v114 = add i32 %v113, %v108
  %v115 = add i32 %v116, 1
  br label %while.body.6
partial.94:
  %v118 = icmp slt i32 %merge8, %v3
  br i1 %v118, label %partial.95, label %while.end.7
partial.95:
  %v120 = getelementptr [32 x i32], ptr %v96, i32 0, i32 %merge8
  %v121 = load i32, ptr %v120
  %v123 = getelementptr [32 x i32], ptr %v99, i32 0, i32 %merge8
  %v124 = load i32, ptr %v123
  %v125 = add i32 %merge10, %v121
  %v126 = add i32 %v125, %v124
  %v127 = add i32 %v126, %v121
  br label %while.end.7

}
