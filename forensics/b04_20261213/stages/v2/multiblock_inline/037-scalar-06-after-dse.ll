entry:
  call i32 @read()
  icmp slt i32 0, %v1
  br i1 %v6, label %while.body.0, label %while.end.1
while.body.0:
  phi i32 [ 0, %entry ], [ %v34, %partial.26 ]
  phi i32 [ 0, %entry ], [ %v33, %partial.26 ]
  add i32 %merge1, 1
  icmp slt i32 %v35, %v1
  br i1 %v36, label %partial.26, label %partial.27
while.end.1:
  phi i32 [ 0, %entry ], [ %merge0, %partial.27 ], [ %v39, %partial.28 ]
  icmp sgt i32 %v1, 0
  br i1 %v17, label %if.then.2, label %if.end.3
if.then.2:
  call i32 @spl.fn.observe(i32 %v1)
  add i32 %merge7, %v20
  br label %if.end.3
if.end.3:
  phi i32 [ %merge7, %while.end.1 ], [ %v21, %if.then.2 ]
  call i32 @write(i32 %merge6)
  load i32, ptr @spl.global.hits
  call i32 @write(i32 %v24)
  ret i32 0
partial.26:
  call i32 @spl.fn.choose(i32 %merge1)
  add i32 %merge0, %v29
  add i32 %merge1, 1
  call i32 @spl.fn.choose(i32 %v31)
  add i32 %v30, %v32
  add i32 %v31, 1
  br label %while.body.0
partial.27:
  icmp slt i32 %merge1, %v1
  br i1 %v37, label %partial.28, label %while.end.1
partial.28:
  call i32 @spl.fn.choose(i32 %merge1)
  add i32 %merge0, %v38
  add i32 %merge1, 1
  br label %while.end.1
