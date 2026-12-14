declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)





define i32 @spl.fn.step(i32 %arg0, i32 %arg1, i32 %arg2) {
entry:
  br label %tail.loop
tail.loop:
  %v27 = phi i32 [ %arg0, %entry ], [ %v16, %if.then.2 ], [ %v22, %if.end.3 ]
  %v28 = phi i32 [ %arg1, %entry ], [ %arg2, %if.then.2 ], [ %arg1, %if.end.3 ]
  %v29 = phi i32 [ %arg2, %entry ], [ %v19, %if.then.2 ], [ %v25, %if.end.3 ]
  %v4 = icmp eq i32 %v27, 0
  br i1 %v4, label %if.then.0, label %if.end.1
if.then.0:
  %v6 = mul i32 %v28, 100
  %v8 = add i32 %v6, %v29
  ret i32 %v8
if.end.1:
  %v10 = lshr i32 %v27, 31
  %v11 = add i32 %v27, %v10
  %v12 = and i32 %v11, -2
  %v13 = sub i32 %v27, %v12
  %v14 = icmp ne i32 %v13, 0
  br i1 %v14, label %if.then.2, label %if.end.3
if.then.2:
  %v16 = sub i32 %v27, 1
  %v19 = add i32 %v28, 1
  br label %tail.loop
if.end.3:
  %v22 = sub i32 %v27, 1
  %v25 = add i32 %v29, 2
  br label %tail.loop

}

define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v3 = call i32 @spl.fn.step.const.0(i32 %v1, i32 3, i32 5)
  %v4 = call i32 @write(i32 %v3)
  ret i32 0

}

define i32 @spl.fn.step.const.0(i32 %arg0, i32 %arg1, i32 %arg2) {
entry:
  br label %tail.loop
tail.loop:
  %v27 = phi i32 [ %arg0, %entry ], [ %v16, %if.then.2 ], [ %v22, %if.end.3 ]
  %v28 = phi i32 [ 3, %entry ], [ 5, %if.then.2 ], [ 3, %if.end.3 ]
  %v29 = phi i32 [ 5, %entry ], [ %v19, %if.then.2 ], [ %v25, %if.end.3 ]
  %v4 = icmp eq i32 %v27, 0
  br i1 %v4, label %if.then.0, label %if.end.1
if.then.0:
  %v6 = mul i32 %v28, 100
  %v8 = add i32 %v6, %v29
  ret i32 %v8
if.end.1:
  %v10 = lshr i32 %v27, 31
  %v11 = add i32 %v27, %v10
  %v12 = and i32 %v11, -2
  %v13 = sub i32 %v27, %v12
  %v14 = icmp ne i32 %v13, 0
  br i1 %v14, label %if.then.2, label %if.end.3
if.then.2:
  %v16 = sub i32 %v27, 1
  %v19 = add i32 %v28, 1
  br label %tail.loop
if.end.3:
  %v22 = sub i32 %v27, 1
  %v25 = add i32 %v29, 2
  br label %tail.loop

}
