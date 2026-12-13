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
  br i1 %v5, label %while.body.0, label %while.end.1
while.body.0:
  %merge21 = phi i32 [ 0, %entry ], [ %v24, %while.end.3 ]
  %v156 = getelementptr [1024 x [1024 x i32]], ptr @spl.global.left, i32 0, i32 %merge21
  %v158 = mul i32 %merge21, 3
  br i1 %v5, label %while.body.2, label %while.end.3
while.body.2:
  %merge2 = phi i32 [ 0, %while.body.0 ], [ %v165, %partial.153 ]
  %v166 = add i32 %merge2, 1
  %v167 = icmp slt i32 %v166, %v1
  br i1 %v167, label %partial.153, label %partial.154
while.end.3:
  %v24 = add i32 %merge21, 1
  %v27 = icmp slt i32 %v24, %v1
  br i1 %v27, label %while.body.0, label %while.end.1
while.end.1:
  br i1 %v5, label %while.body.4, label %while.end.5
while.body.4:
  %merge22 = phi i32 [ 0, %while.end.1 ], [ %v49, %while.end.7 ]
  %v177 = getelementptr [1024 x [1024 x i32]], ptr @spl.global.right, i32 0, i32 %merge22
  br i1 %v5, label %while.body.6, label %while.end.7
while.body.6:
  %merge9 = phi i32 [ 0, %while.body.4 ], [ %v186, %partial.174 ]
  %v187 = add i32 %merge9, 1
  %v188 = icmp slt i32 %v187, %v1
  br i1 %v188, label %partial.174, label %partial.175
while.end.7:
  %v49 = add i32 %merge22, 1
  %v52 = icmp slt i32 %v49, %v1
  br i1 %v52, label %while.body.4, label %while.end.5
while.end.5:
  %v195 = getelementptr [1024 x [1024 x i32]], ptr @spl.global.left, i32 0, i32 0
  %v198 = getelementptr [1024 x [1024 x i32]], ptr @spl.global.right, i32 0, i32 0
  %v201 = getelementptr [1024 x [1024 x i32]], ptr @spl.global.result, i32 0, i32 0
  br i1 %v5, label %while.body.8, label %while.end.9
while.body.8:
  %merge23 = phi i32 [ 0, %while.end.5 ], [ %v82, %while.end.11 ]
  %v196 = phi ptr [ %v195, %while.end.5 ], [ %v197, %while.end.11 ]
  %v199 = phi ptr [ %v198, %while.end.5 ], [ %v200, %while.end.11 ]
  %v202 = phi ptr [ %v201, %while.end.5 ], [ %v203, %while.end.11 ]
  %v129 = getelementptr [1024 x [1024 x i32]], ptr @spl.global.result, i32 0, i32 %merge23
  %v131 = getelementptr [1024 x [1024 x i32]], ptr @spl.global.left, i32 0, i32 %merge23
  %v133 = getelementptr [1024 x [1024 x i32]], ptr @spl.global.right, i32 0, i32 %merge23
  br i1 %v5, label %while.body.10, label %while.end.11
while.body.10:
  %v113 = phi i32 [ 0, %while.body.8 ], [ %v114, %partial.110 ]
  %v115 = sub i32 %v1, %v113
  %v116 = icmp sge i32 %v115, 8
  %v117 = ptrtoint ptr %v196 to i64
  %v118 = and i64 %v117, 15
  %v119 = icmp eq i64 %v118, 0
  %v120 = ptrtoint ptr %v199 to i64
  %v121 = and i64 %v120, 15
  %v122 = icmp eq i64 %v121, 0
  %v123 = and i1 %v119, %v122
  %v124 = ptrtoint ptr %v202 to i64
  %v125 = and i64 %v124, 15
  %v126 = icmp eq i64 %v125, 0
  %v127 = and i1 %v123, %v126
  %v128 = and i1 %v116, %v127
  br i1 %v128, label %partial.110, label %partial.111
while.end.11:
  %v82 = add i32 %merge23, 1
  %v85 = icmp slt i32 %v82, %v1
  %v197 = getelementptr [1024 x i32], ptr %v196, i64 1
  %v200 = getelementptr [1024 x i32], ptr %v199, i64 1
  %v203 = getelementptr [1024 x i32], ptr %v202, i64 1
  br i1 %v85, label %while.body.8, label %while.end.9
while.end.9:
  %v87 = getelementptr [1024 x i32], ptr %v201, i32 0, i32 0
  %v88 = load i32, ptr %v87
  %v89 = call i32 @write(i32 %v88)
  %v92 = sub i32 %v1, 1
  %v93 = getelementptr [1024 x i32], ptr %v201, i32 0, i32 %v92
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
partial.110:
  %v130 = getelementptr [1024 x i32], ptr %v129, i32 0, i32 %v113
  %v132 = getelementptr [1024 x i32], ptr %v131, i32 0, i32 %v113
  %v134 = getelementptr [1024 x i32], ptr %v133, i32 0, i32 %v113
  %v135 = load <8 x i32>, ptr %v132, align 16
  %v136 = load <8 x i32>, ptr %v134, align 16
  %v137 = mul <8 x i32> %v135, <i32 3, i32 3, i32 3, i32 3, i32 3, i32 3, i32 3, i32 3>
  %v138 = add <8 x i32> %v137, %v136
  store <8 x i32> %v138, ptr %v130, align 16
  %v114 = add i32 %v113, 8
  br label %while.body.10
partial.111:
  %v139 = phi i32 [ %v113, %while.body.10 ], [ %v152, %partial.112 ]
  %v141 = icmp slt i32 %v139, %v1
  br i1 %v141, label %partial.112, label %while.end.11
partial.112:
  %v143 = getelementptr [1024 x i32], ptr %v129, i32 0, i32 %v139
  %v145 = getelementptr [1024 x i32], ptr %v131, i32 0, i32 %v139
  %v146 = load i32, ptr %v145
  %v147 = mul i32 %v146, 3
  %v149 = getelementptr [1024 x i32], ptr %v133, i32 0, i32 %v139
  %v150 = load i32, ptr %v149
  %v151 = add i32 %v147, %v150
  store i32 %v151, ptr %v143
  %v152 = add i32 %v139, 1
  br label %partial.111
partial.153:
  %v157 = getelementptr [1024 x i32], ptr %v156, i32 0, i32 %merge2
  %v159 = add i32 %v158, %merge2
  store i32 %v159, ptr %v157
  %v162 = getelementptr [1024 x i32], ptr %v156, i32 0, i32 %v166
  %v164 = add i32 %v158, %v166
  store i32 %v164, ptr %v162
  %v165 = add i32 %v166, 1
  br label %while.body.2
partial.154:
  %v168 = icmp slt i32 %merge2, %v1
  br i1 %v168, label %partial.155, label %while.end.3
partial.155:
  %v170 = getelementptr [1024 x i32], ptr %v156, i32 0, i32 %merge2
  %v172 = add i32 %v158, %merge2
  store i32 %v172, ptr %v170
  br label %while.end.3
partial.174:
  %v178 = getelementptr [1024 x i32], ptr %v177, i32 0, i32 %merge9
  %v179 = mul i32 %merge9, 2
  %v180 = sub i32 %merge22, %v179
  store i32 %v180, ptr %v178
  %v183 = getelementptr [1024 x i32], ptr %v177, i32 0, i32 %v187
  %v184 = mul i32 %v187, 2
  %v185 = sub i32 %merge22, %v184
  store i32 %v185, ptr %v183
  %v186 = add i32 %v187, 1
  br label %while.body.6
partial.175:
  %v189 = icmp slt i32 %merge9, %v1
  br i1 %v189, label %partial.176, label %while.end.7
partial.176:
  %v191 = getelementptr [1024 x i32], ptr %v177, i32 0, i32 %merge9
  %v192 = mul i32 %merge9, 2
  %v193 = sub i32 %merge22, %v192
  store i32 %v193, ptr %v191
  br label %while.end.7

}
