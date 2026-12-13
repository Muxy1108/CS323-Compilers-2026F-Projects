entry:
  icmp slt i32 0, %arg2
  icmp eq ptr %arg0, %arg1
  br i1 %v4, label %while.body.0, label %while.end.1
while.body.0:
  phi i32 [ 0, %entry ], [ %v20, %partial.16 ]
  sub i32 %arg2, %v19
  icmp sge i32 %v21, 8
  ptrtoint ptr %arg0 to i64
  and i64 %v23, 15
  icmp eq i64 %v24, 0
  ptrtoint ptr %arg1 to i64
  and i64 %v26, 15
  icmp eq i64 %v27, 0
  and i1 %v25, %v28
  ptrtoint ptr %arg0 to i64
  ptrtoint ptr %arg1 to i64
  icmp slt i64 %v30, %v31
  sub i64 %v31, %v30
  sub i64 %v30, %v31
  select i1 %v33, i64 %v34, i64 %v35
  icmp sge i64 %v36, 32
  select i1 %v32, i1 true, i1 %v37
  and i1 %v29, %v38
  and i1 %v22, %v39
  br i1 %v40, label %partial.16, label %partial.17
while.end.1:
  ret i32 0
partial.16:
  getelementptr [64 x i32], ptr %arg1, i32 0, i32 %v19
  getelementptr [64 x i32], ptr %arg0, i32 0, i32 %v19
  load <8 x i32>, ptr %v42, align 16
  mul <8 x i32> %v43, <i32 2, i32 2, i32 2, i32 2, i32 2, i32 2, i32 2, i32 2>
  store <8 x i32> %v44, ptr %v41, align 16
  add i32 %v19, 8
  br label %while.body.0
partial.17:
  phi i32 [ %v19, %while.body.0 ], [ %v52, %partial.18 ]
  icmp slt i32 %v45, %arg2
  br i1 %v47, label %partial.18, label %while.end.1
partial.18:
  getelementptr [64 x i32], ptr %arg1, i32 0, i32 %v45
  getelementptr [64 x i32], ptr %arg0, i32 0, i32 %v45
  load i32, ptr %v49
  mul i32 %v50, 2
  store i32 %v51, ptr %v48
  add i32 %v45, 1
  br label %partial.17
