declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)





define i32 @spl.fn.adjust(i32 %arg0, i32 %arg1) {
entry:
  %v3 = icmp eq i32 %arg1, 3
  br i1 %v3, label %if.then.0, label %if.end.1
if.then.0:
  %v5 = lshr i32 %arg0, 31
  %v6 = add i32 %arg0, %v5
  %v7 = and i32 %v6, -2
  %v8 = sub i32 %arg0, %v7
  ret i32 %v8
if.end.1:
  %v10 = icmp eq i32 %arg1, 4
  br i1 %v10, label %if.then.2, label %if.end.3
if.then.2:
  %v12 = ashr i32 %arg0, 31
  %v13 = and i32 %v12, 3
  %v14 = add i32 %arg0, %v13
  %v15 = and i32 %v14, -4
  %v16 = sub i32 %arg0, %v15
  ret i32 %v16
if.end.3:
  %v18 = icmp eq i32 %arg1, 5
  br i1 %v18, label %if.then.4, label %if.end.5
if.then.4:
  %v20 = ashr i32 %arg0, 31
  %v21 = and i32 %v20, 7
  %v22 = add i32 %arg0, %v21
  %v23 = and i32 %v22, -8
  %v24 = sub i32 %arg0, %v23
  ret i32 %v24
if.end.5:
  %v26 = ashr i32 %arg0, 31
  %v27 = and i32 %v26, 15
  %v28 = add i32 %arg0, %v27
  %v29 = and i32 %v28, -16
  %v30 = sub i32 %arg0, %v29
  ret i32 %v30

}

define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v6 = icmp slt i32 0, %v1
  br i1 %v6, label %while.body.0, label %while.end.1
while.body.0:
  %merge1 = phi i32 [ 0, %entry ], [ %v15, %while.body.0 ]
  %merge0 = phi i32 [ 0, %entry ], [ %v13, %while.body.0 ]
  %v21 = ashr i32 %merge1, 31
  %v22 = and i32 %v21, 7
  %v24 = add i32 %merge1, %v22
  %v26 = and i32 %v24, -8
  %v28 = sub i32 %merge1, %v26
  %v10 = add i32 %merge0, %v28
  %v30 = lshr i32 %merge1, 31
  %v31 = add i32 %merge1, %v30
  %v33 = and i32 %v31, -2
  %v35 = sub i32 %merge1, %v33
  %v13 = add i32 %v10, %v35
  %v15 = add i32 %merge1, 1
  %v18 = icmp slt i32 %v15, %v1
  br i1 %v18, label %while.body.0, label %while.end.1
while.end.1:
  %merge3 = phi i32 [ 0, %entry ], [ %v13, %while.body.0 ]
  %v20 = call i32 @write(i32 %merge3)
  ret i32 0

}
