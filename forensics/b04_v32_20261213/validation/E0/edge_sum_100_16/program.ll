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
  %v85 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 0
  %v88 = getelementptr i32, ptr %v85, i32 4096
  %v90 = getelementptr [4096 x i32], ptr @spl.global.b, i32 0, i32 0
  %v93 = getelementptr [4096 x i32], ptr @spl.global.c, i32 0, i32 0
  %v96 = getelementptr [4096 x i32], ptr @spl.global.d, i32 0, i32 0
  br label %while.body.0
while.body.0:
  %merge0 = phi i32 [ 0, %entry ], [ %v23, %while.body.0 ]
  %v86 = phi ptr [ %v85, %entry ], [ %v87, %while.body.0 ]
  %v91 = phi ptr [ %v90, %entry ], [ %v92, %while.body.0 ]
  %v94 = phi ptr [ %v93, %entry ], [ %v95, %while.body.0 ]
  %v97 = phi ptr [ %v96, %entry ], [ %v98, %while.body.0 ]
  store i32 %merge0, ptr %v86
  %v19 = sub i32 %v3, %merge0
  store i32 %v19, ptr %v91
  %v23 = add i32 %merge0, 1
  store i32 %v23, ptr %v94
  %v28 = add i32 %v3, %merge0
  store i32 %v28, ptr %v97
  %v87 = getelementptr i32, ptr %v86, i64 1
  %v89 = icmp ne ptr %v87, %v88
  %v92 = getelementptr i32, ptr %v91, i64 1
  %v95 = getelementptr i32, ptr %v94, i64 1
  %v98 = getelementptr i32, ptr %v97, i64 1
  br i1 %v89, label %while.body.0, label %while.end.1
while.end.1:
  %v35 = icmp slt i32 0, %v1
  %v38 = icmp slt i32 1, %v3
  br i1 %v35, label %while.body.2, label %while.end.3
while.body.2:
  %merge21 = phi i32 [ 0, %while.end.1 ], [ %v50, %while.end.5 ]
  %merge23 = phi i32 [ 0, %while.end.1 ], [ %merge25, %while.end.5 ]
  br i1 %v38, label %while.body.4, label %while.end.5
while.body.4:
  %merge6 = phi i32 [ 1, %while.body.2 ], [ %v77, %partial.67 ]
  %merge5 = phi i32 [ %merge23, %while.body.2 ], [ %v76, %partial.67 ]
  %v78 = add i32 %merge6, 1
  %v79 = icmp slt i32 %v78, %v3
  br i1 %v79, label %partial.67, label %partial.68
while.end.5:
  %merge25 = phi i32 [ %merge23, %while.body.2 ], [ %merge5, %partial.68 ], [ %v83, %partial.69 ]
  %v50 = add i32 %merge21, 1
  %v53 = icmp slt i32 %v50, %v1
  br i1 %v53, label %while.body.2, label %while.end.3
while.end.3:
  %merge10 = phi i32 [ 0, %while.end.1 ], [ %merge25, %while.end.5 ]
  %v56 = add i32 %merge10, 1
  %v58 = add i32 %v56, 2
  %v60 = add i32 %v58, 3
  %v61 = call i32 @write(i32 %v60)
  %v63 = sub i32 %v3, 1
  %v64 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %v63
  %v65 = load i32, ptr %v64
  %v66 = call i32 @write(i32 %v65)
  ret i32 0
partial.67:
  %v70 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %merge6
  %v71 = load i32, ptr %v70
  %v72 = add i32 %merge5, %v71
  %v74 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %v78
  %v75 = load i32, ptr %v74
  %v76 = add i32 %v72, %v75
  %v77 = add i32 %v78, 1
  br label %while.body.4
partial.68:
  %v80 = icmp slt i32 %merge6, %v3
  br i1 %v80, label %partial.69, label %while.end.5
partial.69:
  %v81 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %merge6
  %v82 = load i32, ptr %v81
  %v83 = add i32 %merge5, %v82
  br label %while.end.5

}
