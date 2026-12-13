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
  %v106 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 0
  %v109 = getelementptr i32, ptr %v106, i32 4096
  %v111 = getelementptr [4096 x i32], ptr @spl.global.b, i32 0, i32 0
  %v114 = getelementptr [4096 x i32], ptr @spl.global.c, i32 0, i32 0
  %v117 = getelementptr [4096 x i32], ptr @spl.global.d, i32 0, i32 0
  br label %while.body.0
while.body.0:
  %merge0 = phi i32 [ 0, %entry ], [ %v23, %while.body.0 ]
  %v107 = phi ptr [ %v106, %entry ], [ %v108, %while.body.0 ]
  %v112 = phi ptr [ %v111, %entry ], [ %v113, %while.body.0 ]
  %v115 = phi ptr [ %v114, %entry ], [ %v116, %while.body.0 ]
  %v118 = phi ptr [ %v117, %entry ], [ %v119, %while.body.0 ]
  store i32 %merge0, ptr %v107
  %v19 = sub i32 %v3, %merge0
  store i32 %v19, ptr %v112
  %v23 = add i32 %merge0, 1
  store i32 %v23, ptr %v115
  %v28 = add i32 %v3, %merge0
  store i32 %v28, ptr %v118
  %v108 = getelementptr i32, ptr %v107, i64 1
  %v110 = icmp ne ptr %v108, %v109
  %v113 = getelementptr i32, ptr %v112, i64 1
  %v116 = getelementptr i32, ptr %v115, i64 1
  %v119 = getelementptr i32, ptr %v118, i64 1
  br i1 %v110, label %while.body.0, label %while.end.1
while.end.1:
  %v35 = icmp slt i32 0, %v1
  %v38 = icmp slt i32 1, %v3
  br i1 %v35, label %while.body.2, label %while.end.3
while.body.2:
  %merge21 = phi i32 [ 0, %while.end.1 ], [ %v56, %while.end.5 ]
  %merge23 = phi i32 [ 0, %while.end.1 ], [ %merge25, %while.end.5 ]
  br i1 %v38, label %while.body.4, label %while.end.5
while.body.4:
  %merge6 = phi i32 [ 1, %while.body.2 ], [ %v93, %partial.73 ]
  %merge5 = phi i32 [ %merge23, %while.body.2 ], [ %v92, %partial.73 ]
  %v94 = add i32 %merge6, 1
  %v95 = icmp slt i32 %v94, %v3
  br i1 %v95, label %partial.73, label %partial.74
while.end.5:
  %merge25 = phi i32 [ %merge23, %while.body.2 ], [ %merge5, %partial.74 ], [ %v104, %partial.75 ]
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
partial.73:
  %v76 = add i32 %merge6, 2
  %v77 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %v76
  %v78 = load i32, ptr %v77
  %v79 = add i32 %merge5, %v78
  %v80 = sub i32 %merge6, 1
  %v81 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %v80
  %v82 = load i32, ptr %v81
  %v83 = add i32 %v79, %v82
  %v85 = add i32 %v94, 2
  %v86 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %v85
  %v87 = load i32, ptr %v86
  %v88 = add i32 %v83, %v87
  %v89 = sub i32 %v94, 1
  %v90 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %v89
  %v91 = load i32, ptr %v90
  %v92 = add i32 %v88, %v91
  %v93 = add i32 %v94, 1
  br label %while.body.4
partial.74:
  %v96 = icmp slt i32 %merge6, %v3
  br i1 %v96, label %partial.75, label %while.end.5
partial.75:
  %v97 = add i32 %merge6, 2
  %v98 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %v97
  %v99 = load i32, ptr %v98
  %v100 = add i32 %merge5, %v99
  %v101 = sub i32 %merge6, 1
  %v102 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %v101
  %v103 = load i32, ptr %v102
  %v104 = add i32 %v100, %v103
  br label %while.end.5

}
