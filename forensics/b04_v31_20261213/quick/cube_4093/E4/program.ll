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
  %v81 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 0
  %v84 = getelementptr i32, ptr %v81, i32 4096
  %v86 = getelementptr [4096 x i32], ptr @spl.global.b, i32 0, i32 0
  %v89 = getelementptr [4096 x i32], ptr @spl.global.c, i32 0, i32 0
  %v92 = getelementptr [4096 x i32], ptr @spl.global.d, i32 0, i32 0
  br label %while.body.0
while.body.0:
  %merge0 = phi i32 [ 0, %entry ], [ %v23, %while.body.0 ]
  %v82 = phi ptr [ %v81, %entry ], [ %v83, %while.body.0 ]
  %v87 = phi ptr [ %v86, %entry ], [ %v88, %while.body.0 ]
  %v90 = phi ptr [ %v89, %entry ], [ %v91, %while.body.0 ]
  %v93 = phi ptr [ %v92, %entry ], [ %v94, %while.body.0 ]
  store i32 %merge0, ptr %v82
  %v19 = sub i32 %v3, %merge0
  store i32 %v19, ptr %v87
  %v23 = add i32 %merge0, 1
  store i32 %v23, ptr %v90
  %v28 = add i32 %v3, %merge0
  store i32 %v28, ptr %v93
  %v83 = getelementptr i32, ptr %v82, i64 1
  %v85 = icmp ne ptr %v83, %v84
  %v88 = getelementptr i32, ptr %v87, i64 1
  %v91 = getelementptr i32, ptr %v90, i64 1
  %v94 = getelementptr i32, ptr %v93, i64 1
  br i1 %v85, label %while.body.0, label %while.end.1
while.end.1:
  %v35 = icmp slt i32 0, %v1
  %v38 = icmp slt i32 1, %v3
  %v98 = sub i32 %v3, 1
  br i1 %v35, label %while.body.2, label %while.end.3
while.body.2:
  %merge22 = phi i32 [ 0, %while.end.1 ], [ %v64, %while.end.5 ]
  %merge23 = phi i32 [ 0, %while.end.1 ], [ %merge25, %while.end.5 ]
  %v41 = ashr i32 %merge22, 31
  %v42 = and i32 %v41, 3
  %v49 = and i32 %v41, 7
  %v43 = add i32 %merge22, %v42
  %v50 = add i32 %merge22, %v49
  %v44 = and i32 %v43, -4
  %v51 = and i32 %v50, -8
  %v45 = sub i32 %merge22, %v44
  %v52 = sub i32 %merge22, %v51
  %v46 = getelementptr [4 x [8 x [4096 x i32]]], ptr @spl.global.cube, i32 0, i32 %v45
  %v53 = getelementptr [8 x [4096 x i32]], ptr %v46, i32 0, i32 %v52
  %v95 = getelementptr [4096 x i32], ptr %v53, i32 0, i32 1
  %v99 = getelementptr i32, ptr %v95, i32 %v98
  br i1 %v38, label %while.body.4, label %while.end.5
while.body.4:
  %merge5 = phi i32 [ %merge23, %while.body.2 ], [ %v57, %while.body.4 ]
  %v96 = phi ptr [ %v95, %while.body.2 ], [ %v97, %while.body.4 ]
  %v56 = load i32, ptr %v96
  %v57 = add i32 %merge5, %v56
  %v97 = getelementptr i32, ptr %v96, i64 1
  %v100 = icmp ne ptr %v97, %v99
  br i1 %v100, label %while.body.4, label %while.end.5
while.end.5:
  %merge25 = phi i32 [ %merge23, %while.body.2 ], [ %v57, %while.body.4 ]
  %v64 = add i32 %merge22, 1
  %v67 = icmp slt i32 %v64, %v1
  br i1 %v67, label %while.body.2, label %while.end.3
while.end.3:
  %merge11 = phi i32 [ 0, %while.end.1 ], [ %merge25, %while.end.5 ]
  %v70 = add i32 %merge11, 1
  %v72 = add i32 %v70, 2
  %v74 = add i32 %v72, 3
  %v75 = call i32 @write(i32 %v74)
  %v78 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %v98
  %v79 = load i32, ptr %v78
  %v80 = call i32 @write(i32 %v79)
  ret i32 0

}
