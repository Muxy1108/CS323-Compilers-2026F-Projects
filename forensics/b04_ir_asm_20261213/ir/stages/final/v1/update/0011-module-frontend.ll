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
  %v75 = getelementptr [4096 x i32], ptr @spl.global.b, i32 0, i32 0
  %v78 = getelementptr [4096 x i32], ptr @spl.global.c, i32 0, i32 0
  %v81 = getelementptr [4096 x i32], ptr @spl.global.d, i32 0, i32 0
  %v84 = getelementptr i32, ptr %v72, i32 4096
  br label %while.body.0
while.body.0:
  %merge0 = phi i32 [ 0, %entry ], [ %v23, %while.body.0 ]
  %v73 = phi ptr [ %v72, %entry ], [ %v74, %while.body.0 ]
  %v76 = phi ptr [ %v75, %entry ], [ %v77, %while.body.0 ]
  %v79 = phi ptr [ %v78, %entry ], [ %v80, %while.body.0 ]
  %v82 = phi ptr [ %v81, %entry ], [ %v83, %while.body.0 ]
  store i32 %merge0, ptr %v73
  %v19 = sub i32 %v3, %merge0
  store i32 %v19, ptr %v76
  %v23 = add i32 %merge0, 1
  store i32 %v23, ptr %v79
  %v28 = add i32 %v3, %merge0
  store i32 %v28, ptr %v82
  %v74 = getelementptr i32, ptr %v73, i32 1
  %v77 = getelementptr i32, ptr %v76, i32 1
  %v80 = getelementptr i32, ptr %v79, i32 1
  %v83 = getelementptr i32, ptr %v82, i32 1
  %v85 = icmp ne ptr %v74, %v84
  br i1 %v85, label %while.body.0, label %while.end.1
while.end.1:
  %v35 = icmp slt i32 0, %v1
  %v38 = icmp slt i32 1, %v3
  br i1 %v35, label %while.body.2, label %while.end.3
while.body.2:
  %merge20 = phi i32 [ 0, %while.end.1 ], [ %v55, %while.end.5 ]
  %v86 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 1
  %v92 = getelementptr [4096 x i32], ptr @spl.global.b, i32 0, i32 1
  %v97 = sub i32 %v3, 1
  %v95 = getelementptr i32, ptr %v86, i32 %v97
  br i1 %v38, label %while.body.4, label %while.end.5
while.body.4:
  %v87 = phi ptr [ %v86, %while.body.2 ], [ %v88, %while.body.4 ]
  %v90 = phi ptr [ %v86, %while.body.2 ], [ %v91, %while.body.4 ]
  %v93 = phi ptr [ %v92, %while.body.2 ], [ %v94, %while.body.4 ]
  %v43 = load i32, ptr %v90
  %v46 = load i32, ptr %v93
  %v47 = mul i32 %v46, 3
  %v48 = add i32 %v43, %v47
  store i32 %v48, ptr %v87
  %v88 = getelementptr i32, ptr %v87, i32 1
  %v91 = getelementptr i32, ptr %v90, i32 1
  %v94 = getelementptr i32, ptr %v93, i32 1
  %v96 = icmp ne ptr %v88, %v95
  br i1 %v96, label %while.body.4, label %while.end.5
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
