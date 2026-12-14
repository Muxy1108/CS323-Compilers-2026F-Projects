declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)





define i32 @spl.fn.delta(i32 %arg0, i32 %arg1) {
entry:
  %v4 = lshr i32 %arg0, 31
  %v5 = add i32 %arg0, %v4
  %v6 = and i32 %v5, -2
  %v7 = sub i32 %arg0, %v6
  %v8 = icmp eq i32 %v7, 0
  br i1 %v8, label %if.then.0, label %if.else.2
if.then.0:
  %v10 = add i32 %arg1, 3
  br label %if.end.1
if.else.2:
  %v12 = sub i32 %arg1, 1
  br label %if.end.1
if.end.1:
  %merge2 = phi i32 [ %v10, %if.then.0 ], [ %v12, %if.else.2 ]
  %v15 = add i32 %merge2, %arg0
  ret i32 %v15

}

define i32 @main0() {
entry:
  %v2 = call i32 @read()
  %v4 = call i32 @read()
  %v7 = icmp slt i32 0, %v4
  br i1 %v7, label %while.body.0, label %while.end.1
while.body.0:
  %merge0 = phi i32 [ 0, %entry ], [ %v12, %ipo.20.if.end.1 ]
  %merge1 = phi i32 [ %v2, %entry ], [ %v29, %ipo.20.if.end.1 ]
  %v21 = lshr i32 %merge0, 31
  %v22 = add i32 %merge0, %v21
  %v23 = and i32 %v22, -2
  %v24 = sub i32 %merge0, %v23
  %v25 = icmp eq i32 %v24, 0
  br i1 %v25, label %ipo.20.if.then.0, label %ipo.20.if.else.2
ipo.20.if.then.0:
  %v26 = add i32 %merge1, 3
  br label %ipo.20.if.end.1
ipo.20.if.else.2:
  %v27 = sub i32 %merge1, 1
  br label %ipo.20.if.end.1
ipo.20.if.end.1:
  %v28 = phi i32 [ %v26, %ipo.20.if.then.0 ], [ %v27, %ipo.20.if.else.2 ]
  %v29 = add i32 %v28, %merge0
  %v12 = add i32 %merge0, 1
  %v15 = icmp slt i32 %v12, %v4
  br i1 %v15, label %while.body.0, label %while.end.1
while.end.1:
  %merge4 = phi i32 [ 0, %entry ], [ %v12, %ipo.20.if.end.1 ]
  %merge3 = phi i32 [ %v2, %entry ], [ %v29, %ipo.20.if.end.1 ]
  %v17 = call i32 @write(i32 %merge3)
  %v19 = call i32 @write(i32 %merge4)
  ret i32 0

}
