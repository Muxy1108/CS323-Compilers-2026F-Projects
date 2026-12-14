declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)





define i32 @spl.fn.tick(i32 %arg0) {
entry:
  %v2 = call i32 @write(i32 %arg0)
  ret i32 %arg0

}

define i32 @main0() {
entry:
  %v2 = alloca i32
  %v1 = call i32 @read()
  store i32 0, ptr %v2
  %v4 = icmp ne i32 %v1, 0
  br i1 %v4, label %while.body.0, label %while.end.1
while.body.0:
  %merge9 = phi i32 [ %v1, %entry ], [ %v25, %while.end.3 ]
  br label %while.body.2
while.body.2:
  %merge0 = phi i32 [ 3, %while.body.0 ], [ %v21, %if.end.5 ]
  %v9 = icmp eq i32 %merge0, 2
  br i1 %v9, label %logic.rhs.7, label %if.else.6
logic.rhs.7:
  %v11 = icmp sgt i32 %merge9, 1
  br i1 %v11, label %if.then.4, label %if.else.6
if.then.4:
  %v13 = call i32 @spl.fn.tick(i32 %merge9)
  %v16 = add i32 %merge9, %merge9
  store i32 %v16, ptr %v2
  br label %if.end.5
if.else.6:
  %v17 = load i32, ptr %v2
  %v19 = add i32 %v17, %merge0
  store i32 %v19, ptr %v2
  br label %if.end.5
if.end.5:
  %v21 = sub i32 %merge0, 1
  %v23 = icmp sgt i32 %v21, 0
  br i1 %v23, label %while.body.2, label %while.end.3
while.end.3:
  %v25 = sub i32 %merge9, 1
  %v27 = icmp ne i32 %v25, 0
  br i1 %v27, label %while.body.0, label %while.end.1
while.end.1:
  %v28 = load i32, ptr %v2
  %v29 = call i32 @write(i32 %v28)
  ret i32 0

}
