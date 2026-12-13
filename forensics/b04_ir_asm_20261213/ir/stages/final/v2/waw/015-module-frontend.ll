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
  %v103 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 0
  %v106 = getelementptr i32, ptr %v103, i32 4096
  %v108 = getelementptr [4096 x i32], ptr @spl.global.b, i32 0, i32 0
  %v111 = getelementptr [4096 x i32], ptr @spl.global.c, i32 0, i32 0
  %v114 = getelementptr [4096 x i32], ptr @spl.global.d, i32 0, i32 0
  br label %while.body.0
while.body.0:
  %merge0 = phi i32 [ 0, %entry ], [ %v23, %while.body.0 ]
  %v104 = phi ptr [ %v103, %entry ], [ %v105, %while.body.0 ]
  %v109 = phi ptr [ %v108, %entry ], [ %v110, %while.body.0 ]
  %v112 = phi ptr [ %v111, %entry ], [ %v113, %while.body.0 ]
  %v115 = phi ptr [ %v114, %entry ], [ %v116, %while.body.0 ]
  store i32 %merge0, ptr %v104
  %v19 = sub i32 %v3, %merge0
  store i32 %v19, ptr %v109
  %v23 = add i32 %merge0, 1
  store i32 %v23, ptr %v112
  %v28 = add i32 %v3, %merge0
  store i32 %v28, ptr %v115
  %v105 = getelementptr i32, ptr %v104, i64 1
  %v107 = icmp ne ptr %v105, %v106
  %v110 = getelementptr i32, ptr %v109, i64 1
  %v113 = getelementptr i32, ptr %v112, i64 1
  %v116 = getelementptr i32, ptr %v115, i64 1
  br i1 %v107, label %while.body.0, label %while.end.1
while.end.1:
  %v35 = icmp slt i32 0, %v1
  %v38 = icmp slt i32 1, %v3
  br i1 %v35, label %while.body.2, label %while.end.3
while.body.2:
  %merge22 = phi i32 [ 0, %while.end.1 ], [ %v63, %while.end.5 ]
  %merge23 = phi i32 [ 0, %while.end.1 ], [ %merge25, %while.end.5 ]
  br i1 %v38, label %while.body.4, label %while.end.5
while.body.4:
  %v82 = phi i32 [ 1, %while.body.2 ], [ %v89, %block.inner.80 ]
  %v83 = phi i32 [ %merge23, %while.body.2 ], [ %v84, %block.inner.80 ]
  %v87 = add i32 %v82, 4
  %v88 = icmp slt i32 %v87, %v3
  %v89 = select i1 %v88, i32 %v87, i32 %v3
  %v90 = icmp slt i32 %v82, %v3
  br i1 %v90, label %block.inner.80, label %while.end.5
while.end.5:
  %merge25 = phi i32 [ %merge23, %while.body.2 ], [ %v83, %while.body.4 ]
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
block.inner.80:
  %v85 = phi i32 [ %v82, %while.body.4 ], [ %v102, %block.body.81 ]
  %v84 = phi i32 [ %v83, %while.body.4 ], [ %v101, %block.body.81 ]
  %v92 = icmp slt i32 %v85, %v89
  br i1 %v92, label %block.body.81, label %while.body.4
block.body.81:
  %v93 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %v85
  store i32 %v85, ptr %v93
  %v94 = getelementptr [4096 x i32], ptr @spl.global.b, i32 0, i32 %v85
  store i32 %v85, ptr %v94
  %v98 = add i32 %v85, %merge22
  store i32 %v98, ptr %v93
  %v101 = add i32 %v84, %v85
  %v102 = add i32 %v85, 1
  br label %block.inner.80
}
