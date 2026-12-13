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
  %v97 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 0
  %v100 = getelementptr i32, ptr %v97, i32 4096
  %v102 = getelementptr [4096 x i32], ptr @spl.global.b, i32 0, i32 0
  %v105 = getelementptr [4096 x i32], ptr @spl.global.c, i32 0, i32 0
  %v108 = getelementptr [4096 x i32], ptr @spl.global.d, i32 0, i32 0
  br label %while.body.0
while.body.0:
  %merge0 = phi i32 [ 0, %entry ], [ %v23, %while.body.0 ]
  %v98 = phi ptr [ %v97, %entry ], [ %v99, %while.body.0 ]
  %v103 = phi ptr [ %v102, %entry ], [ %v104, %while.body.0 ]
  %v106 = phi ptr [ %v105, %entry ], [ %v107, %while.body.0 ]
  %v109 = phi ptr [ %v108, %entry ], [ %v110, %while.body.0 ]
  store i32 %merge0, ptr %v98
  %v19 = sub i32 %v3, %merge0
  store i32 %v19, ptr %v103
  %v23 = add i32 %merge0, 1
  store i32 %v23, ptr %v106
  %v28 = add i32 %v3, %merge0
  store i32 %v28, ptr %v109
  %v99 = getelementptr i32, ptr %v98, i64 1
  %v101 = icmp ne ptr %v99, %v100
  %v104 = getelementptr i32, ptr %v103, i64 1
  %v107 = getelementptr i32, ptr %v106, i64 1
  %v110 = getelementptr i32, ptr %v109, i64 1
  br i1 %v101, label %while.body.0, label %while.end.1
while.end.1:
  %v35 = icmp slt i32 0, %v1
  %v38 = icmp slt i32 1, %v3
  br i1 %v35, label %while.body.2, label %while.end.3
while.body.2:
  %merge21 = phi i32 [ 0, %while.end.1 ], [ %v58, %while.end.5 ]
  %merge23 = phi i32 [ 0, %while.end.1 ], [ %merge25, %while.end.5 ]
  br i1 %v38, label %while.body.4, label %while.end.5
while.body.4:
  %v77 = phi i32 [ 1, %while.body.2 ], [ %v84, %block.inner.75 ]
  %v78 = phi i32 [ %merge23, %while.body.2 ], [ %v79, %block.inner.75 ]
  %v82 = add i32 %v77, 4
  %v83 = icmp slt i32 %v82, %v3
  %v84 = select i1 %v83, i32 %v82, i32 %v3
  %v85 = icmp slt i32 %v77, %v3
  br i1 %v85, label %block.inner.75, label %while.end.5
while.end.5:
  %merge25 = phi i32 [ %merge23, %while.body.2 ], [ %v78, %while.body.4 ]
  %v58 = add i32 %merge21, 1
  %v61 = icmp slt i32 %v58, %v1
  br i1 %v61, label %while.body.2, label %while.end.3
while.end.3:
  %merge10 = phi i32 [ 0, %while.end.1 ], [ %merge25, %while.end.5 ]
  %v64 = add i32 %merge10, 1
  %v66 = add i32 %v64, 2
  %v68 = add i32 %v66, 3
  %v69 = call i32 @write(i32 %v68)
  %v71 = sub i32 %v3, 1
  %v72 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %v71
  %v73 = load i32, ptr %v72
  %v74 = call i32 @write(i32 %v73)
  ret i32 0
block.inner.75:
  %v80 = phi i32 [ %v77, %while.body.4 ], [ %v96, %block.body.76 ]
  %v79 = phi i32 [ %v78, %while.body.4 ], [ %v95, %block.body.76 ]
  %v87 = icmp slt i32 %v80, %v84
  br i1 %v87, label %block.body.76, label %while.body.4
block.body.76:
  %v88 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %v80
  %v89 = sub i32 %v80, 1
  %v90 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %v89
  %v91 = load i32, ptr %v90
  %v92 = add i32 %v91, %v80
  store i32 %v92, ptr %v88
  %v95 = add i32 %v79, %v92
  %v96 = add i32 %v80, 1
  br label %block.inner.75

}
