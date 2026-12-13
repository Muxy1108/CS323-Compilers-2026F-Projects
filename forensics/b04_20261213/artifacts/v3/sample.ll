declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)



define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v3 = call i32 @read()
  %v8 = icmp slt i32 0, %v1
  br i1 %v8, label %while.body.0, label %while.end.1
while.body.0:
  %merge0 = phi i32 [ %v3, %entry ], [ %v95, %partial.47 ]
  %merge1 = phi i32 [ 0, %entry ], [ %v105, %partial.47 ]
  %merge2 = phi i32 [ 0, %entry ], [ %v104, %partial.47 ]
  %v106 = add i32 %merge1, 1
  %v107 = icmp slt i32 %v106, %v1
  br i1 %v107, label %partial.47, label %partial.48
while.end.1:
  %merge4 = phi i32 [ 0, %entry ], [ %merge2, %partial.48 ], [ %v135, %partial.49 ]
  %v46 = call i32 @write(i32 %merge4)
  ret i32 0
partial.47:
  %v50 = mul i32 %merge0, 17
  %v51 = sext i32 %merge1 to i64
  %v52 = mul i64 %v51, 354224107
  %v53 = ashr i64 %v52, 35
  %v54 = trunc i64 %v53 to i32
  %v55 = ashr i32 %merge1, 31
  %v56 = sub i32 %v54, %v55
  %v57 = mul i32 %v56, 97
  %v58 = sub i32 %merge1, %v57
  %v59 = add i32 %v50, %v58
  %v60 = sext i32 %v59 to i64
  %v61 = mul i64 %v60, 175916583
  %v62 = ashr i64 %v61, 44
  %v63 = trunc i64 %v62 to i32
  %v64 = ashr i32 %v59, 31
  %v65 = sub i32 %v63, %v64
  %v66 = mul i32 %v65, 100003
  %v67 = sub i32 %v59, %v66
  %v68 = add i32 %merge2, %v67
  %v69 = sext i32 %v68 to i64
  %v70 = mul i64 %v69, 175916583
  %v71 = ashr i64 %v70, 44
  %v72 = trunc i64 %v71 to i32
  %v73 = ashr i32 %v68, 31
  %v74 = sub i32 %v72, %v73
  %v75 = mul i32 %v74, 100003
  %v76 = sub i32 %v68, %v75
  %v78 = mul i32 %v67, 17
  %v79 = sext i32 %v106 to i64
  %v80 = mul i64 %v79, 354224107
  %v81 = ashr i64 %v80, 35
  %v82 = trunc i64 %v81 to i32
  %v83 = ashr i32 %v106, 31
  %v84 = sub i32 %v82, %v83
  %v85 = mul i32 %v84, 97
  %v86 = sub i32 %v106, %v85
  %v87 = add i32 %v78, %v86
  %v88 = sext i32 %v87 to i64
  %v89 = mul i64 %v88, 175916583
  %v90 = ashr i64 %v89, 44
  %v91 = trunc i64 %v90 to i32
  %v92 = ashr i32 %v87, 31
  %v93 = sub i32 %v91, %v92
  %v94 = mul i32 %v93, 100003
  %v95 = sub i32 %v87, %v94
  %v96 = add i32 %v76, %v95
  %v97 = sext i32 %v96 to i64
  %v98 = mul i64 %v97, 175916583
  %v99 = ashr i64 %v98, 44
  %v100 = trunc i64 %v99 to i32
  %v101 = ashr i32 %v96, 31
  %v102 = sub i32 %v100, %v101
  %v103 = mul i32 %v102, 100003
  %v104 = sub i32 %v96, %v103
  %v105 = add i32 %v106, 1
  br label %while.body.0
partial.48:
  %v108 = icmp slt i32 %merge1, %v1
  br i1 %v108, label %partial.49, label %while.end.1
partial.49:
  %v109 = mul i32 %merge0, 17
  %v110 = sext i32 %merge1 to i64
  %v111 = mul i64 %v110, 354224107
  %v112 = ashr i64 %v111, 35
  %v113 = trunc i64 %v112 to i32
  %v114 = ashr i32 %merge1, 31
  %v115 = sub i32 %v113, %v114
  %v116 = mul i32 %v115, 97
  %v117 = sub i32 %merge1, %v116
  %v118 = add i32 %v109, %v117
  %v119 = sext i32 %v118 to i64
  %v120 = mul i64 %v119, 175916583
  %v121 = ashr i64 %v120, 44
  %v122 = trunc i64 %v121 to i32
  %v123 = ashr i32 %v118, 31
  %v124 = sub i32 %v122, %v123
  %v125 = mul i32 %v124, 100003
  %v126 = sub i32 %v118, %v125
  %v127 = add i32 %merge2, %v126
  %v128 = sext i32 %v127 to i64
  %v129 = mul i64 %v128, 175916583
  %v130 = ashr i64 %v129, 44
  %v131 = trunc i64 %v130 to i32
  %v132 = ashr i32 %v127, 31
  %v133 = sub i32 %v131, %v132
  %v134 = mul i32 %v133, 100003
  %v135 = sub i32 %v127, %v134
  br label %while.end.1

}
