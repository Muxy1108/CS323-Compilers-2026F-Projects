entry:
  icmp slt i32 0, %arg2
  br i1 %v4, label %while.body.0, label %while.end.1
while.body.0:
  phi i32 [ 0, %entry ], [ %v21, %partial.17 ]
  sub i32 %arg2, %v20
  icmp sge i32 %v22, 8
  ptrtoint ptr %arg0 to i64
  and i64 %v24, 15
  icmp eq i64 %v25, 0
  ptrtoint ptr %arg1 to i64
  and i64 %v27, 15
  icmp eq i64 %v28, 0
  and i1 %v26, %v29
  ptrtoint ptr %arg0 to i64
  ptrtoint ptr %arg1 to i64
  icmp eq ptr %arg0, %arg1
  icmp slt i64 %v31, %v32
  sub i64 %v32, %v31
  sub i64 %v31, %v32
  select i1 %v34, i64 %v35, i64 %v36
  icmp sge i64 %v37, 32
  select i1 %v33, i1 true, i1 %v38
  and i1 %v30, %v39
  and i1 %v23, %v40
  br i1 %v41, label %partial.17, label %partial.18
while.end.1:
  ret i32 0
partial.17:
  getelementptr [4096 x i32], ptr %arg1, i32 0, i32 %v20
  getelementptr [4096 x i32], ptr %arg0, i32 0, i32 %v20
  load <8 x i32>, ptr %v43, align 16
  mul <8 x i32> %v44, <i32 3, i32 3, i32 3, i32 3, i32 3, i32 3, i32 3, i32 3>
  add <8 x i32> %v45, <i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1>
  store <8 x i32> %v46, ptr %v42, align 16
  add i32 %v20, 8
  br label %while.body.0
partial.18:
  phi i32 [ %v20, %while.body.0 ], [ %v55, %partial.19 ]
  icmp slt i32 %v47, %arg2
  br i1 %v49, label %partial.19, label %while.end.1
partial.19:
  getelementptr [4096 x i32], ptr %arg1, i32 0, i32 %v47
  getelementptr [4096 x i32], ptr %arg0, i32 0, i32 %v47
  load i32, ptr %v51
  mul i32 %v52, 3
  add i32 %v53, 1
  store i32 %v54, ptr %v50
  add i32 %v47, 1
  br label %partial.18
