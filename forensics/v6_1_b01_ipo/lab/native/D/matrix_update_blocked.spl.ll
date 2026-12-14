declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

@spl.global.left = global [1024 x [1024 x i32]] zeroinitializer
@spl.global.right = global [1024 x [1024 x i32]] zeroinitializer
@spl.global.result = global [1024 x [1024 x i32]] zeroinitializer


define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v5 = icmp slt i32 0, %v1
  %v115 = getelementptr [1024 x [1024 x i32]], ptr @spl.global.left, i32 0, i32 0
  br i1 %v5, label %while.body.0, label %while.end.1
while.body.0:
  %merge21 = phi i32 [ 0, %entry ], [ %v24, %while.end.3 ]
  %v116 = phi ptr [ %v115, %entry ], [ %v117, %while.end.3 ]
  %v15 = mul i32 %merge21, 3
  %v110 = getelementptr [1024 x i32], ptr %v116, i32 0, i32 0
  %v113 = getelementptr i32, ptr %v110, i32 %v1
  br i1 %v5, label %while.body.2, label %while.end.3
while.body.2:
  %merge2 = phi i32 [ 0, %while.body.0 ], [ %v19, %while.body.2 ]
  %v111 = phi ptr [ %v110, %while.body.0 ], [ %v112, %while.body.2 ]
  %v17 = add i32 %v15, %merge2
  store i32 %v17, ptr %v111
  %v19 = add i32 %merge2, 1
  %v112 = getelementptr i32, ptr %v111, i32 1
  %v114 = icmp ne ptr %v112, %v113
  br i1 %v114, label %while.body.2, label %while.end.3
while.end.3:
  %v24 = add i32 %merge21, 1
  %v27 = icmp slt i32 %v24, %v1
  %v117 = getelementptr [1024 x i32], ptr %v116, i32 1
  br i1 %v27, label %while.body.0, label %while.end.1
while.end.1:
  %v123 = getelementptr [1024 x [1024 x i32]], ptr @spl.global.right, i32 0, i32 0
  br i1 %v5, label %while.body.4, label %while.end.5
while.body.4:
  %merge22 = phi i32 [ 0, %while.end.1 ], [ %v49, %while.end.7 ]
  %v124 = phi ptr [ %v123, %while.end.1 ], [ %v125, %while.end.7 ]
  %v118 = getelementptr [1024 x i32], ptr %v124, i32 0, i32 0
  %v121 = getelementptr i32, ptr %v118, i32 %v1
  br i1 %v5, label %while.body.6, label %while.end.7
while.body.6:
  %merge9 = phi i32 [ 0, %while.body.4 ], [ %v44, %while.body.6 ]
  %v119 = phi ptr [ %v118, %while.body.4 ], [ %v120, %while.body.6 ]
  %v41 = mul i32 %merge9, 2
  %v42 = sub i32 %merge22, %v41
  store i32 %v42, ptr %v119
  %v44 = add i32 %merge9, 1
  %v120 = getelementptr i32, ptr %v119, i32 1
  %v122 = icmp ne ptr %v120, %v121
  br i1 %v122, label %while.body.6, label %while.end.7
while.end.7:
  %v49 = add i32 %merge22, 1
  %v52 = icmp slt i32 %v49, %v1
  %v125 = getelementptr [1024 x i32], ptr %v124, i32 1
  br i1 %v52, label %while.body.4, label %while.end.5
while.end.5:
  %v137 = getelementptr [1024 x [1024 x i32]], ptr @spl.global.result, i32 0, i32 0
  br i1 %v5, label %while.body.8, label %while.end.9
while.body.8:
  %merge23 = phi i32 [ 0, %while.end.5 ], [ %v82, %while.end.11 ]
  %v138 = phi ptr [ %v137, %while.end.5 ], [ %v139, %while.end.11 ]
  %v141 = phi ptr [ %v115, %while.end.5 ], [ %v142, %while.end.11 ]
  %v144 = phi ptr [ %v123, %while.end.5 ], [ %v145, %while.end.11 ]
  %v126 = getelementptr [1024 x i32], ptr %v138, i32 0, i32 0
  %v129 = getelementptr [1024 x i32], ptr %v141, i32 0, i32 0
  %v132 = getelementptr [1024 x i32], ptr %v144, i32 0, i32 0
  %v135 = getelementptr i32, ptr %v126, i32 %v1
  br i1 %v5, label %while.body.10, label %while.end.11
while.body.10:
  %v127 = phi ptr [ %v126, %while.body.8 ], [ %v128, %while.body.10 ]
  %v130 = phi ptr [ %v129, %while.body.8 ], [ %v131, %while.body.10 ]
  %v133 = phi ptr [ %v132, %while.body.8 ], [ %v134, %while.body.10 ]
  %v68 = load i32, ptr %v130
  %v69 = mul i32 %v68, 3
  %v74 = load i32, ptr %v133
  %v75 = add i32 %v69, %v74
  store i32 %v75, ptr %v127
  %v128 = getelementptr i32, ptr %v127, i32 1
  %v131 = getelementptr i32, ptr %v130, i32 1
  %v134 = getelementptr i32, ptr %v133, i32 1
  %v136 = icmp ne ptr %v128, %v135
  br i1 %v136, label %while.body.10, label %while.end.11
while.end.11:
  %v82 = add i32 %merge23, 1
  %v85 = icmp slt i32 %v82, %v1
  %v139 = getelementptr [1024 x i32], ptr %v138, i32 1
  %v142 = getelementptr [1024 x i32], ptr %v141, i32 1
  %v145 = getelementptr [1024 x i32], ptr %v144, i32 1
  br i1 %v85, label %while.body.8, label %while.end.9
while.end.9:
  %v87 = getelementptr [1024 x i32], ptr %v137, i32 0, i32 0
  %v88 = load i32, ptr %v87
  %v89 = call i32 @write(i32 %v88)
  %v92 = sub i32 %v1, 1
  %v93 = getelementptr [1024 x i32], ptr %v137, i32 0, i32 %v92
  %v94 = load i32, ptr %v93
  %v95 = call i32 @write(i32 %v94)
  %v98 = getelementptr [1024 x [1024 x i32]], ptr @spl.global.result, i32 0, i32 %v92
  %v99 = getelementptr [1024 x i32], ptr %v98, i32 0, i32 0
  %v100 = load i32, ptr %v99
  %v101 = call i32 @write(i32 %v100)
  %v107 = getelementptr [1024 x i32], ptr %v98, i32 0, i32 %v92
  %v108 = load i32, ptr %v107
  %v109 = call i32 @write(i32 %v108)
  ret i32 0

}
