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
  %v73 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 0
  %v76 = getelementptr i32, ptr %v73, i32 4096
  %v78 = getelementptr [4096 x i32], ptr @spl.global.b, i32 0, i32 0
  %v81 = getelementptr [4096 x i32], ptr @spl.global.c, i32 0, i32 0
  %v84 = getelementptr [4096 x i32], ptr @spl.global.d, i32 0, i32 0
  br label %while.body.0
while.body.0:
  %merge0 = phi i32 [ 0, %entry ], [ %v23, %while.body.0 ]
  %v74 = phi ptr [ %v73, %entry ], [ %v75, %while.body.0 ]
  %v79 = phi ptr [ %v78, %entry ], [ %v80, %while.body.0 ]
  %v82 = phi ptr [ %v81, %entry ], [ %v83, %while.body.0 ]
  %v85 = phi ptr [ %v84, %entry ], [ %v86, %while.body.0 ]
  store i32 %merge0, ptr %v74
  %v19 = sub i32 %v3, %merge0
  store i32 %v19, ptr %v79
  %v23 = add i32 %merge0, 1
  store i32 %v23, ptr %v82
  %v28 = add i32 %v3, %merge0
  store i32 %v28, ptr %v85
  %v75 = getelementptr i32, ptr %v74, i64 1
  %v77 = icmp ne ptr %v75, %v76
  %v80 = getelementptr i32, ptr %v79, i64 1
  %v83 = getelementptr i32, ptr %v82, i64 1
  %v86 = getelementptr i32, ptr %v85, i64 1
  br i1 %v77, label %while.body.0, label %while.end.1
while.end.1:
  %v35 = icmp slt i32 0, %v1
  %v38 = icmp slt i32 1, %v3
  br i1 %v35, label %while.body.2, label %while.end.3
while.body.2:
  %merge21 = phi i32 [ 0, %while.end.1 ], [ %v56, %while.end.5 ]
  %merge23 = phi i32 [ 0, %while.end.1 ], [ %merge25, %while.end.5 ]
  br i1 %v38, label %while.body.4, label %while.end.5
while.body.4:
  %merge6 = phi i32 [ 1, %while.body.2 ], [ %v51, %while.body.4 ]
  %merge5 = phi i32 [ %merge23, %while.body.2 ], [ %v49, %while.body.4 ]
  %v88 = phi ptr [ %v73, %while.body.2 ], [ %v89, %while.body.4 ]
  %v41 = add i32 %merge6, 2
  %v42 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %v41
  %v43 = load i32, ptr %v42
  %v44 = add i32 %merge5, %v43
  %v48 = load i32, ptr %v88
  %v49 = add i32 %v44, %v48
  %v51 = add i32 %merge6, 1
  %v54 = icmp slt i32 %v51, %v3
  %v89 = getelementptr i32, ptr %v88, i64 1
  br i1 %v54, label %while.body.4, label %while.end.5
while.end.5:
  %merge25 = phi i32 [ %merge23, %while.body.2 ], [ %v49, %while.body.4 ]
  %v56 = add i32 %merge21, 1
  %v59 = icmp slt i32 %v56, %v1
  br i1 %v59, label %while.body.2, label %while.end.3
while.end.3:
  %merge10 = phi i32 [ 0, %while.end.1 ], [ %merge25, %while.end.5 ]
  %v62 = add i32 %merge10, 1
  %v64 = add i32 %v62, 2
  %v66 = add i32 %v64, 3
  %v67 = call i32 @write(i32 %v66)
  %v69 = sub i32 %v3, 1
  %v70 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %v69
  %v71 = load i32, ptr %v70
  %v72 = call i32 @write(i32 %v71)
  ret i32 0

}
