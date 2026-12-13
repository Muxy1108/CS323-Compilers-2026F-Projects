entry:
  call i32 @read()
  icmp slt i32 0, %v1
  getelementptr [8 x [8 x i32]], ptr @spl.global.matrix, i32 0, i32 0
  add i32 0, 1
  getelementptr [8 x [8 x i32]], ptr @spl.global.matrix, i32 0, i32 2
  add i32 2, 1
  getelementptr [8 x [8 x i32]], ptr @spl.global.matrix, i32 0, i32 4
  add i32 4, 1
  getelementptr [8 x i32], ptr %v43, i32 0, i32 1
  getelementptr [8 x i32], ptr %v48, i32 0, i32 3
  getelementptr [8 x i32], ptr %v53, i32 0, i32 5
  br i1 %v6, label %while.body.0, label %while.end.1
while.body.0:
  phi i32 [ 0, %entry ], [ %v91, %partial.75 ]
  phi i32 [ 0, %entry ], [ %v90, %partial.75 ]
  add i32 %merge11, 1
  icmp slt i32 %v92, %v1
  br i1 %v93, label %partial.75, label %partial.76
while.end.1:
  phi i32 [ 0, %entry ], [ %merge16, %partial.76 ], [ %v100, %partial.77 ]
  call i32 @write(i32 %merge6)
  ret i32 0
partial.75:
  add i32 %merge11, 0
  store i32 %v78, ptr %v45
  add i32 %merge11, 2
  store i32 %v79, ptr %v50
  add i32 %merge11, 4
  store i32 %v80, ptr %v55
  add i32 %merge16, %v80
  add i32 %v81, %v79
  add i32 %v82, %v78
  add i32 %merge11, 1
  add i32 %v84, 0
  store i32 %v85, ptr %v45
  add i32 %v84, 2
  store i32 %v86, ptr %v50
  add i32 %v84, 4
  store i32 %v87, ptr %v55
  add i32 %v83, %v87
  add i32 %v88, %v86
  add i32 %v89, %v85
  add i32 %v84, 1
  br label %while.body.0
partial.76:
  icmp slt i32 %merge11, %v1
  br i1 %v94, label %partial.77, label %while.end.1
partial.77:
  add i32 %merge11, 0
  store i32 %v95, ptr %v45
  add i32 %merge11, 2
  store i32 %v96, ptr %v50
  add i32 %merge11, 4
  store i32 %v97, ptr %v55
  add i32 %merge16, %v97
  add i32 %v98, %v96
  add i32 %v99, %v95
  add i32 %merge11, 1
  br label %while.end.1
