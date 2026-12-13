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
  %v86 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 0
  %v89 = getelementptr i32, ptr %v86, i32 4096
  %v91 = getelementptr [4096 x i32], ptr @spl.global.b, i32 0, i32 0
  %v94 = getelementptr [4096 x i32], ptr @spl.global.c, i32 0, i32 0
  %v97 = getelementptr [4096 x i32], ptr @spl.global.d, i32 0, i32 0
  br label %while.body.0
while.body.0:
  %merge0 = phi i32 [ 0, %entry ], [ %v23, %while.body.0 ]
  %v87 = phi ptr [ %v86, %entry ], [ %v88, %while.body.0 ]
  %v92 = phi ptr [ %v91, %entry ], [ %v93, %while.body.0 ]
  %v95 = phi ptr [ %v94, %entry ], [ %v96, %while.body.0 ]
  %v98 = phi ptr [ %v97, %entry ], [ %v99, %while.body.0 ]
  store i32 %merge0, ptr %v87
  %v19 = sub i32 %v3, %merge0
  store i32 %v19, ptr %v92
  %v23 = add i32 %merge0, 1
  store i32 %v23, ptr %v95
  %v28 = add i32 %v3, %merge0
  store i32 %v28, ptr %v98
  %v88 = getelementptr i32, ptr %v87, i64 1
  %v90 = icmp ne ptr %v88, %v89
  %v93 = getelementptr i32, ptr %v92, i64 1
  %v96 = getelementptr i32, ptr %v95, i64 1
  %v99 = getelementptr i32, ptr %v98, i64 1
  br i1 %v90, label %while.body.0, label %while.end.1
while.end.1:
  %v35 = icmp slt i32 0, %v1
  %v38 = icmp slt i32 1, %v3
  %v106 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 3
  br i1 %v35, label %while.body.2, label %while.end.3
while.body.2:
  %merge21 = phi i32 [ 0, %while.end.1 ], [ %v56, %while.end.5 ]
  %merge23 = phi i32 [ 0, %while.end.1 ], [ %merge25, %while.end.5 ]
  br i1 %v38, label %offset.dispatch.73, label %while.end.5
while.body.4:
  %merge6 = phi i32 [ 1, %offset.dispatch.73 ], [ %v51, %while.body.4 ]
  %merge5 = phi i32 [ %merge23, %offset.dispatch.73 ], [ %v49, %while.body.4 ]
  %v101 = phi ptr [ %v86, %offset.dispatch.73 ], [ %v102, %while.body.4 ]
  %v41 = add i32 %merge6, 2
  %v42 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %v41
  %v43 = load i32, ptr %v42
  %v44 = add i32 %merge5, %v43
  %v48 = load i32, ptr %v101
  %v49 = add i32 %v44, %v48
  %v51 = add i32 %merge6, 1
  %v102 = getelementptr i32, ptr %v101, i64 1
  %v105 = icmp ne ptr %v102, %v104
  br i1 %v105, label %while.body.4, label %while.end.5
while.end.5:
  %merge25 = phi i32 [ %merge23, %while.body.2 ], [ %v49, %while.body.4 ], [ %v83, %offset.fast.73 ]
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
offset.dispatch.73:
  %v73 = icmp sle i32 %v3, 2147483646
  %v103 = sub i32 %v3, 1
  %v104 = getelementptr i32, ptr %v86, i32 %v103
  br i1 %v73, label %offset.entry.73, label %while.body.4
offset.entry.73:
  %v110 = getelementptr i32, ptr %v106, i32 %v103
  br label %offset.fast.73
offset.fast.73:
  %v75 = phi i32 [ %merge23, %offset.entry.73 ], [ %v83, %offset.fast.73 ]
  %v107 = phi ptr [ %v106, %offset.entry.73 ], [ %v108, %offset.fast.73 ]
  %v78 = load i32, ptr %v107
  %v79 = add i32 %v75, %v78
  %v81 = getelementptr i32, ptr %v107, i64 -3
  %v82 = load i32, ptr %v81
  %v83 = add i32 %v79, %v82
  %v108 = getelementptr i32, ptr %v107, i64 1
  %v111 = icmp ne ptr %v108, %v110
  br i1 %v111, label %offset.fast.73, label %while.end.5

}
