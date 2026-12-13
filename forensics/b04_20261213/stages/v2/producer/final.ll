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
  %v139 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 0
  %v142 = getelementptr i32, ptr %v139, i32 4096
  %v144 = getelementptr [4096 x i32], ptr @spl.global.b, i32 0, i32 0
  %v147 = getelementptr [4096 x i32], ptr @spl.global.c, i32 0, i32 0
  %v150 = getelementptr [4096 x i32], ptr @spl.global.d, i32 0, i32 0
  br label %while.body.0
while.body.0:
  %merge0 = phi i32 [ 0, %entry ], [ %v23, %while.body.0 ]
  %v140 = phi ptr [ %v139, %entry ], [ %v141, %while.body.0 ]
  %v145 = phi ptr [ %v144, %entry ], [ %v146, %while.body.0 ]
  %v148 = phi ptr [ %v147, %entry ], [ %v149, %while.body.0 ]
  %v151 = phi ptr [ %v150, %entry ], [ %v152, %while.body.0 ]
  store i32 %merge0, ptr %v140
  %v19 = sub i32 %v3, %merge0
  store i32 %v19, ptr %v145
  %v23 = add i32 %merge0, 1
  store i32 %v23, ptr %v148
  %v28 = add i32 %v3, %merge0
  store i32 %v28, ptr %v151
  %v141 = getelementptr i32, ptr %v140, i64 1
  %v143 = icmp ne ptr %v141, %v142
  %v146 = getelementptr i32, ptr %v145, i64 1
  %v149 = getelementptr i32, ptr %v148, i64 1
  %v152 = getelementptr i32, ptr %v151, i64 1
  br i1 %v143, label %while.body.0, label %while.end.1
while.end.1:
  %v35 = icmp slt i32 0, %v1
  %v38 = icmp slt i32 0, %v3
  br i1 %v35, label %while.body.2, label %while.end.3
while.body.2:
  %merge27 = phi i32 [ 0, %while.end.1 ], [ %v64, %while.end.7 ]
  %merge33 = phi i32 [ 0, %while.end.1 ], [ %merge32, %while.end.7 ]
  br i1 %v38, label %while.body.4, label %while.end.5
while.body.4:
  %merge5 = phi i32 [ 0, %while.body.2 ], [ %v132, %partial.124 ]
  %v133 = add i32 %merge5, 1
  %v134 = icmp slt i32 %v133, %v3
  br i1 %v134, label %partial.124, label %partial.125
while.end.5:
  br i1 %v38, label %while.body.6, label %while.end.7
while.body.6:
  %v85 = phi <8 x i32> [ <i32 0, i32 0, i32 0, i32 0, i32 0, i32 0, i32 0, i32 0>, %while.end.5 ], [ %v87, %partial.81 ]
  %v86 = phi i32 [ 0, %while.end.5 ], [ %v88, %partial.81 ]
  %v89 = sub i32 %v3, %v86
  %v90 = icmp sge i32 %v89, 8
  %v91 = ptrtoint ptr @spl.global.a to i64
  %v92 = and i64 %v91, 15
  %v93 = icmp eq i64 %v92, 0
  %v94 = and i1 %v90, %v93
  br i1 %v94, label %partial.81, label %partial.82
while.end.7:
  %merge32 = phi i32 [ %merge33, %while.end.5 ], [ %v98, %partial.83 ]
  %v64 = add i32 %merge27, 1
  %v67 = icmp slt i32 %v64, %v1
  br i1 %v67, label %while.body.2, label %while.end.3
while.end.3:
  %merge14 = phi i32 [ 0, %while.end.1 ], [ %merge32, %while.end.7 ]
  %v70 = add i32 %merge14, 1
  %v72 = add i32 %v70, 2
  %v74 = add i32 %v72, 3
  %v75 = call i32 @write(i32 %v74)
  %v77 = sub i32 %v3, 1
  %v78 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %v77
  %v79 = load i32, ptr %v78
  %v80 = call i32 @write(i32 %v79)
  ret i32 0
partial.81:
  %v95 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %v86
  %v96 = load <8 x i32>, ptr %v95, align 16
  %v97 = mul <8 x i32> %v96, <i32 3, i32 3, i32 3, i32 3, i32 3, i32 3, i32 3, i32 3>
  %v87 = add <8 x i32> %v85, %v97
  %v88 = add i32 %v86, 8
  br label %while.body.6
partial.82:
  %v100 = extractelement <8 x i32> %v85, i32 0
  %v101 = add i32 %merge33, %v100
  %v102 = extractelement <8 x i32> %v85, i32 1
  %v103 = add i32 %v101, %v102
  %v104 = extractelement <8 x i32> %v85, i32 2
  %v105 = add i32 %v103, %v104
  %v106 = extractelement <8 x i32> %v85, i32 3
  %v107 = add i32 %v105, %v106
  %v108 = extractelement <8 x i32> %v85, i32 4
  %v109 = add i32 %v107, %v108
  %v110 = extractelement <8 x i32> %v85, i32 5
  %v111 = add i32 %v109, %v110
  %v112 = extractelement <8 x i32> %v85, i32 6
  %v113 = add i32 %v111, %v112
  %v114 = extractelement <8 x i32> %v85, i32 7
  %v115 = add i32 %v113, %v114
  br label %partial.83
partial.83:
  %v98 = phi i32 [ %v115, %partial.82 ], [ %v122, %partial.84 ]
  %v99 = phi i32 [ %v86, %partial.82 ], [ %v123, %partial.84 ]
  %v118 = icmp slt i32 %v99, %v3
  br i1 %v118, label %partial.84, label %while.end.7
partial.84:
  %v119 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %v99
  %v120 = load i32, ptr %v119
  %v121 = mul i32 %v120, 3
  %v122 = add i32 %v98, %v121
  %v123 = add i32 %v99, 1
  br label %partial.83
partial.124:
  %v127 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %merge5
  %v128 = add i32 %merge5, %merge27
  store i32 %v128, ptr %v127
  %v130 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %v133
  %v131 = add i32 %v133, %merge27
  store i32 %v131, ptr %v130
  %v132 = add i32 %v133, 1
  br label %while.body.4
partial.125:
  %v135 = icmp slt i32 %merge5, %v3
  br i1 %v135, label %partial.126, label %while.end.5
partial.126:
  %v136 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %merge5
  %v137 = add i32 %merge5, %merge27
  store i32 %v137, ptr %v136
  br label %while.end.5

}
