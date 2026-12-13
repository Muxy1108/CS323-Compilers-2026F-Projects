entry:
  call i32 @read()
  call i32 @read()
  icmp slt i32 0, 4096
  getelementptr [4096 x i32], ptr @spl.global.data, i32 0, i32 0
  getelementptr i32, ptr %v84, i32 4096
  br label %while.body.0
while.body.0:
  phi i32 [ 0, %entry ], [ %v11, %while.body.0 ]
  phi ptr [ %v84, %entry ], [ %v86, %while.body.0 ]
  store i32 %merge0, ptr %v85
  add i32 %merge0, 1
  icmp slt i32 %v11, 4096
  getelementptr i32, ptr %v85, i64 1
  icmp ne ptr %v86, %v87
  br i1 %v88, label %while.body.0, label %while.end.1
while.end.1:
  icmp slt i32 0, %v1
  icmp slt i32 0, %v3
  br i1 %v18, label %while.body.2, label %while.end.3
while.body.2:
  phi i32 [ 0, %while.end.1 ], [ %v35, %while.end.5 ]
  phi i32 [ 0, %while.end.1 ], [ %merge18, %while.end.5 ]
  br i1 %v22, label %while.body.4, label %while.end.5
while.body.4:
  phi <8 x i32> [ <i32 0, i32 0, i32 0, i32 0, i32 0, i32 0, i32 0, i32 0>, %while.body.2 ], [ %v47, %partial.41 ]
  phi i32 [ 0, %while.body.2 ], [ %v48, %partial.41 ]
  sub i32 %v3, %v46
  icmp sge i32 %v49, 8
  ptrtoint ptr @spl.global.data to i64
  and i64 %v51, 15
  icmp eq i64 %v52, 0
  and i1 %v50, %v53
  br i1 %v54, label %partial.41, label %partial.42
while.end.5:
  phi i32 [ %merge17, %while.body.2 ], [ %v58, %partial.43 ]
  add i32 %merge15, 1
  icmp slt i32 %v35, %v1
  br i1 %v38, label %while.body.2, label %while.end.3
while.end.3:
  phi i32 [ 0, %while.end.1 ], [ %merge18, %while.end.5 ]
  call i32 @write(i32 %merge8)
  ret i32 0
partial.41:
  getelementptr [4096 x i32], ptr @spl.global.data, i32 0, i32 %v46
  load <8 x i32>, ptr %v55, align 16
  mul <8 x i32> %v56, <i32 3, i32 3, i32 3, i32 3, i32 3, i32 3, i32 3, i32 3>
  add <8 x i32> %v45, %v57
  add i32 %v46, 8
  br label %while.body.4
partial.42:
  extractelement <8 x i32> %v45, i32 0
  add i32 %merge17, %v60
  extractelement <8 x i32> %v45, i32 1
  add i32 %v61, %v62
  extractelement <8 x i32> %v45, i32 2
  add i32 %v63, %v64
  extractelement <8 x i32> %v45, i32 3
  add i32 %v65, %v66
  extractelement <8 x i32> %v45, i32 4
  add i32 %v67, %v68
  extractelement <8 x i32> %v45, i32 5
  add i32 %v69, %v70
  extractelement <8 x i32> %v45, i32 6
  add i32 %v71, %v72
  extractelement <8 x i32> %v45, i32 7
  add i32 %v73, %v74
  br label %partial.43
partial.43:
  phi i32 [ %v75, %partial.42 ], [ %v82, %partial.44 ]
  phi i32 [ %v46, %partial.42 ], [ %v83, %partial.44 ]
  icmp slt i32 %v59, %v3
  br i1 %v78, label %partial.44, label %while.end.5
partial.44:
  getelementptr [4096 x i32], ptr @spl.global.data, i32 0, i32 %v59
  load i32, ptr %v79
  mul i32 %v80, 3
  add i32 %v58, %v81
  add i32 %v59, 1
  br label %partial.43
