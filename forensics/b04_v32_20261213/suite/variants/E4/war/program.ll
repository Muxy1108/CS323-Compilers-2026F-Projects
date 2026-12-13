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
  %v75 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 0
  %v78 = getelementptr i32, ptr %v75, i32 4096
  %v80 = getelementptr [4096 x i32], ptr @spl.global.b, i32 0, i32 0
  %v83 = getelementptr [4096 x i32], ptr @spl.global.c, i32 0, i32 0
  %v86 = getelementptr [4096 x i32], ptr @spl.global.d, i32 0, i32 0
  br label %while.body.0
while.body.0:
  %merge0 = phi i32 [ 0, %entry ], [ %v23, %while.body.0 ]
  %v76 = phi ptr [ %v75, %entry ], [ %v77, %while.body.0 ]
  %v81 = phi ptr [ %v80, %entry ], [ %v82, %while.body.0 ]
  %v84 = phi ptr [ %v83, %entry ], [ %v85, %while.body.0 ]
  %v87 = phi ptr [ %v86, %entry ], [ %v88, %while.body.0 ]
  store i32 %merge0, ptr %v76
  %v19 = sub i32 %v3, %merge0
  store i32 %v19, ptr %v81
  %v23 = add i32 %merge0, 1
  store i32 %v23, ptr %v84
  %v28 = add i32 %v3, %merge0
  store i32 %v28, ptr %v87
  %v77 = getelementptr i32, ptr %v76, i64 1
  %v79 = icmp ne ptr %v77, %v78
  %v82 = getelementptr i32, ptr %v81, i64 1
  %v85 = getelementptr i32, ptr %v84, i64 1
  %v88 = getelementptr i32, ptr %v87, i64 1
  br i1 %v79, label %while.body.0, label %while.end.1
while.end.1:
  %v35 = icmp slt i32 0, %v1
  %v38 = icmp slt i32 1, %v3
  %v89 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 1
  %v92 = sub i32 %v3, 1
  %v95 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 2
  %v93 = getelementptr i32, ptr %v89, i32 %v92
  br i1 %v35, label %while.body.2, label %while.end.3
while.body.2:
  %merge21 = phi i32 [ 0, %while.end.1 ], [ %v58, %while.end.5 ]
  %merge23 = phi i32 [ 0, %while.end.1 ], [ %merge25, %while.end.5 ]
  br i1 %v38, label %while.body.4, label %while.end.5
while.body.4:
  %merge5 = phi i32 [ 1, %while.body.2 ], [ %v42, %while.body.4 ]
  %merge6 = phi i32 [ %merge23, %while.body.2 ], [ %v51, %while.body.4 ]
  %v90 = phi ptr [ %v89, %while.body.2 ], [ %v91, %while.body.4 ]
  %v96 = phi ptr [ %v95, %while.body.2 ], [ %v97, %while.body.4 ]
  %v42 = add i32 %merge5, 1
  %v44 = load i32, ptr %v96
  %v46 = add i32 %v44, %merge5
  store i32 %v46, ptr %v90
  %v51 = add i32 %merge6, %v46
  %v91 = getelementptr i32, ptr %v90, i64 1
  %v94 = icmp ne ptr %v91, %v93
  %v97 = getelementptr i32, ptr %v96, i64 1
  br i1 %v94, label %while.body.4, label %while.end.5
while.end.5:
  %merge25 = phi i32 [ %merge23, %while.body.2 ], [ %v51, %while.body.4 ]
  %v58 = add i32 %merge21, 1
  %v61 = icmp slt i32 %v58, %v1
  br i1 %v61, label %while.body.2, label %while.end.3
while.end.3:
  %merge10 = phi i32 [ 0, %while.end.1 ], [ %merge25, %while.end.5 ]
  %v64 = add i32 %merge10, 1
  %v66 = add i32 %v64, 2
  %v68 = add i32 %v66, 3
  %v69 = call i32 @write(i32 %v68)
  %v72 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %v92
  %v73 = load i32, ptr %v72
  %v74 = call i32 @write(i32 %v73)
  ret i32 0

}
