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
  %v84 = getelementptr [4096 x i32], ptr @spl.global.b, i32 0, i32 0
  %v87 = getelementptr [4096 x i32], ptr @spl.global.c, i32 0, i32 0
  %v90 = getelementptr [4096 x i32], ptr @spl.global.d, i32 0, i32 0
  %v93 = getelementptr i32, ptr %v81, i32 4096
  br label %while.body.0
while.body.0:
  %merge0 = phi i32 [ 0, %entry ], [ %v23, %while.body.0 ]
  %v82 = phi ptr [ %v81, %entry ], [ %v83, %while.body.0 ]
  %v85 = phi ptr [ %v84, %entry ], [ %v86, %while.body.0 ]
  %v88 = phi ptr [ %v87, %entry ], [ %v89, %while.body.0 ]
  %v91 = phi ptr [ %v90, %entry ], [ %v92, %while.body.0 ]
  store i32 %merge0, ptr %v82
  %v19 = sub i32 %v3, %merge0
  store i32 %v19, ptr %v85
  %v23 = add i32 %merge0, 1
  store i32 %v23, ptr %v88
  %v28 = add i32 %v3, %merge0
  store i32 %v28, ptr %v91
  %v83 = getelementptr i32, ptr %v82, i32 1
  %v86 = getelementptr i32, ptr %v85, i32 1
  %v89 = getelementptr i32, ptr %v88, i32 1
  %v92 = getelementptr i32, ptr %v91, i32 1
  %v94 = icmp ne ptr %v83, %v93
  br i1 %v94, label %while.body.0, label %while.end.1
while.end.1:
  %v35 = icmp slt i32 0, %v1
  %v38 = icmp slt i32 0, %v3
  %v98 = getelementptr i32, ptr %v81, i32 %v3
  br i1 %v35, label %while.body.2, label %while.end.3
while.body.2:
  %merge27 = phi i32 [ 0, %while.end.1 ], [ %v64, %while.end.7 ]
  %merge33 = phi i32 [ 0, %while.end.1 ], [ %merge32, %while.end.7 ]
  br i1 %v38, label %while.body.4, label %while.end.5
while.body.4:
  %merge5 = phi i32 [ 0, %while.body.2 ], [ %v45, %while.body.4 ]
  %v96 = phi ptr [ %v81, %while.body.2 ], [ %v97, %while.body.4 ]
  %v43 = add i32 %merge5, %merge27
  store i32 %v43, ptr %v96
  %v45 = add i32 %merge5, 1
  %v97 = getelementptr i32, ptr %v96, i32 1
  %v99 = icmp ne ptr %v97, %v98
  br i1 %v99, label %while.body.4, label %while.end.5
while.end.5:
  br i1 %v38, label %while.body.6, label %while.end.7
while.body.6:
  %merge9 = phi i32 [ %merge33, %while.end.5 ], [ %v57, %while.body.6 ]
  %v101 = phi ptr [ %v81, %while.end.5 ], [ %v102, %while.body.6 ]
  %v55 = load i32, ptr %v101
  %v56 = mul i32 %v55, 3
  %v57 = add i32 %merge9, %v56
  %v102 = getelementptr i32, ptr %v101, i32 1
  %v104 = icmp ne ptr %v102, %v98
  br i1 %v104, label %while.body.6, label %while.end.7
while.end.7:
  %merge32 = phi i32 [ %merge33, %while.end.5 ], [ %v57, %while.body.6 ]
  %v64 = add i32 %merge27, 1
  %v67 = icmp slt i32 %v64, %v1
  br i1 %v67, label %while.body.2, label %while.end.3
while.end.3:
  %merge14 = phi i32 [ 0, %while.end.1 ], [ %merge32, %while.end.7 ]
  %v70 = add i32 %merge14, 1
  %v72 = add i32 %v70, 2
  %v74 = add i32 %v72, 3
  %v75 = call i32 @write(i32 %v74)
  %v77 = sub i32 %v3, 1
  %v78 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %v77
  %v79 = load i32, ptr %v78
  %v80 = call i32 @write(i32 %v79)
  ret i32 0

}
