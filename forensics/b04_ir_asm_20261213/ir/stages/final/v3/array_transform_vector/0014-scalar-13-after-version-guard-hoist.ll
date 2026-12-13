entry:
  call i32 @read()
  call i32 @read()
  icmp slt i32 0, 4096
  getelementptr [4096 x i32], ptr @spl.global.source, i32 0, i32 0
  getelementptr i32, ptr %v70, i32 4096
  br label %while.body.0
while.body.0:
  phi i32 [ 0, %entry ], [ %v11, %while.body.0 ]
  phi ptr [ %v70, %entry ], [ %v72, %while.body.0 ]
  store i32 %merge0, ptr %v71
  add i32 %merge0, 1
  icmp slt i32 %v11, 4096
  getelementptr i32, ptr %v71, i64 1
  icmp ne ptr %v72, %v73
  br i1 %v74, label %while.body.0, label %while.end.1
while.end.1:
  icmp slt i32 0, %v1
  icmp slt i32 0, %v3
  getelementptr i32, ptr @spl.global.target, i32 %v3
  br i1 %v17, label %while.body.2, label %while.end.3
while.body.2:
  phi i32 [ 0, %while.end.1 ], [ %v34, %while.end.5 ]
  br i1 %v20, label %while.body.4, label %while.end.5
while.body.4:
  icmp sge i32 %v3, 8
  br i1 %v48, label %partial.43, label %partial.45
while.end.5:
  add i32 %merge14, 1
  icmp slt i32 %v34, %v1
  br i1 %v37, label %while.body.2, label %while.end.3
while.end.3:
  sub i32 %v3, 1
  getelementptr [4096 x i32], ptr @spl.global.target, i32 0, i32 %v39
  load i32, ptr %v40
  call i32 @write(i32 %v41)
  ret i32 0
partial.43:
  phi i32 [ 0, %while.body.4 ], [ %v47, %partial.43 ]
  getelementptr [4096 x i32], ptr @spl.global.target, i32 0, i32 %v46
  getelementptr [4096 x i32], ptr @spl.global.source, i32 0, i32 %v46
  load <8 x i32>, ptr %v50, align 4
  mul <8 x i32> %v51, <i32 3, i32 3, i32 3, i32 3, i32 3, i32 3, i32 3, i32 3>
  add <8 x i32> %v52, <i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1>
  store <8 x i32> %v53, ptr %v49, align 4
  add i32 %v46, 8
  sub i32 %v3, %v47
  icmp sge i32 %v54, 8
  br i1 %v55, label %partial.43, label %partial.44
partial.44:
  icmp slt i32 %v47, %v3
  getelementptr i32, ptr @spl.global.target, i32 %v47
  getelementptr i32, ptr @spl.global.source, i32 %v47
  br i1 %v56, label %partial.45, label %while.end.5
partial.45:
  phi ptr [ @spl.global.source, %while.body.4 ], [ %v68, %partial.44 ], [ %v69, %partial.45 ]
  phi ptr [ @spl.global.target, %while.body.4 ], [ %v64, %partial.44 ], [ %v65, %partial.45 ]
  phi i32 [ 0, %while.body.4 ], [ %v47, %partial.44 ], [ %v63, %partial.45 ]
  load i32, ptr %v59
  mul i32 %v60, 3
  add i32 %v61, 1
  store i32 %v62, ptr %v58
  add i32 %v57, 1
  getelementptr i32, ptr %v58, i32 1
  icmp ne ptr %v65, %v66
  getelementptr i32, ptr %v59, i32 1
  br i1 %v67, label %partial.45, label %while.end.5
