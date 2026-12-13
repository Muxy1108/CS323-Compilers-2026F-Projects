entry:
  call i32 @read()
  call i32 @read()
  icmp slt i32 0, 4
  icmp slt i32 0, 6
  getelementptr [4 x [6 x i32]], ptr @spl.global.matrix, i32 0, i32 0
  getelementptr [6 x i32], ptr %v97, i32 4
  br label %while.body.0
while.body.0:
  phi i32 [ 0, %entry ], [ %v19, %while.end.3 ]
  phi ptr [ %v97, %entry ], [ %v99, %while.end.3 ]
  getelementptr [6 x i32], ptr %v98, i32 0, i32 0
  getelementptr i32, ptr %v92, i32 6
  br label %while.body.2
while.body.2:
  phi i32 [ 0, %while.body.0 ], [ %v15, %while.body.2 ]
  phi ptr [ %v92, %while.body.0 ], [ %v94, %while.body.2 ]
  store i32 0, ptr %v93
  add i32 %merge1, 1
  icmp slt i32 %v15, 6
  getelementptr i32, ptr %v93, i32 1
  icmp ne ptr %v94, %v95
  br i1 %v96, label %while.body.2, label %while.end.3
while.end.3:
  add i32 %merge26, 1
  icmp slt i32 %v19, 4
  getelementptr [6 x i32], ptr %v98, i32 1
  icmp ne ptr %v99, %v100
  br i1 %v101, label %while.body.0, label %while.end.1
while.end.1:
  icmp slt i32 0, %v1
  icmp sge i32 5, 0
  br i1 %v24, label %while.body.4, label %while.end.5
while.body.4:
  phi i32 [ 0, %while.end.1 ], [ %v53, %while.end.7 ]
  ashr i32 %merge4, 31
  and i32 %v27, 3
  add i32 %merge4, %v28
  and i32 %v29, -4
  sub i32 %merge4, %v30
  getelementptr [4 x [6 x i32]], ptr @spl.global.matrix, i32 0, i32 %v31
  getelementptr [4 x [6 x i32]], ptr @spl.global.matrix, i32 0, i32 %v31
  getelementptr [6 x i32], ptr %v36, i32 0, i32 5
  getelementptr [6 x i32], ptr %v40, i32 0, i32 5
  br label %while.body.6
while.body.6:
  phi i32 [ 5, %while.body.4 ], [ %v49, %while.body.6 ]
  phi ptr [ %v102, %while.body.4 ], [ %v104, %while.body.6 ]
  phi ptr [ %v105, %while.body.4 ], [ %v107, %while.body.6 ]
  getelementptr [6 x i32], ptr %v40, i32 0, i32 %merge6
  load i32, ptr %v106
  add i32 %v43, %v3
  add i32 %v45, %merge6
  store i32 %v47, ptr %v103
  sub i32 %merge6, 1
  icmp sge i32 %v49, 0
  getelementptr i32, ptr %v103, i32 -1
  getelementptr i32, ptr %v106, i32 -1
  br i1 %v51, label %while.body.6, label %while.end.7
while.end.7:
  add i32 %merge4, 1
  icmp slt i32 %v53, %v1
  br i1 %v56, label %while.body.4, label %while.end.5
while.end.5:
  icmp slt i32 0, 4
  icmp slt i32 0, 6
  getelementptr [4 x [6 x i32]], ptr @spl.global.matrix, i32 0, i32 0
  getelementptr [6 x i32], ptr %v113, i32 4
  br label %while.body.8
while.body.8:
  phi i32 [ 0, %while.end.5 ], [ %v75, %while.end.11 ]
  phi i32 [ 0, %while.end.5 ], [ %v69, %while.end.11 ]
  phi ptr [ %v113, %while.end.5 ], [ %v115, %while.end.11 ]
  getelementptr [6 x i32], ptr %v114, i32 0, i32 0
  getelementptr i32, ptr %v108, i32 6
  br label %while.body.10
while.body.10:
  phi i32 [ %merge29, %while.body.8 ], [ %v69, %while.body.10 ]
  phi i32 [ 0, %while.body.8 ], [ %v71, %while.body.10 ]
  phi ptr [ %v108, %while.body.8 ], [ %v110, %while.body.10 ]
  load i32, ptr %v109
  add i32 %merge10, %v68
  add i32 %merge12, 1
  icmp slt i32 %v71, 6
  getelementptr i32, ptr %v109, i32 1
  icmp ne ptr %v110, %v111
  br i1 %v112, label %while.body.10, label %while.end.11
while.end.11:
  add i32 %merge28, 1
  icmp slt i32 %v75, 4
  getelementptr [6 x i32], ptr %v114, i32 1
  icmp ne ptr %v115, %v116
  br i1 %v117, label %while.body.8, label %while.end.9
while.end.9:
  call i32 @write(i32 %v69)
  getelementptr [4 x [6 x i32]], ptr @spl.global.matrix, i32 0, i32 0
  getelementptr [6 x i32], ptr %v80, i32 0, i32 0
  load i32, ptr %v81
  call i32 @write(i32 %v82)
  getelementptr [4 x [6 x i32]], ptr @spl.global.matrix, i32 0, i32 3
  getelementptr [6 x i32], ptr %v84, i32 0, i32 5
  load i32, ptr %v85
  call i32 @write(i32 %v86)
  call i32 @spl.fn.stride(i32 6)
  call i32 @write(i32 %v88)
  call i32 @spl.fn.affine_offset(i32 3)
  call i32 @write(i32 %v90)
  ret i32 0
