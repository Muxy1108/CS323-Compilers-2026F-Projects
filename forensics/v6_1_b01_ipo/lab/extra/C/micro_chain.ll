declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)







define i32 @spl.fn.inner(i32 %arg0) {
entry:
  %v2 = lshr i32 %arg0, 31
  %v3 = add i32 %arg0, %v2
  %v4 = and i32 %v3, -2
  %v5 = sub i32 %arg0, %v4
  %v6 = icmp eq i32 %v5, 0
  br i1 %v6, label %if.then.0, label %if.end.1
if.then.0:
  ret i32 1
if.end.1:
  ret i32 3

}

define i32 @spl.fn.outer(i32 %arg0) {
entry:
  %v2 = ashr i32 %arg0, 31
  %v3 = and i32 %v2, 3
  %v4 = add i32 %arg0, %v3
  %v5 = and i32 %v4, -4
  %v6 = sub i32 %arg0, %v5
  %v7 = icmp eq i32 %v6, 0
  br i1 %v7, label %if.then.0, label %if.end.1
if.then.0:
  %v14 = lshr i32 %arg0, 31
  %v15 = add i32 %arg0, %v14
  %v16 = and i32 %v15, -2
  %v17 = sub i32 %arg0, %v16
  %v18 = icmp eq i32 %v17, 0
  br i1 %v18, label %ipo.13.return, label %ipo.13.if.end.1
ipo.13.if.end.1:
  br label %ipo.13.return
ipo.13.return:
  %v9 = phi i32 [ 1, %if.then.0 ], [ 3, %ipo.13.if.end.1 ]
  %v10 = add i32 %v9, 2
  ret i32 %v10
if.end.1:
  %v20 = lshr i32 %arg0, 31
  %v21 = add i32 %arg0, %v20
  %v22 = and i32 %v21, -2
  %v23 = sub i32 %arg0, %v22
  %v24 = icmp eq i32 %v23, 0
  br i1 %v24, label %ipo.19.return, label %ipo.19.if.end.1
ipo.19.if.end.1:
  br label %ipo.19.return
ipo.19.return:
  %v12 = phi i32 [ 1, %if.end.1 ], [ 3, %ipo.19.if.end.1 ]
  ret i32 %v12

}

define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v6 = icmp slt i32 0, %v1
  br i1 %v6, label %while.body.0, label %while.end.1
while.body.0:
  %merge1 = phi i32 [ 0, %entry ], [ %v12, %while.body.0 ]
  %merge0 = phi i32 [ 0, %entry ], [ %v10, %while.body.0 ]
  %v9 = call i32 @spl.fn.outer(i32 %merge1)
  %v10 = add i32 %merge0, %v9
  %v12 = add i32 %merge1, 1
  %v15 = icmp slt i32 %v12, %v1
  br i1 %v15, label %while.body.0, label %while.end.1
while.end.1:
  %merge3 = phi i32 [ 0, %entry ], [ %v10, %while.body.0 ]
  %v17 = call i32 @write(i32 %merge3)
  ret i32 0

}
