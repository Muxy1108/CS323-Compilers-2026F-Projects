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
  %v80 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 0
  %v83 = getelementptr [4096 x i32], ptr @spl.global.b, i32 0, i32 0
  %v86 = getelementptr [4096 x i32], ptr @spl.global.c, i32 0, i32 0
  %v89 = getelementptr [4096 x i32], ptr @spl.global.d, i32 0, i32 0
  %v92 = getelementptr i32, ptr %v80, i32 4096
  br label %while.body.0
while.body.0:
  %merge0 = phi i32 [ 0, %entry ], [ %v23, %while.body.0 ]
  %v81 = phi ptr [ %v80, %entry ], [ %v82, %while.body.0 ]
  %v84 = phi ptr [ %v83, %entry ], [ %v85, %while.body.0 ]
  %v87 = phi ptr [ %v86, %entry ], [ %v88, %while.body.0 ]
  %v90 = phi ptr [ %v89, %entry ], [ %v91, %while.body.0 ]
  store i32 %merge0, ptr %v81
  %v19 = sub i32 %v3, %merge0
  store i32 %v19, ptr %v84
  %v23 = add i32 %merge0, 1
  store i32 %v23, ptr %v87
  %v28 = add i32 %v3, %merge0
  store i32 %v28, ptr %v90
  %v82 = getelementptr i32, ptr %v81, i32 1
  %v85 = getelementptr i32, ptr %v84, i32 1
  %v88 = getelementptr i32, ptr %v87, i32 1
  %v91 = getelementptr i32, ptr %v90, i32 1
  %v93 = icmp ne ptr %v82, %v92
  br i1 %v93, label %while.body.0, label %while.end.1
while.end.1:
  %v35 = icmp slt i32 0, %v1
  %v38 = icmp slt i32 1, %v3
  br i1 %v35, label %while.body.2, label %while.end.3
while.body.2:
  %merge22 = phi i32 [ 0, %while.end.1 ], [ %v63, %while.end.5 ]
  %merge23 = phi i32 [ 0, %while.end.1 ], [ %merge25, %while.end.5 ]
  %v94 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 1
  %v97 = getelementptr [4096 x i32], ptr @spl.global.b, i32 0, i32 1
  %v111 = sub i32 %v3, 1
  %v109 = getelementptr i32, ptr %v94, i32 %v111
  br i1 %v38, label %while.body.4, label %while.end.5
while.body.4:
  %merge5 = phi i32 [ 1, %while.body.2 ], [ %v58, %while.body.4 ]
  %merge7 = phi i32 [ %merge23, %while.body.2 ], [ %v56, %while.body.4 ]
  %v95 = phi ptr [ %v94, %while.body.2 ], [ %v96, %while.body.4 ]
  %v98 = phi ptr [ %v97, %while.body.2 ], [ %v99, %while.body.4 ]
  %v101 = phi ptr [ %v94, %while.body.2 ], [ %v102, %while.body.4 ]
  %v104 = phi ptr [ %v94, %while.body.2 ], [ %v105, %while.body.4 ]
  %v107 = phi ptr [ %v97, %while.body.2 ], [ %v108, %while.body.4 ]
  store i32 %merge5, ptr %v95
  %v46 = load i32, ptr %v101
  store i32 %v46, ptr %v98
  %v51 = add i32 %merge5, %merge22
  store i32 %v51, ptr %v104
  %v55 = load i32, ptr %v107
  %v56 = add i32 %merge7, %v55
  %v58 = add i32 %merge5, 1
  %v96 = getelementptr i32, ptr %v95, i32 1
  %v99 = getelementptr i32, ptr %v98, i32 1
  %v102 = getelementptr i32, ptr %v101, i32 1
  %v105 = getelementptr i32, ptr %v104, i32 1
  %v108 = getelementptr i32, ptr %v107, i32 1
  %v110 = icmp ne ptr %v96, %v109
  br i1 %v110, label %while.body.4, label %while.end.5
while.end.5:
  %merge25 = phi i32 [ %merge23, %while.body.2 ], [ %v56, %while.body.4 ]
  %v63 = add i32 %merge22, 1
  %v66 = icmp slt i32 %v63, %v1
  br i1 %v66, label %while.body.2, label %while.end.3
while.end.3:
  %merge11 = phi i32 [ 0, %while.end.1 ], [ %merge25, %while.end.5 ]
  %v69 = add i32 %merge11, 1
  %v71 = add i32 %v69, 2
  %v73 = add i32 %v71, 3
  %v74 = call i32 @write(i32 %v73)
  %v76 = sub i32 %v3, 1
  %v77 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %v76
  %v78 = load i32, ptr %v77
  %v79 = call i32 @write(i32 %v78)
  ret i32 0
}
