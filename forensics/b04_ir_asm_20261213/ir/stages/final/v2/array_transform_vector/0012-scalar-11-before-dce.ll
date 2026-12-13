entry:
  call i32 @read()
  call i32 @read()
  icmp slt i32 0, 4096
  getelementptr [4096 x i32], ptr @spl.global.source, i32 0, i32 0
  getelementptr i32, ptr %v72, i32 4096
  br label %while.body.0
while.body.0:
  phi i32 [ 0, %entry ], [ %v11, %while.body.0 ]
  phi ptr [ %v72, %entry ], [ %v74, %while.body.0 ]
  store i32 %merge0, ptr %v73
  add i32 %merge0, 1
  icmp slt i32 %v11, 4096
  getelementptr i32, ptr %v73, i64 1
  icmp ne ptr %v74, %v75
  br i1 %v76, label %while.body.0, label %while.end.1
while.end.1:
  icmp slt i32 0, %v1
  icmp slt i32 0, %v3
  br i1 %v17, label %while.body.2, label %while.end.3
while.body.2:
  phi i32 [ 0, %while.end.1 ], [ %v34, %while.end.5 ]
  br i1 %v20, label %while.body.4, label %while.end.5
while.body.4:
  phi i32 [ 0, %while.body.2 ], [ %v47, %partial.43 ]
  sub i32 %v3, %v46
  icmp sge i32 %v48, 8
  ptrtoint ptr @spl.global.source to i64
  and i64 %v50, 15
  icmp eq i64 %v51, 0
  ptrtoint ptr @spl.global.target to i64
  and i64 %v53, 15
  icmp eq i64 %v54, 0
  and i1 %v52, %v55
  and i1 %v49, %v56
  br i1 %v57, label %partial.43, label %partial.44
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
  getelementptr [4096 x i32], ptr @spl.global.target, i32 0, i32 %v46
  getelementptr [4096 x i32], ptr @spl.global.source, i32 0, i32 %v46
  load <8 x i32>, ptr %v59, align 16
  mul <8 x i32> %v60, <i32 3, i32 3, i32 3, i32 3, i32 3, i32 3, i32 3, i32 3>
  add <8 x i32> %v61, <i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1>
  store <8 x i32> %v62, ptr %v58, align 16
  add i32 %v46, 8
  br label %while.body.4
partial.44:
  phi i32 [ %v46, %while.body.4 ], [ %v71, %partial.45 ]
  icmp slt i32 %v63, %v3
  br i1 %v65, label %partial.45, label %while.end.5
partial.45:
  getelementptr [4096 x i32], ptr @spl.global.target, i32 0, i32 %v63
  getelementptr [4096 x i32], ptr @spl.global.source, i32 0, i32 %v63
  load i32, ptr %v67
  mul i32 %v68, 3
  add i32 %v69, 1
  store i32 %v70, ptr %v66
  add i32 %v63, 1
  br label %partial.44
