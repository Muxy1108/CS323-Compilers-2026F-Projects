entry:
  icmp slt i32 0, %arg2
  getelementptr i32, ptr %arg1, i32 %arg2
  br i1 %v4, label %while.body.0, label %while.end.1
while.body.0:
  icmp sge i32 %arg2, 8
  br i1 %v22, label %partial.23, label %partial.24
while.end.1:
  ret i32 0
partial.23:
  ptrtoint ptr %arg0 to i64
  ptrtoint ptr %arg1 to i64
  icmp eq ptr %arg0, %arg1
  icmp slt i64 %v25, %v26
  sub i64 %v26, %v25
  sub i64 %v25, %v26
  select i1 %v28, i64 %v29, i64 %v30
  icmp sge i64 %v31, 32
  select i1 %v27, i1 true, i1 %v32
  br i1 %v33, label %partial.17, label %partial.24
partial.24:
  br label %partial.19
partial.17:
  phi i32 [ 0, %partial.23 ], [ %v21, %partial.17 ]
  getelementptr [4096 x i32], ptr %arg1, i32 0, i32 %v20
  getelementptr [4096 x i32], ptr %arg0, i32 0, i32 %v20
  load <8 x i32>, ptr %v35, align 4
  mul <8 x i32> %v36, <i32 3, i32 3, i32 3, i32 3, i32 3, i32 3, i32 3, i32 3>
  add <8 x i32> %v37, <i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1>
  store <8 x i32> %v38, ptr %v34, align 4
  add i32 %v20, 8
  sub i32 %arg2, %v21
  icmp sge i32 %v39, 8
  br i1 %v40, label %partial.17, label %partial.18
partial.18:
  icmp slt i32 %v21, %arg2
  getelementptr i32, ptr %arg1, i32 %v21
  getelementptr i32, ptr %arg0, i32 %v21
  br i1 %v41, label %partial.19, label %while.end.1
partial.19:
  phi ptr [ %arg0, %partial.24 ], [ %v53, %partial.18 ], [ %v54, %partial.19 ]
  phi ptr [ %arg1, %partial.24 ], [ %v49, %partial.18 ], [ %v50, %partial.19 ]
  phi i32 [ 0, %partial.24 ], [ %v21, %partial.18 ], [ %v48, %partial.19 ]
  load i32, ptr %v44
  mul i32 %v45, 3
  add i32 %v46, 1
  store i32 %v47, ptr %v43
  add i32 %v42, 1
  getelementptr i32, ptr %v43, i32 1
  icmp ne ptr %v50, %v51
  getelementptr i32, ptr %v44, i32 1
  br i1 %v52, label %partial.19, label %while.end.1
