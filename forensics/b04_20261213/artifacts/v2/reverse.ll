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
  %v90 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 0
  %v93 = getelementptr i32, ptr %v90, i32 4096
  %v95 = getelementptr [4096 x i32], ptr @spl.global.b, i32 0, i32 0
  %v98 = getelementptr [4096 x i32], ptr @spl.global.c, i32 0, i32 0
  %v101 = getelementptr [4096 x i32], ptr @spl.global.d, i32 0, i32 0
  br label %while.body.0
while.body.0:
  %merge0 = phi i32 [ 0, %entry ], [ %v23, %while.body.0 ]
  %v91 = phi ptr [ %v90, %entry ], [ %v92, %while.body.0 ]
  %v96 = phi ptr [ %v95, %entry ], [ %v97, %while.body.0 ]
  %v99 = phi ptr [ %v98, %entry ], [ %v100, %while.body.0 ]
  %v102 = phi ptr [ %v101, %entry ], [ %v103, %while.body.0 ]
  store i32 %merge0, ptr %v91
  %v19 = sub i32 %v3, %merge0
  store i32 %v19, ptr %v96
  %v23 = add i32 %merge0, 1
  store i32 %v23, ptr %v99
  %v28 = add i32 %v3, %merge0
  store i32 %v28, ptr %v102
  %v92 = getelementptr i32, ptr %v91, i64 1
  %v94 = icmp ne ptr %v92, %v93
  %v97 = getelementptr i32, ptr %v96, i64 1
  %v100 = getelementptr i32, ptr %v99, i64 1
  %v103 = getelementptr i32, ptr %v102, i64 1
  br i1 %v94, label %while.body.0, label %while.end.1
while.end.1:
  %v35 = icmp slt i32 0, %v1
  %v38 = icmp slt i32 1, %v3
  br i1 %v35, label %while.body.2, label %while.end.3
while.body.2:
  %merge21 = phi i32 [ 0, %while.end.1 ], [ %v52, %while.end.5 ]
  %merge23 = phi i32 [ 0, %while.end.1 ], [ %merge25, %while.end.5 ]
  br i1 %v38, label %while.body.4, label %while.end.5
while.body.4:
  %merge7 = phi i32 [ 1, %while.body.2 ], [ %v81, %partial.69 ]
  %merge5 = phi i32 [ %merge23, %while.body.2 ], [ %v80, %partial.69 ]
  %v82 = add i32 %merge7, 1
  %v83 = icmp slt i32 %v82, %v3
  br i1 %v83, label %partial.69, label %partial.70
while.end.5:
  %merge25 = phi i32 [ %merge23, %while.body.2 ], [ %merge5, %partial.70 ], [ %v88, %partial.71 ]
  %v52 = add i32 %merge21, 1
  %v55 = icmp slt i32 %v52, %v1
  br i1 %v55, label %while.body.2, label %while.end.3
while.end.3:
  %merge10 = phi i32 [ 0, %while.end.1 ], [ %merge25, %while.end.5 ]
  %v58 = add i32 %merge10, 1
  %v60 = add i32 %v58, 2
  %v62 = add i32 %v60, 3
  %v63 = call i32 @write(i32 %v62)
  %v65 = sub i32 %v3, 1
  %v66 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %v65
  %v67 = load i32, ptr %v66
  %v68 = call i32 @write(i32 %v67)
  ret i32 0
partial.69:
  %v72 = sub i32 %v3, %merge7
  %v73 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %v72
  %v74 = load i32, ptr %v73
  %v75 = add i32 %merge5, %v74
  %v77 = sub i32 %v3, %v82
  %v78 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %v77
  %v79 = load i32, ptr %v78
  %v80 = add i32 %v75, %v79
  %v81 = add i32 %v82, 1
  br label %while.body.4
partial.70:
  %v84 = icmp slt i32 %merge7, %v3
  br i1 %v84, label %partial.71, label %while.end.5
partial.71:
  %v85 = sub i32 %v3, %merge7
  %v86 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %v85
  %v87 = load i32, ptr %v86
  %v88 = add i32 %merge5, %v87
  br label %while.end.5

}
