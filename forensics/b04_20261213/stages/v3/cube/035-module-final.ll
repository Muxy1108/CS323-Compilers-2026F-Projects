declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

@spl.global.a = global [12300 x i32] zeroinitializer
@spl.global.b = global [4096 x i32] zeroinitializer
@spl.global.c = global [4096 x i32] zeroinitializer
@spl.global.d = global [4096 x i32] zeroinitializer
@spl.global.cube = global [4 x [8 x [4096 x i32]]] zeroinitializer


define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v3 = call i32 @read()
  %v135 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 0
  %v138 = getelementptr i32, ptr %v135, i32 4096
  %v140 = getelementptr [4096 x i32], ptr @spl.global.b, i32 0, i32 0
  %v143 = getelementptr [4096 x i32], ptr @spl.global.c, i32 0, i32 0
  %v146 = getelementptr [4096 x i32], ptr @spl.global.d, i32 0, i32 0
  br label %while.body.0
while.body.0:
  %merge0 = phi i32 [ 0, %entry ], [ %v23, %while.body.0 ]
  %v136 = phi ptr [ %v135, %entry ], [ %v137, %while.body.0 ]
  %v141 = phi ptr [ %v140, %entry ], [ %v142, %while.body.0 ]
  %v144 = phi ptr [ %v143, %entry ], [ %v145, %while.body.0 ]
  %v147 = phi ptr [ %v146, %entry ], [ %v148, %while.body.0 ]
  store i32 %merge0, ptr %v136
  %v19 = sub i32 %v3, %merge0
  store i32 %v19, ptr %v141
  %v23 = add i32 %merge0, 1
  store i32 %v23, ptr %v144
  %v28 = add i32 %v3, %merge0
  store i32 %v28, ptr %v147
  %v137 = getelementptr i32, ptr %v136, i64 1
  %v139 = icmp ne ptr %v137, %v138
  %v142 = getelementptr i32, ptr %v141, i64 1
  %v145 = getelementptr i32, ptr %v144, i64 1
  %v148 = getelementptr i32, ptr %v147, i64 1
  br i1 %v139, label %while.body.0, label %while.end.1
while.end.1:
  %v35 = icmp slt i32 0, %v1
  %v38 = icmp slt i32 1, %v3
  br i1 %v35, label %while.body.2, label %while.end.3
while.body.2:
  %merge22 = phi i32 [ 0, %while.end.1 ], [ %v64, %while.end.5 ]
  %merge23 = phi i32 [ 0, %while.end.1 ], [ %merge25, %while.end.5 ]
  %v84 = ashr i32 %merge22, 31
  %v85 = and i32 %v84, 3
  %v91 = and i32 %v84, 7
  %v86 = add i32 %merge22, %v85
  %v92 = add i32 %merge22, %v91
  %v87 = and i32 %v86, -4
  %v93 = and i32 %v92, -8
  %v88 = sub i32 %merge22, %v87
  %v94 = sub i32 %merge22, %v93
  %v89 = getelementptr [4 x [8 x [4096 x i32]]], ptr @spl.global.cube, i32 0, i32 %v88
  %v95 = getelementptr [8 x [4096 x i32]], ptr %v89, i32 0, i32 %v94
  br i1 %v38, label %while.body.4, label %while.end.5
while.body.4:
  %merge7 = phi i32 [ 1, %while.body.2 ], [ %v115, %partial.81 ]
  %merge5 = phi i32 [ %merge23, %while.body.2 ], [ %v114, %partial.81 ]
  %v116 = add i32 %merge7, 1
  %v117 = icmp slt i32 %v116, %v3
  br i1 %v117, label %partial.81, label %partial.82
while.end.5:
  %merge25 = phi i32 [ %merge23, %while.body.2 ], [ %merge5, %partial.82 ], [ %v133, %partial.83 ]
  %v64 = add i32 %merge22, 1
  %v67 = icmp slt i32 %v64, %v1
  br i1 %v67, label %while.body.2, label %while.end.3
while.end.3:
  %merge11 = phi i32 [ 0, %while.end.1 ], [ %merge25, %while.end.5 ]
  %v70 = add i32 %merge11, 1
  %v72 = add i32 %v70, 2
  %v74 = add i32 %v72, 3
  %v75 = call i32 @write(i32 %v74)
  %v77 = sub i32 %v3, 1
  %v78 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %v77
  %v79 = load i32, ptr %v78
  %v80 = call i32 @write(i32 %v79)
  ret i32 0
partial.81:
  %v96 = getelementptr [4096 x i32], ptr %v95, i32 0, i32 %merge7
  %v97 = load i32, ptr %v96
  %v98 = add i32 %merge5, %v97
  %v112 = getelementptr [4096 x i32], ptr %v95, i32 0, i32 %v116
  %v113 = load i32, ptr %v112
  %v114 = add i32 %v98, %v113
  %v115 = add i32 %v116, 1
  br label %while.body.4
partial.82:
  %v118 = icmp slt i32 %merge7, %v3
  br i1 %v118, label %partial.83, label %while.end.5
partial.83:
  %v131 = getelementptr [4096 x i32], ptr %v95, i32 0, i32 %merge7
  %v132 = load i32, ptr %v131
  %v133 = add i32 %merge5, %v132
  br label %while.end.5

}
