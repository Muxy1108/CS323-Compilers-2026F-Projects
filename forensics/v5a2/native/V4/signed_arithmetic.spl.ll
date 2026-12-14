declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)



define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v3 = call i32 @read()
  %v5 = call i32 @read()
  %v10 = icmp slt i32 0, %v1
  br i1 %v10, label %while.body.0, label %while.end.1
while.body.0:
  %merge2 = phi i32 [ 0, %entry ], [ %v133, %partial.66 ]
  %merge1 = phi i32 [ 0, %entry ], [ %v134, %partial.66 ]
  %v135 = add i32 %merge1, 1
  %v136 = icmp slt i32 %v135, %v1
  br i1 %v136, label %partial.66, label %partial.67
while.end.1:
  %merge5 = phi i32 [ 0, %entry ], [ %merge2, %partial.67 ], [ %v169, %partial.68 ]
  %v65 = call i32 @write(i32 %merge5)
  ret i32 0
partial.66:
  %v69 = mul i32 %merge1, 37
  %v70 = add i32 %v3, %v69
  %v71 = mul i32 %v70, 9
  %v72 = add i32 %v71, 11
  %v73 = mul i32 %v70, 7
  %v74 = sub i32 %v73, 5
  %v75 = sub i32 %v72, %v74
  %v76 = sext i32 %v70 to i64
  %v77 = mul i64 %v76, 2454267027
  %v78 = ashr i64 %v77, 34
  %v79 = trunc i64 %v78 to i32
  %v80 = ashr i32 %v70, 31
  %v81 = sub i32 %v79, %v80
  %v82 = add i32 %merge2, %v81
  %v84 = mul i64 %v76, 780903145
  %v85 = ashr i64 %v84, 33
  %v86 = trunc i64 %v85 to i32
  %v88 = sub i32 %v86, %v80
  %v89 = mul i32 %v88, 11
  %v90 = sub i32 %v70, %v89
  %v91 = add i32 %v82, %v90
  %v92 = sdiv i32 %v70, %v5
  %v93 = add i32 %v91, %v92
  %v94 = srem i32 %v70, %v5
  %v95 = add i32 %v93, %v94
  %v96 = mul i32 %v75, 5
  %v97 = add i32 %v96, %v70
  %v98 = add i32 %v95, %v97
  %v99 = mul i32 %v70, 2
  %v100 = sub i32 %v98, %v99
  %v102 = mul i32 %v135, 37
  %v103 = add i32 %v3, %v102
  %v104 = mul i32 %v103, 9
  %v105 = add i32 %v104, 11
  %v106 = mul i32 %v103, 7
  %v107 = sub i32 %v106, 5
  %v108 = sub i32 %v105, %v107
  %v109 = sext i32 %v103 to i64
  %v110 = mul i64 %v109, 2454267027
  %v111 = ashr i64 %v110, 34
  %v112 = trunc i64 %v111 to i32
  %v113 = ashr i32 %v103, 31
  %v114 = sub i32 %v112, %v113
  %v115 = add i32 %v100, %v114
  %v117 = mul i64 %v109, 780903145
  %v118 = ashr i64 %v117, 33
  %v119 = trunc i64 %v118 to i32
  %v121 = sub i32 %v119, %v113
  %v122 = mul i32 %v121, 11
  %v123 = sub i32 %v103, %v122
  %v124 = add i32 %v115, %v123
  %v125 = sdiv i32 %v103, %v5
  %v126 = add i32 %v124, %v125
  %v127 = srem i32 %v103, %v5
  %v128 = add i32 %v126, %v127
  %v129 = mul i32 %v108, 5
  %v130 = add i32 %v129, %v103
  %v131 = add i32 %v128, %v130
  %v132 = mul i32 %v103, 2
  %v133 = sub i32 %v131, %v132
  %v134 = add i32 %v135, 1
  br label %while.body.0
partial.67:
  %v137 = icmp slt i32 %merge1, %v1
  br i1 %v137, label %partial.68, label %while.end.1
partial.68:
  %v138 = mul i32 %merge1, 37
  %v139 = add i32 %v3, %v138
  %v140 = mul i32 %v139, 9
  %v141 = add i32 %v140, 11
  %v142 = mul i32 %v139, 7
  %v143 = sub i32 %v142, 5
  %v144 = sub i32 %v141, %v143
  %v145 = sext i32 %v139 to i64
  %v146 = mul i64 %v145, 2454267027
  %v147 = ashr i64 %v146, 34
  %v148 = trunc i64 %v147 to i32
  %v149 = ashr i32 %v139, 31
  %v150 = sub i32 %v148, %v149
  %v151 = add i32 %merge2, %v150
  %v153 = mul i64 %v145, 780903145
  %v154 = ashr i64 %v153, 33
  %v155 = trunc i64 %v154 to i32
  %v157 = sub i32 %v155, %v149
  %v158 = mul i32 %v157, 11
  %v159 = sub i32 %v139, %v158
  %v160 = add i32 %v151, %v159
  %v161 = sdiv i32 %v139, %v5
  %v162 = add i32 %v160, %v161
  %v163 = srem i32 %v139, %v5
  %v164 = add i32 %v162, %v163
  %v165 = mul i32 %v144, 5
  %v166 = add i32 %v165, %v139
  %v167 = add i32 %v164, %v166
  %v168 = mul i32 %v139, 2
  %v169 = sub i32 %v167, %v168
  br label %while.end.1

}
