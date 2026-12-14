declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)







define i32 @spl.fn.leaf(i32 %arg0) {
entry:
  %v2 = mul i32 %arg0, 3
  %v3 = add i32 %v2, 1
  ret i32 %v3

}

define i32 @spl.fn.middle(i32 %arg0) {
entry:
  %v2 = icmp sgt i32 %arg0, 0
  br i1 %v2, label %if.then.0, label %if.end.1
if.then.0:
  %v8 = mul i32 %arg0, 3
  %v9 = add i32 %v8, 1
  ret i32 %v9
if.end.1:
  %v6 = sub i32 0, %arg0
  %v11 = mul i32 %v6, 3
  %v12 = add i32 %v11, 1
  ret i32 %v12

}

define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v6 = icmp slt i32 0, %v1
  br i1 %v6, label %while.body.0, label %while.end.1
while.body.0:
  %merge1 = phi i32 [ 0, %entry ], [ %v12, %ipo.18.return ]
  %merge0 = phi i32 [ 0, %entry ], [ %v10, %ipo.18.return ]
  %v19 = icmp sgt i32 %merge1, 0
  br i1 %v19, label %ipo.18.if.then.0, label %ipo.18.if.end.1
ipo.18.if.then.0:
  %v20 = mul i32 %merge1, 3
  %v21 = add i32 %v20, 1
  br label %ipo.18.return
ipo.18.if.end.1:
  %v22 = sub i32 0, %merge1
  %v23 = mul i32 %v22, 3
  %v24 = add i32 %v23, 1
  br label %ipo.18.return
ipo.18.return:
  %v9 = phi i32 [ %v21, %ipo.18.if.then.0 ], [ %v24, %ipo.18.if.end.1 ]
  %v10 = add i32 %merge0, %v9
  %v12 = add i32 %merge1, 1
  %v15 = icmp slt i32 %v12, %v1
  br i1 %v15, label %while.body.0, label %while.end.1
while.end.1:
  %merge3 = phi i32 [ 0, %entry ], [ %v10, %ipo.18.return ]
  %v17 = call i32 @write(i32 %merge3)
  ret i32 0

}
