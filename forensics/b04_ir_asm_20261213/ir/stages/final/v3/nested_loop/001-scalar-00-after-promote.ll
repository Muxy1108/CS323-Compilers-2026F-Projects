entry:
  call i32 @read()
  call i32 @read()
  call i32 @read()
  icmp slt i32 0, 16
  br i1 %v8, label %while.body.0, label %while.end.1
while.body.0:
  phi i32 [ 0, %entry ], [ %v27, %while.end.3 ]
  icmp slt i32 0, 32
  br i1 %v11, label %while.body.2, label %while.end.3
while.body.2:
  phi i32 [ 0, %while.body.0 ], [ %v23, %while.body.2 ]
  getelementptr [16 x [32 x i32]], ptr @spl.global.data, i32 0, i32 %merge27
  getelementptr [32 x i32], ptr %v13, i32 0, i32 %merge1
  add i32 %v5, %merge27
  mul i32 %merge1, 3
  add i32 %v18, %v20
  store i32 %v21, ptr %v15
  add i32 %merge1, 1
  icmp slt i32 %v23, 32
  br i1 %v25, label %while.body.2, label %while.end.3
while.end.3:
  add i32 %merge27, 1
  icmp slt i32 %v27, 16
  br i1 %v29, label %while.body.0, label %while.end.1
while.end.1:
  icmp slt i32 0, %v1
  br i1 %v34, label %while.body.4, label %while.end.5
while.body.4:
  phi i32 [ 0, %while.end.1 ], [ %v79, %while.end.7 ]
  phi i32 [ 0, %while.end.1 ], [ %merge30, %while.end.7 ]
  ashr i32 %merge5, 31
  and i32 %v37, 15
  add i32 %merge5, %v38
  and i32 %v39, -16
  sub i32 %merge5, %v40
  add i32 %v41, 3
  ashr i32 %v44, 31
  and i32 %v45, 15
  add i32 %v44, %v46
  and i32 %v47, -16
  sub i32 %v44, %v48
  icmp slt i32 0, %v3
  br i1 %v53, label %while.body.6, label %while.end.7
while.body.6:
  phi i32 [ %merge29, %while.body.4 ], [ %v72, %while.body.6 ]
  phi i32 [ 0, %while.body.4 ], [ %v74, %while.body.6 ]
  getelementptr [16 x [32 x i32]], ptr @spl.global.data, i32 0, i32 %v41
  getelementptr [32 x i32], ptr %v56, i32 0, i32 %merge8
  load i32, ptr %v58
  getelementptr [16 x [32 x i32]], ptr @spl.global.data, i32 0, i32 %v49
  getelementptr [32 x i32], ptr %v62, i32 0, i32 %merge8
  load i32, ptr %v64
  add i32 %merge10, %v59
  add i32 %v68, %v65
  add i32 %v70, %v59
  add i32 %merge8, 1
  icmp slt i32 %v74, %v3
  br i1 %v77, label %while.body.6, label %while.end.7
while.end.7:
  phi i32 [ %merge29, %while.body.4 ], [ %v72, %while.body.6 ]
  add i32 %merge5, 1
  icmp slt i32 %v79, %v1
  br i1 %v82, label %while.body.4, label %while.end.5
while.end.5:
  phi i32 [ 0, %while.end.1 ], [ %merge30, %while.end.7 ]
  call i32 @write(i32 %merge14)
  getelementptr [16 x [32 x i32]], ptr @spl.global.data, i32 0, i32 3
  getelementptr [32 x i32], ptr %v85, i32 0, i32 0
  load i32, ptr %v86
  call i32 @write(i32 %v87)
  getelementptr [16 x [32 x i32]], ptr @spl.global.data, i32 0, i32 7
  getelementptr [32 x i32], ptr %v89, i32 0, i32 31
  load i32, ptr %v90
  call i32 @write(i32 %v91)
  ret i32 0
