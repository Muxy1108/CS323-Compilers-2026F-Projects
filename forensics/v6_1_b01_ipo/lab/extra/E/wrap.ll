declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)





define i32 @spl.fn.step(i32 %arg0, i32 %arg1) {
entry:
  %v3 = icmp slt i32 %arg0, 0
  br i1 %v3, label %if.then.0, label %if.end.1
if.then.0:
  %v6 = sub i32 %arg0, %arg1
  ret i32 %v6
if.end.1:
  %v9 = add i32 %arg0, %arg1
  ret i32 %v9

}

define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v13 = icmp slt i32 %v1, 0
  br i1 %v13, label %ipo.12.if.then.0, label %ipo.12.if.end.1
ipo.12.if.then.0:
  %v14 = sub i32 %v1, 1
  br label %ipo.12.return
ipo.12.if.end.1:
  %v15 = add i32 %v1, 1
  br label %ipo.12.return
ipo.12.return:
  %v4 = phi i32 [ %v14, %ipo.12.if.then.0 ], [ %v15, %ipo.12.if.end.1 ]
  %v6 = call i32 @write(i32 %v4)
  %v17 = icmp slt i32 %v4, 0
  br i1 %v17, label %ipo.16.if.then.0, label %ipo.16.if.end.1
ipo.16.if.then.0:
  %v18 = sub i32 %v4, 1
  br label %ipo.16.return
ipo.16.if.end.1:
  %v19 = add i32 %v4, 1
  br label %ipo.16.return
ipo.16.return:
  %v8 = phi i32 [ %v18, %ipo.16.if.then.0 ], [ %v19, %ipo.16.if.end.1 ]
  %v9 = call i32 @write(i32 %v8)
  %v11 = call i32 @write(i32 0)
  ret i32 0

}
