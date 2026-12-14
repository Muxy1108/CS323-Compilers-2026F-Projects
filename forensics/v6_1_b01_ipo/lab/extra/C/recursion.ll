declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)









define i32 @spl.fn.step(i32 %arg0) {
entry:
  %v2 = icmp slt i32 %arg0, 4
  br i1 %v2, label %if.then.0, label %if.end.1
if.then.0:
  ret i32 1
if.end.1:
  ret i32 2

}

define i32 @spl.fn.recurse(i32 %arg0) {
entry:
  %v2 = icmp eq i32 %arg0, 0
  br i1 %v2, label %if.then.0, label %if.end.1
if.then.0:
  ret i32 1
if.end.1:
  %v10 = icmp slt i32 %arg0, 4
  br i1 %v10, label %ipo.9.return, label %ipo.9.if.end.1
ipo.9.if.end.1:
  br label %ipo.9.return
ipo.9.return:
  %v4 = phi i32 [ 1, %if.end.1 ], [ 2, %ipo.9.if.end.1 ]
  %v6 = sub i32 %arg0, 1
  %v7 = call i32 @spl.fn.recurse(i32 %v6)
  %v8 = add i32 %v4, %v7
  ret i32 %v8

}

define i32 @spl.fn.tail(i32 %arg0, i32 %arg1, i32 %arg2) {
entry:
  br label %tail.loop
tail.loop:
  %v13 = phi i32 [ %arg0, %entry ], [ %v9, %if.end.1 ]
  %v14 = phi i32 [ %arg1, %entry ], [ %v15, %if.end.1 ]
  %v15 = phi i32 [ %arg2, %entry ], [ %v14, %if.end.1 ]
  %v4 = icmp eq i32 %v13, 0
  br i1 %v4, label %if.then.0, label %if.end.1
if.then.0:
  %v7 = sub i32 %v14, %v15
  ret i32 %v7
if.end.1:
  %v9 = sub i32 %v13, 1
  br label %tail.loop

}

define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v3 = call i32 @spl.fn.recurse(i32 %v1)
  %v4 = call i32 @write(i32 %v3)
  %v6 = call i32 @spl.fn.tail(i32 %v1, i32 3, i32 7)
  %v7 = call i32 @write(i32 %v6)
  ret i32 0

}
