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
  %v60 = alloca i32
  %v64 = alloca i32
  %v65 = alloca i32
  %v1 = call i32 @read()
  %v3 = call i32 @read()
  %v5 = call i32 @read()
  %v11 = icmp slt i32 0, %v3
  %v142 = getelementptr [64 x [64 x i32]], ptr @spl.global.left, i32 0, i32 0
  %v145 = getelementptr [64 x [64 x i32]], ptr @spl.global.right, i32 0, i32 0
  %v148 = getelementptr [64 x i32], ptr %v142, i32 %v3
  br i1 %v11, label %while.body.0, label %while.end.1
while.body.0:
  %merge68 = phi i32 [ 0, %entry ], [ %v41, %while.end.3 ]
  %v143 = phi ptr [ %v142, %entry ], [ %v144, %while.end.3 ]
  %v146 = phi ptr [ %v145, %entry ], [ %v147, %while.end.3 ]
  %v22 = mul i32 %merge68, 0
  %v134 = getelementptr [64 x i32], ptr %v143, i32 0, i32 0
  %v137 = getelementptr [64 x i32], ptr %v146, i32 0, i32 0
  %v140 = getelementptr i32, ptr %v134, i32 %v3
  br i1 %v11, label %while.body.2, label %while.end.3
while.body.2:
  %merge2 = phi i32 [ 0, %while.body.0 ], [ %v36, %while.body.2 ]
  %v135 = phi ptr [ %v134, %while.body.0 ], [ %v136, %while.body.2 ]
  %v138 = phi ptr [ %v137, %while.body.0 ], [ %v139, %while.body.2 ]
  %v24 = add i32 %v22, %merge2
  store i32 %v24, ptr %v135
  %v31 = mul i32 %merge2, 13
  %v32 = add i32 %merge68, %v31
  %v34 = add i32 %v32, 0
  store i32 %v34, ptr %v138
  %v36 = add i32 %merge2, 1
  %v136 = getelementptr i32, ptr %v135, i32 1
  %v139 = getelementptr i32, ptr %v138, i32 1
  %v141 = icmp ne ptr %v136, %v140
  br i1 %v141, label %while.body.2, label %while.end.3
while.end.3:
  %v41 = add i32 %merge68, 1
  %v144 = getelementptr [64 x i32], ptr %v143, i32 1
  %v147 = getelementptr [64 x i32], ptr %v146, i32 1
  %v149 = icmp ne ptr %v144, %v148
  br i1 %v149, label %while.body.0, label %while.end.1
while.end.1:
  %v47 = icmp slt i32 0, %v1
  %v59 = icmp slt i32 2, %v3
  %v150 = getelementptr [64 x [64 x i32]], ptr @spl.global.left, i32 0, i32 2
  %v153 = getelementptr [64 x [64 x i32]], ptr @spl.global.out, i32 0, i32 2
  %v158 = sub i32 %v3, 2
  %v156 = getelementptr [64 x i32], ptr %v150, i32 %v158
  br i1 %v47, label %while.body.4, label %while.end.5
while.body.4:
  %merge9 = phi i32 [ 0, %while.end.1 ], [ %v116, %while.end.7 ]
  %merge58 = phi i32 [ 0, %while.end.1 ], [ %v114, %while.end.7 ]
  %v50 = srem i32 %merge9, %v3
  %v51 = getelementptr [64 x [64 x i32]], ptr @spl.global.left, i32 0, i32 %v50
  %v52 = getelementptr [64 x i32], ptr %v51, i32 0, i32 0
  %v55 = add i32 %merge9, %v5
  store i32 %v55, ptr %v52
  br i1 %v59, label %while.body.6, label %while.end.7
while.body.6:
  %v151 = phi ptr [ %v150, %while.body.4 ], [ %v152, %while.end.9 ]
  %v154 = phi ptr [ %v153, %while.body.4 ], [ %v155, %while.end.9 ]
  store i32 0, ptr %v60
  br i1 %v11, label %while.body.8, label %while.end.9
while.body.8:
  store i32 0, ptr %v64
  store i32 0, ptr %v65
  %v77 = load i32, ptr %v60
  br i1 %v11, label %while.body.10, label %while.end.11
while.body.10:
  %v69 = load i32, ptr %v65
  %v72 = load i32, ptr %v64
  %v73 = getelementptr [64 x i32], ptr %v151, i32 0, i32 %v72
  %v74 = load i32, ptr %v73
  %v76 = getelementptr [64 x [64 x i32]], ptr @spl.global.right, i32 0, i32 %v72
  %v78 = getelementptr [64 x i32], ptr %v76, i32 0, i32 %v77
  %v79 = load i32, ptr %v78
  %v80 = mul i32 %v74, %v79
  %v81 = add i32 %v69, %v80
  store i32 %v81, ptr %v65
  %v83 = add i32 %v72, 1
  store i32 %v83, ptr %v64
  %v86 = icmp slt i32 %v83, %v3
  br i1 %v86, label %while.body.10, label %while.end.11
while.end.11:
  %v89 = load i32, ptr %v60
  %v90 = getelementptr [64 x i32], ptr %v154, i32 0, i32 %v89
  %v91 = load i32, ptr %v65
  store i32 %v91, ptr %v90
  %v93 = add i32 %v89, 1
  store i32 %v93, ptr %v60
  %v96 = icmp slt i32 %v93, %v3
  br i1 %v96, label %while.body.8, label %while.end.9
while.end.9:
  %v152 = getelementptr [64 x i32], ptr %v151, i32 1
  %v155 = getelementptr [64 x i32], ptr %v154, i32 1
  %v157 = icmp ne ptr %v152, %v156
  br i1 %v157, label %while.body.6, label %while.end.7
while.end.7:
  %v106 = getelementptr [64 x [64 x i32]], ptr @spl.global.out, i32 0, i32 %v50
  %v111 = srem i32 %v55, %v3
  %v112 = getelementptr [64 x i32], ptr %v106, i32 0, i32 %v111
  %v113 = load i32, ptr %v112
  %v114 = add i32 %merge58, %v113
  %v116 = add i32 %merge9, 1
  %v119 = icmp slt i32 %v116, %v1
  br i1 %v119, label %while.body.4, label %while.end.5
while.end.5:
  %merge30 = phi i32 [ 0, %while.end.1 ], [ %v114, %while.end.7 ]
  %v121 = call i32 @write(i32 %merge30)
  %v122 = getelementptr [64 x [64 x i32]], ptr @spl.global.out, i32 0, i32 0
  %v123 = getelementptr [64 x i32], ptr %v122, i32 0, i32 0
  %v124 = load i32, ptr %v123
  %v125 = call i32 @write(i32 %v124)
  %v127 = sub i32 %v3, 1
  %v128 = getelementptr [64 x [64 x i32]], ptr @spl.global.out, i32 0, i32 %v127
  %v131 = getelementptr [64 x i32], ptr %v128, i32 0, i32 %v127
  %v132 = load i32, ptr %v131
  %v133 = call i32 @write(i32 %v132)
  ret i32 0

}
