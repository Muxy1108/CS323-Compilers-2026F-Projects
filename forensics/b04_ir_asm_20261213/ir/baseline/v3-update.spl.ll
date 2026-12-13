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
  %v72 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 0
  %v75 = getelementptr i32, ptr %v72, i32 4096
  %v77 = getelementptr [4096 x i32], ptr @spl.global.b, i32 0, i32 0
  %v80 = getelementptr [4096 x i32], ptr @spl.global.c, i32 0, i32 0
  %v83 = getelementptr [4096 x i32], ptr @spl.global.d, i32 0, i32 0
  br label %while.body.0
while.body.0:
  %merge0 = phi i32 [ 0, %entry ], [ %v23, %while.body.0 ]
  %v73 = phi ptr [ %v72, %entry ], [ %v74, %while.body.0 ]
  %v78 = phi ptr [ %v77, %entry ], [ %v79, %while.body.0 ]
  %v81 = phi ptr [ %v80, %entry ], [ %v82, %while.body.0 ]
  %v84 = phi ptr [ %v83, %entry ], [ %v85, %while.body.0 ]
  store i32 %merge0, ptr %v73
  %v19 = sub i32 %v3, %merge0
  store i32 %v19, ptr %v78
  %v23 = add i32 %merge0, 1
  store i32 %v23, ptr %v81
  %v28 = add i32 %v3, %merge0
  store i32 %v28, ptr %v84
  %v74 = getelementptr i32, ptr %v73, i64 1
  %v76 = icmp ne ptr %v74, %v75
  %v79 = getelementptr i32, ptr %v78, i64 1
  %v82 = getelementptr i32, ptr %v81, i64 1
  %v85 = getelementptr i32, ptr %v84, i64 1
  br i1 %v76, label %while.body.0, label %while.end.1
while.end.1:
  %v35 = icmp slt i32 0, %v1
  %v38 = icmp slt i32 1, %v3
  %v86 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 1
  %v89 = getelementptr [4096 x i32], ptr @spl.global.b, i32 0, i32 1
  br i1 %v35, label %while.body.2, label %while.end.3
while.body.2:
  %merge20 = phi i32 [ 0, %while.end.1 ], [ %v55, %while.end.5 ]
  br i1 %v38, label %while.body.4, label %while.end.5
while.body.4:
  %merge5 = phi i32 [ 1, %while.body.2 ], [ %v50, %while.body.4 ]
  %v87 = phi ptr [ %v86, %while.body.2 ], [ %v88, %while.body.4 ]
  %v90 = phi ptr [ %v89, %while.body.2 ], [ %v91, %while.body.4 ]
  %v43 = load i32, ptr %v87
  %v46 = load i32, ptr %v90
  %v47 = mul i32 %v46, 3
  %v48 = add i32 %v43, %v47
  store i32 %v48, ptr %v87
  %v50 = add i32 %merge5, 1
  %v53 = icmp slt i32 %v50, %v3
  %v88 = getelementptr i32, ptr %v87, i64 1
  %v91 = getelementptr i32, ptr %v90, i64 1
  br i1 %v53, label %while.body.4, label %while.end.5
while.end.5:
  %v55 = add i32 %merge20, 1
  %v58 = icmp slt i32 %v55, %v1
  br i1 %v58, label %while.body.2, label %while.end.3
while.end.3:
  %v66 = call i32 @write(i32 6)
  %v68 = sub i32 %v3, 1
  %v69 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %v68
  %v70 = load i32, ptr %v69
  %v71 = call i32 @write(i32 %v70)
  ret i32 0

}
