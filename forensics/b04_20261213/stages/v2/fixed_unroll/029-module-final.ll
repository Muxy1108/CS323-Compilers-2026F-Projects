declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

@spl.global.matrix = global [2 x [4 x i32]] zeroinitializer


define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v3 = call i32 @read()
  %v8 = icmp slt i32 0, %v1
  br i1 %v8, label %while.body.0, label %while.end.1
while.body.0:
  %v90 = phi i32 [ 0, %entry ], [ %v97, %block.inner.88 ]
  %v91 = phi i32 [ 0, %entry ], [ %v92, %block.inner.88 ]
  %v95 = add i32 %v90, 4
  %v96 = icmp slt i32 %v95, %v1
  %v97 = select i1 %v96, i32 %v95, i32 %v1
  %v98 = icmp slt i32 %v90, %v1
  br i1 %v98, label %block.inner.88, label %while.end.1
while.end.1:
  %merge8 = phi i32 [ 0, %entry ], [ %v91, %while.body.0 ]
  %v44 = call i32 @write(i32 %merge8)
  %v45 = getelementptr [2 x [4 x i32]], ptr @spl.global.matrix, i32 0, i32 0
  %v46 = getelementptr [4 x i32], ptr %v45, i32 0, i32 0
  %v47 = load i32, ptr %v46
  %v48 = call i32 @write(i32 %v47)
  %v49 = getelementptr [2 x [4 x i32]], ptr @spl.global.matrix, i32 0, i32 1
  %v50 = getelementptr [4 x i32], ptr %v49, i32 0, i32 3
  %v51 = load i32, ptr %v50
  %v52 = call i32 @write(i32 %v51)
  ret i32 0
block.inner.88:
  %v93 = phi i32 [ %v90, %while.body.0 ], [ %v119, %block.body.89 ]
  %v92 = phi i32 [ %v91, %while.body.0 ], [ %v118, %block.body.89 ]
  %v100 = icmp slt i32 %v93, %v97
  br i1 %v100, label %block.body.89, label %while.body.0
block.body.89:
  %v101 = lshr i32 %v93, 31
  %v102 = add i32 %v93, %v101
  %v103 = and i32 %v102, -2
  %v104 = sub i32 %v93, %v103
  %v105 = getelementptr [2 x [4 x i32]], ptr @spl.global.matrix, i32 0, i32 %v104
  %v106 = getelementptr [4 x i32], ptr %v105, i32 0, i32 0
  %v107 = add i32 %v3, %v93
  %v108 = add i32 %v107, 0
  store i32 %v108, ptr %v106
  %v109 = add i32 %v92, %v108
  %v110 = getelementptr [4 x i32], ptr %v105, i32 0, i32 1
  %v111 = add i32 %v107, 1
  store i32 %v111, ptr %v110
  %v112 = add i32 %v109, %v111
  %v113 = getelementptr [4 x i32], ptr %v105, i32 0, i32 2
  %v114 = add i32 %v107, 2
  store i32 %v114, ptr %v113
  %v115 = add i32 %v112, %v114
  %v116 = getelementptr [4 x i32], ptr %v105, i32 0, i32 3
  %v117 = add i32 %v107, 3
  store i32 %v117, ptr %v116
  %v118 = add i32 %v115, %v117
  %v119 = add i32 %v93, 1
  br label %block.inner.88

}
