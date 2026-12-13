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
  %v102 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 0
  %v105 = getelementptr i32, ptr %v102, i32 4096
  %v107 = getelementptr [4096 x i32], ptr @spl.global.b, i32 0, i32 0
  %v110 = getelementptr [4096 x i32], ptr @spl.global.c, i32 0, i32 0
  %v113 = getelementptr [4096 x i32], ptr @spl.global.d, i32 0, i32 0
  br label %while.body.0
while.body.0:
  %merge0 = phi i32 [ 0, %entry ], [ %v23, %while.body.0 ]
  %v103 = phi ptr [ %v102, %entry ], [ %v104, %while.body.0 ]
  %v108 = phi ptr [ %v107, %entry ], [ %v109, %while.body.0 ]
  %v111 = phi ptr [ %v110, %entry ], [ %v112, %while.body.0 ]
  %v114 = phi ptr [ %v113, %entry ], [ %v115, %while.body.0 ]
  store i32 %merge0, ptr %v103
  %v19 = sub i32 %v3, %merge0
  store i32 %v19, ptr %v108
  %v23 = add i32 %merge0, 1
  store i32 %v23, ptr %v111
  %v28 = add i32 %v3, %merge0
  store i32 %v28, ptr %v114
  %v104 = getelementptr i32, ptr %v103, i64 1
  %v106 = icmp ne ptr %v104, %v105
  %v109 = getelementptr i32, ptr %v108, i64 1
  %v112 = getelementptr i32, ptr %v111, i64 1
  %v115 = getelementptr i32, ptr %v114, i64 1
  br i1 %v106, label %while.body.0, label %while.end.1
while.end.1:
  %v35 = icmp slt i32 0, %v1
  %v38 = icmp slt i32 1, %v3
  br i1 %v35, label %while.body.2, label %while.end.3
while.body.2:
  %merge20 = phi i32 [ 0, %while.end.1 ], [ %v55, %while.end.5 ]
  br i1 %v38, label %while.body.4, label %while.end.5
while.body.4:
  %merge5 = phi i32 [ 1, %while.body.2 ], [ %v90, %partial.72 ]
  %v91 = add i32 %merge5, 1
  %v92 = icmp slt i32 %v91, %v3
  br i1 %v92, label %partial.72, label %partial.73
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
partial.72:
  %v75 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %merge5
  %v77 = load i32, ptr %v75
  %v78 = getelementptr [4096 x i32], ptr @spl.global.b, i32 0, i32 %merge5
  %v79 = load i32, ptr %v78
  %v80 = mul i32 %v79, 3
  %v81 = add i32 %v77, %v80
  store i32 %v81, ptr %v75
  %v83 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %v91
  %v85 = load i32, ptr %v83
  %v86 = getelementptr [4096 x i32], ptr @spl.global.b, i32 0, i32 %v91
  %v87 = load i32, ptr %v86
  %v88 = mul i32 %v87, 3
  %v89 = add i32 %v85, %v88
  store i32 %v89, ptr %v83
  %v90 = add i32 %v91, 1
  br label %while.body.4
partial.73:
  %v93 = icmp slt i32 %merge5, %v3
  br i1 %v93, label %partial.74, label %while.end.5
partial.74:
  %v94 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %merge5
  %v96 = load i32, ptr %v94
  %v97 = getelementptr [4096 x i32], ptr @spl.global.b, i32 0, i32 %merge5
  %v98 = load i32, ptr %v97
  %v99 = mul i32 %v98, 3
  %v100 = add i32 %v96, %v99
  store i32 %v100, ptr %v94
  br label %while.end.5

}
