entry:
  %v1 = alloca [2 x i32]
  %v2 = getelementptr [2 x i32], ptr %v1, i32 0, i32 0
  store i32 9, ptr %v2
  %v3 = getelementptr [2 x i32], ptr %v1, i32 0, i32 1
  store i32 3, ptr %v3
  %v8 = icmp slt i32 0, %arg0
  br i1 %v8, label %while.body.0, label %while.end.1
while.body.0:
  %v34 = phi i32 [ 0, %entry ], [ %v41, %block.inner.32 ]
  %v35 = phi i32 [ 0, %entry ], [ %v36, %block.inner.32 ]
  %v39 = add i32 %v34, 4
  %v40 = icmp slt i32 %v39, %arg0
  %v41 = select i1 %v40, i32 %v39, i32 %arg0
  %v42 = icmp slt i32 %v34, %arg0
  br i1 %v42, label %block.inner.32, label %while.end.1
while.end.1:
  %merge3 = phi i32 [ 0, %entry ], [ %v35, %while.body.0 ]
  ret i32 %merge3
block.inner.32:
  %v37 = phi i32 [ %v34, %while.body.0 ], [ %v60, %block.body.33 ]
  %v36 = phi i32 [ %v35, %while.body.0 ], [ %v59, %block.body.33 ]
  %v44 = icmp slt i32 %v37, %v41
  br i1 %v44, label %block.body.33, label %while.body.0
block.body.33:
  %v45 = lshr i32 %v37, 31
  %v46 = add i32 %v37, %v45
  %v47 = and i32 %v46, -2
  %v48 = sub i32 %v37, %v47
  %v49 = getelementptr [2 x i32], ptr %v1, i32 0, i32 %v48
  %v55 = load i32, ptr %v49
  %v56 = add i32 %v55, 1
  store i32 %v56, ptr %v49
  %v58 = load i32, ptr %v2
  %v59 = add i32 %v36, %v58
  %v60 = add i32 %v37, 1
  br label %block.inner.32
