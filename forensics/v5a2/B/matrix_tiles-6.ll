declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

@spl.global.left = global [64 x [64 x i32]] zeroinitializer
@spl.global.right = global [64 x [64 x i32]] zeroinitializer
@spl.global.out = global [64 x [64 x i32]] zeroinitializer


define i32 @main0() {
entry:
  %v63 = alloca i32
  %v67 = alloca i32
  %v68 = alloca i32
  %v1 = call i32 @read()
  %v3 = call i32 @read()
  %v5 = call i32 @read()
  %v10 = add i32 %v3, 1
  %v14 = icmp slt i32 0, %v3
  %v145 = getelementptr [64 x [64 x i32]], ptr @spl.global.left, i32 0, i32 0
  %v148 = getelementptr [64 x [64 x i32]], ptr @spl.global.right, i32 0, i32 0
  br i1 %v14, label %while.body.0, label %while.end.1
while.body.0:
  %merge79 = phi i32 [ 0, %entry ], [ %v44, %while.end.3 ]
  %v146 = phi ptr [ %v145, %entry ], [ %v147, %while.end.3 ]
  %v149 = phi ptr [ %v148, %entry ], [ %v150, %while.end.3 ]
  %v25 = mul i32 %merge79, 0
  %v137 = getelementptr [64 x i32], ptr %v146, i32 0, i32 0
  %v140 = getelementptr [64 x i32], ptr %v149, i32 0, i32 0
  %v143 = getelementptr i32, ptr %v137, i32 %v3
  br i1 %v14, label %while.body.2, label %while.end.3
while.body.2:
  %merge2 = phi i32 [ 0, %while.body.0 ], [ %v39, %while.body.2 ]
  %v138 = phi ptr [ %v137, %while.body.0 ], [ %v139, %while.body.2 ]
  %v141 = phi ptr [ %v140, %while.body.0 ], [ %v142, %while.body.2 ]
  %v27 = add i32 %v25, %merge2
  store i32 %v27, ptr %v138
  %v34 = mul i32 %merge2, 11
  %v35 = add i32 %merge79, %v34
  %v37 = add i32 %v35, 0
  store i32 %v37, ptr %v141
  %v39 = add i32 %merge2, 1
  %v139 = getelementptr i32, ptr %v138, i32 1
  %v142 = getelementptr i32, ptr %v141, i32 1
  %v144 = icmp ne ptr %v139, %v143
  br i1 %v144, label %while.body.2, label %while.end.3
while.end.3:
  %v44 = add i32 %merge79, 1
  %v47 = icmp slt i32 %v44, %v3
  %v147 = getelementptr [64 x i32], ptr %v146, i32 1
  %v150 = getelementptr [64 x i32], ptr %v149, i32 1
  br i1 %v47, label %while.body.0, label %while.end.1
while.end.1:
  %v50 = icmp slt i32 0, %v1
  %v62 = icmp slt i32 0, %v10
  br i1 %v50, label %while.body.4, label %while.end.5
while.body.4:
  %merge9 = phi i32 [ 0, %while.end.1 ], [ %v119, %while.end.7 ]
  %merge60 = phi i32 [ 0, %while.end.1 ], [ %v117, %while.end.7 ]
  %v53 = srem i32 %merge9, %v3
  %v54 = getelementptr [64 x [64 x i32]], ptr @spl.global.left, i32 0, i32 %v53
  %v55 = getelementptr [64 x i32], ptr %v54, i32 0, i32 0
  %v58 = add i32 %merge9, %v5
  store i32 %v58, ptr %v55
  %v154 = getelementptr [64 x [64 x i32]], ptr @spl.global.out, i32 0, i32 0
  br i1 %v62, label %while.body.6, label %while.end.7
while.body.6:
  %merge81 = phi i32 [ 0, %while.body.4 ], [ %v101, %while.end.9 ]
  %v152 = phi ptr [ %v145, %while.body.4 ], [ %v153, %while.end.9 ]
  %v155 = phi ptr [ %v154, %while.body.4 ], [ %v156, %while.end.9 ]
  store i32 0, ptr %v63
  br i1 %v14, label %while.body.8, label %while.end.9
while.body.8:
  store i32 0, ptr %v67
  store i32 0, ptr %v68
  %v80 = load i32, ptr %v63
  br i1 %v14, label %while.body.10, label %while.end.11
while.body.10:
  %v72 = load i32, ptr %v68
  %v75 = load i32, ptr %v67
  %v76 = getelementptr [64 x i32], ptr %v152, i32 0, i32 %v75
  %v77 = load i32, ptr %v76
  %v79 = getelementptr [64 x [64 x i32]], ptr @spl.global.right, i32 0, i32 %v75
  %v81 = getelementptr [64 x i32], ptr %v79, i32 0, i32 %v80
  %v82 = load i32, ptr %v81
  %v83 = mul i32 %v77, %v82
  %v84 = add i32 %v72, %v83
  store i32 %v84, ptr %v68
  %v86 = add i32 %v75, 1
  store i32 %v86, ptr %v67
  %v89 = icmp slt i32 %v86, %v3
  br i1 %v89, label %while.body.10, label %while.end.11
while.end.11:
  %v92 = load i32, ptr %v63
  %v93 = getelementptr [64 x i32], ptr %v155, i32 0, i32 %v92
  %v94 = load i32, ptr %v68
  store i32 %v94, ptr %v93
  %v96 = add i32 %v92, 1
  store i32 %v96, ptr %v63
  %v99 = icmp slt i32 %v96, %v3
  br i1 %v99, label %while.body.8, label %while.end.9
while.end.9:
  %v101 = add i32 %merge81, 1
  %v104 = icmp slt i32 %v101, %v10
  %v153 = getelementptr [64 x i32], ptr %v152, i32 1
  %v156 = getelementptr [64 x i32], ptr %v155, i32 1
  br i1 %v104, label %while.body.6, label %while.end.7
while.end.7:
  %v109 = getelementptr [64 x [64 x i32]], ptr @spl.global.out, i32 0, i32 %v53
  %v114 = srem i32 %v58, %v3
  %v115 = getelementptr [64 x i32], ptr %v109, i32 0, i32 %v114
  %v116 = load i32, ptr %v115
  %v117 = add i32 %merge60, %v116
  %v119 = add i32 %merge9, 1
  %v122 = icmp slt i32 %v119, %v1
  br i1 %v122, label %while.body.4, label %while.end.5
while.end.5:
  %merge31 = phi i32 [ 0, %while.end.1 ], [ %v117, %while.end.7 ]
  %v124 = call i32 @write(i32 %merge31)
  %v125 = getelementptr [64 x [64 x i32]], ptr @spl.global.out, i32 0, i32 0
  %v126 = getelementptr [64 x i32], ptr %v125, i32 0, i32 0
  %v127 = load i32, ptr %v126
  %v128 = call i32 @write(i32 %v127)
  %v130 = sub i32 %v3, 1
  %v131 = getelementptr [64 x [64 x i32]], ptr @spl.global.out, i32 0, i32 %v130
  %v134 = getelementptr [64 x i32], ptr %v131, i32 0, i32 %v130
  %v135 = load i32, ptr %v134
  %v136 = call i32 @write(i32 %v135)
  ret i32 0
}
