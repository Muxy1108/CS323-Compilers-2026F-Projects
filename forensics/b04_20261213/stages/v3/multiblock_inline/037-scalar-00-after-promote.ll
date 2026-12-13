entry:
  call i32 @read()
  icmp slt i32 0, %v1
  br i1 %v6, label %while.body.0, label %while.end.1
while.body.0:
  phi i32 [ 0, %entry ], [ %v12, %while.body.0 ]
  phi i32 [ 0, %entry ], [ %v10, %while.body.0 ]
  call i32 @spl.fn.choose(i32 %merge1)
  add i32 %merge0, %v9
  add i32 %merge1, 1
  icmp slt i32 %v12, %v1
  br i1 %v15, label %while.body.0, label %while.end.1
while.end.1:
  phi i32 [ 0, %entry ], [ %v10, %while.body.0 ]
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
