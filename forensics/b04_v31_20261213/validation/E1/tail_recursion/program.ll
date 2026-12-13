declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)





define i32 @spl.fn.sumTail(i32 %arg0, i32 %arg1) {
entry:
  br label %tail.loop
tail.loop:
  %v11 = phi i32 [ %arg0, %entry ], [ %v6, %if.end.1 ]
  %v12 = phi i32 [ %arg1, %entry ], [ %v9, %if.end.1 ]
  %v3 = icmp eq i32 %v11, 0
  br i1 %v3, label %if.then.0, label %if.end.1
if.then.0:
  ret i32 %v12
if.end.1:
  %v6 = sub i32 %v11, 1
  %v9 = add i32 %v12, %v11
  br label %tail.loop

}

define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v3 = call i32 @spl.fn.sumTail.const.0(i32 %v1, i32 0)
  %v4 = call i32 @write(i32 %v3)
  ret i32 0

}

define i32 @spl.fn.sumTail.const.0(i32 %arg0, i32 %arg1) {
entry:
  br label %tail.loop
tail.loop:
  %v11 = phi i32 [ %arg0, %entry ], [ %v6, %if.end.1 ]
  %v12 = phi i32 [ 0, %entry ], [ %v9, %if.end.1 ]
  %v3 = icmp eq i32 %v11, 0
  br i1 %v3, label %if.then.0, label %if.end.1
if.then.0:
  ret i32 %v12
if.end.1:
  %v6 = sub i32 %v11, 1
  %v9 = add i32 %v12, %v11
  br label %tail.loop

}
