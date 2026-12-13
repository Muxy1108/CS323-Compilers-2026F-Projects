entry:
  icmp slt i32 0, %arg2
  getelementptr i32, ptr %arg1, i32 %arg2
  br i1 %v4, label %while.body.0, label %while.end.1
while.body.0:
  icmp sge i32 %arg2, 8
  br i1 %v21, label %partial.22, label %partial.23
while.end.1:
  ret i32 0
partial.22:
  ptrtoint ptr %arg0 to i64
  ptrtoint ptr %arg1 to i64
  icmp eq ptr %arg0, %arg1
  icmp slt i64 %v24, %v25
  sub i64 %v25, %v24
  sub i64 %v24, %v25
  select i1 %v27, i64 %v28, i64 %v29
  icmp sge i64 %v30, 32
  select i1 %v26, i1 true, i1 %v31
  br i1 %v32, label %partial.16, label %partial.23
partial.23:
  br label %partial.18
partial.16:
  phi i32 [ 0, %partial.22 ], [ %v20, %partial.16 ]
  getelementptr [64 x i32], ptr %arg1, i32 0, i32 %v19
  getelementptr [64 x i32], ptr %arg0, i32 0, i32 %v19
  load <8 x i32>, ptr %v34, align 4
  mul <8 x i32> %v35, <i32 2, i32 2, i32 2, i32 2, i32 2, i32 2, i32 2, i32 2>
  store <8 x i32> %v36, ptr %v33, align 4
  add i32 %v19, 8
  sub i32 %arg2, %v20
  icmp sge i32 %v37, 8
  br i1 %v38, label %partial.16, label %partial.17
partial.17:
  icmp slt i32 %v20, %arg2
  getelementptr i32, ptr %arg1, i32 %v20
  getelementptr i32, ptr %arg0, i32 %v20
  br i1 %v39, label %partial.18, label %while.end.1
partial.18:
  phi ptr [ %arg0, %partial.23 ], [ %v50, %partial.17 ], [ %v51, %partial.18 ]
  phi ptr [ %arg1, %partial.23 ], [ %v46, %partial.17 ], [ %v47, %partial.18 ]
  phi i32 [ 0, %partial.23 ], [ %v20, %partial.17 ], [ %v45, %partial.18 ]
  load i32, ptr %v42
  mul i32 %v43, 2
  store i32 %v44, ptr %v41
  add i32 %v40, 1
  getelementptr i32, ptr %v41, i32 1
  icmp ne ptr %v47, %v48
  getelementptr i32, ptr %v42, i32 1
  br i1 %v49, label %partial.18, label %while.end.1
