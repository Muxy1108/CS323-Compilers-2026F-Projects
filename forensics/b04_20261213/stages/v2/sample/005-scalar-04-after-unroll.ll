entry:
  call i32 @read()
  call i32 @read()
  icmp slt i32 0, %v1
  br i1 %v8, label %while.body.0, label %while.end.1
while.body.0:
  phi i32 [ %v3, %entry ], [ %v95, %partial.47 ]
  phi i32 [ 0, %entry ], [ %v105, %partial.47 ]
  phi i32 [ 0, %entry ], [ %v104, %partial.47 ]
  add i32 %merge1, 1
  icmp slt i32 %v106, %v1
  br i1 %v107, label %partial.47, label %partial.48
while.end.1:
  phi i32 [ 0, %entry ], [ %merge2, %partial.48 ], [ %v135, %partial.49 ]
  call i32 @write(i32 %merge4)
  ret i32 0
partial.47:
  mul i32 %merge0, 17
  sext i32 %merge1 to i64
  mul i64 %v51, 354224107
  ashr i64 %v52, 35
  trunc i64 %v53 to i32
  ashr i32 %merge1, 31
  sub i32 %v54, %v55
  mul i32 %v56, 97
  sub i32 %merge1, %v57
  add i32 %v50, %v58
  sext i32 %v59 to i64
  mul i64 %v60, 175916583
  ashr i64 %v61, 44
  trunc i64 %v62 to i32
  ashr i32 %v59, 31
  sub i32 %v63, %v64
  mul i32 %v65, 100003
  sub i32 %v59, %v66
  add i32 %merge2, %v67
  sext i32 %v68 to i64
  mul i64 %v69, 175916583
  ashr i64 %v70, 44
  trunc i64 %v71 to i32
  ashr i32 %v68, 31
  sub i32 %v72, %v73
  mul i32 %v74, 100003
  sub i32 %v68, %v75
  add i32 %merge1, 1
  mul i32 %v67, 17
  sext i32 %v77 to i64
  mul i64 %v79, 354224107
  ashr i64 %v80, 35
  trunc i64 %v81 to i32
  ashr i32 %v77, 31
  sub i32 %v82, %v83
  mul i32 %v84, 97
  sub i32 %v77, %v85
  add i32 %v78, %v86
  sext i32 %v87 to i64
  mul i64 %v88, 175916583
  ashr i64 %v89, 44
  trunc i64 %v90 to i32
  ashr i32 %v87, 31
  sub i32 %v91, %v92
  mul i32 %v93, 100003
  sub i32 %v87, %v94
  add i32 %v76, %v95
  sext i32 %v96 to i64
  mul i64 %v97, 175916583
  ashr i64 %v98, 44
  trunc i64 %v99 to i32
  ashr i32 %v96, 31
  sub i32 %v100, %v101
  mul i32 %v102, 100003
  sub i32 %v96, %v103
  add i32 %v77, 1
  br label %while.body.0
partial.48:
  icmp slt i32 %merge1, %v1
  br i1 %v108, label %partial.49, label %while.end.1
partial.49:
  mul i32 %merge0, 17
  sext i32 %merge1 to i64
  mul i64 %v110, 354224107
  ashr i64 %v111, 35
  trunc i64 %v112 to i32
  ashr i32 %merge1, 31
  sub i32 %v113, %v114
  mul i32 %v115, 97
  sub i32 %merge1, %v116
  add i32 %v109, %v117
  sext i32 %v118 to i64
  mul i64 %v119, 175916583
  ashr i64 %v120, 44
  trunc i64 %v121 to i32
  ashr i32 %v118, 31
  sub i32 %v122, %v123
  mul i32 %v124, 100003
  sub i32 %v118, %v125
  add i32 %merge2, %v126
  sext i32 %v127 to i64
  mul i64 %v128, 175916583
  ashr i64 %v129, 44
  trunc i64 %v130 to i32
  ashr i32 %v127, 31
  sub i32 %v131, %v132
  mul i32 %v133, 100003
  sub i32 %v127, %v134
  add i32 %merge1, 1
  br label %while.end.1
