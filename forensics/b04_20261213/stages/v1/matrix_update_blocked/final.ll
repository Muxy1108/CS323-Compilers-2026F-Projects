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
  %v118 = getelementptr [1024 x i32], ptr %v115, i32 %v1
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
  %v117 = getelementptr [1024 x i32], ptr %v116, i32 1
  %v119 = icmp ne ptr %v117, %v118
  br i1 %v119, label %while.body.0, label %while.end.1
while.end.1:
  %v125 = getelementptr [1024 x [1024 x i32]], ptr @spl.global.right, i32 0, i32 0
  %v128 = getelementptr [1024 x i32], ptr %v125, i32 %v1
  br i1 %v5, label %while.body.4, label %while.end.5
while.body.4:
  %merge22 = phi i32 [ 0, %while.end.1 ], [ %v49, %while.end.7 ]
  %v126 = phi ptr [ %v125, %while.end.1 ], [ %v127, %while.end.7 ]
  %v120 = getelementptr [1024 x i32], ptr %v126, i32 0, i32 0
  %v123 = getelementptr i32, ptr %v120, i32 %v1
  br i1 %v5, label %while.body.6, label %while.end.7
while.body.6:
  %merge9 = phi i32 [ 0, %while.body.4 ], [ %v44, %while.body.6 ]
  %v121 = phi ptr [ %v120, %while.body.4 ], [ %v122, %while.body.6 ]
  %v41 = mul i32 %merge9, 2
  %v42 = sub i32 %merge22, %v41
  store i32 %v42, ptr %v121
  %v44 = add i32 %merge9, 1
  %v122 = getelementptr i32, ptr %v121, i32 1
  %v124 = icmp ne ptr %v122, %v123
  br i1 %v124, label %while.body.6, label %while.end.7
while.end.7:
  %v49 = add i32 %merge22, 1
  %v127 = getelementptr [1024 x i32], ptr %v126, i32 1
  %v129 = icmp ne ptr %v127, %v128
  br i1 %v129, label %while.body.4, label %while.end.5
while.end.5:
  %v141 = getelementptr [1024 x [1024 x i32]], ptr @spl.global.result, i32 0, i32 0
  %v150 = getelementptr [1024 x i32], ptr %v141, i32 %v1
  br i1 %v5, label %while.body.8, label %while.end.9
while.body.8:
  %v142 = phi ptr [ %v141, %while.end.5 ], [ %v143, %while.end.11 ]
  %v145 = phi ptr [ %v115, %while.end.5 ], [ %v146, %while.end.11 ]
  %v148 = phi ptr [ %v125, %while.end.5 ], [ %v149, %while.end.11 ]
  %v130 = getelementptr [1024 x i32], ptr %v142, i32 0, i32 0
  %v133 = getelementptr [1024 x i32], ptr %v145, i32 0, i32 0
  %v136 = getelementptr [1024 x i32], ptr %v148, i32 0, i32 0
  %v139 = getelementptr i32, ptr %v130, i32 %v1
  br i1 %v5, label %while.body.10, label %while.end.11
while.body.10:
  %v131 = phi ptr [ %v130, %while.body.8 ], [ %v132, %while.body.10 ]
  %v134 = phi ptr [ %v133, %while.body.8 ], [ %v135, %while.body.10 ]
  %v137 = phi ptr [ %v136, %while.body.8 ], [ %v138, %while.body.10 ]
  %v68 = load i32, ptr %v134
  %v69 = mul i32 %v68, 3
  %v74 = load i32, ptr %v137
  %v75 = add i32 %v69, %v74
  store i32 %v75, ptr %v131
  %v132 = getelementptr i32, ptr %v131, i32 1
  %v135 = getelementptr i32, ptr %v134, i32 1
  %v138 = getelementptr i32, ptr %v137, i32 1
  %v140 = icmp ne ptr %v132, %v139
  br i1 %v140, label %while.body.10, label %while.end.11
while.end.11:
  %v143 = getelementptr [1024 x i32], ptr %v142, i32 1
  %v146 = getelementptr [1024 x i32], ptr %v145, i32 1
  %v149 = getelementptr [1024 x i32], ptr %v148, i32 1
  %v151 = icmp ne ptr %v143, %v150
  br i1 %v151, label %while.body.8, label %while.end.9
while.end.9:
  %v87 = getelementptr [1024 x i32], ptr %v141, i32 0, i32 0
  %v88 = load i32, ptr %v87
  %v89 = call i32 @write(i32 %v88)
  %v92 = sub i32 %v1, 1
  %v93 = getelementptr [1024 x i32], ptr %v141, i32 0, i32 %v92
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
