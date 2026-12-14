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
  %v8 = icmp sgt i32 %v1, 0
  br i1 %v8, label %ipo.7.if.then.0, label %ipo.7.if.end.1
ipo.7.if.then.0:
  %v9 = mul i32 %v1, 3
  %v10 = add i32 %v9, 1
  br label %ipo.7.return
ipo.7.if.end.1:
  %v11 = sub i32 0, %v1
  %v12 = mul i32 %v11, 3
  %v13 = add i32 %v12, 1
  br label %ipo.7.return
ipo.7.return:
  %v3 = phi i32 [ %v10, %ipo.7.if.then.0 ], [ %v13, %ipo.7.if.end.1 ]
  %v4 = call i32 @write(i32 %v3)
  %v6 = call i32 @write(i32 1)
  ret i32 0

}
