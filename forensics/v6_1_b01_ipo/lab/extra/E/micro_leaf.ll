declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)





define i32 @spl.fn.score(i32 %arg0) {
entry:
  %v2 = lshr i32 %arg0, 31
  %v3 = add i32 %arg0, %v2
  %v4 = and i32 %v3, -2
  %v5 = sub i32 %arg0, %v4
  %v6 = icmp eq i32 %v5, 0
  br i1 %v6, label %if.then.0, label %if.end.1
if.then.0:
  ret i32 7
if.end.1:
  ret i32 2

}

define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v6 = icmp slt i32 0, %v1
  br i1 %v6, label %while.body.0, label %while.end.1
while.body.0:
  %merge1 = phi i32 [ 0, %entry ], [ %v12, %ipo.18.return ]
  %merge0 = phi i32 [ 0, %entry ], [ %v10, %ipo.18.return ]
  %v19 = lshr i32 %merge1, 31
  %v20 = add i32 %merge1, %v19
  %v21 = and i32 %v20, -2
  %v22 = sub i32 %merge1, %v21
  %v23 = icmp eq i32 %v22, 0
  br i1 %v23, label %ipo.18.return, label %ipo.18.if.end.1
ipo.18.if.end.1:
  br label %ipo.18.return
ipo.18.return:
  %v9 = phi i32 [ 7, %while.body.0 ], [ 2, %ipo.18.if.end.1 ]
  %v10 = add i32 %merge0, %v9
  %v12 = add i32 %merge1, 1
  %v15 = icmp slt i32 %v12, %v1
  br i1 %v15, label %while.body.0, label %while.end.1
while.end.1:
  %merge3 = phi i32 [ 0, %entry ], [ %v10, %ipo.18.return ]
  %v17 = call i32 @write(i32 %merge3)
  ret i32 0

}
