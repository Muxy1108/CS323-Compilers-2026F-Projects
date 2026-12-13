declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)







define i32 @spl.fn.compute(i32 %arg0, i32 %arg1) {
entry:
  %v5 = mul i32 %arg0, %arg0
  %v7 = icmp sgt i32 %arg1, 0
  br i1 %v7, label %if.then.0, label %if.else.2
if.then.0:
  %v9 = call i32 @write(i32 %arg1)
  br label %if.end.1
if.else.2:
  %v10 = call i32 @write(i32 0)
  br label %if.end.1
if.end.1:
  %v15 = add i32 %v5, %v5
  ret i32 %v15

}

define i32 @spl.fn.siblings(i32 %arg0, i32 %arg1) {
entry:
  %v3 = icmp sgt i32 %arg1, 0
  br i1 %v3, label %if.then.0, label %if.end.1
if.then.0:
  %v6 = mul i32 %arg0, %arg0
  %v7 = add i32 %v6, 1
  ret i32 %v7
if.end.1:
  %v10 = mul i32 %arg0, %arg0
  %v11 = add i32 %v10, 2
  ret i32 %v11

}

define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v14 = mul i32 %v1, %v1
  %v15 = call i32 @write(i32 1)
  %v16 = add i32 %v14, %v14
  %v4 = call i32 @write(i32 %v16)
  %v18 = call i32 @write(i32 0)
  %v7 = call i32 @write(i32 %v16)
  %v21 = add i32 %v14, 1
  %v10 = call i32 @write(i32 %v21)
  %v23 = add i32 %v14, 2
  %v13 = call i32 @write(i32 %v23)
  ret i32 0

}

define i32 @spl.fn.compute.const.0(i32 %arg0, i32 %arg1) {
entry:
  %v5 = mul i32 %arg0, %arg0
  %v9 = call i32 @write(i32 1)
  %v15 = add i32 %v5, %v5
  ret i32 %v15

}

define i32 @spl.fn.compute.const.1(i32 %arg0, i32 %arg1) {
entry:
  %v5 = mul i32 %arg0, %arg0
  %v10 = call i32 @write(i32 0)
  %v15 = add i32 %v5, %v5
  ret i32 %v15

}

define i32 @spl.fn.siblings.const.2(i32 %arg0, i32 %arg1) {
entry:
  %v6 = mul i32 %arg0, %arg0
  %v7 = add i32 %v6, 1
  ret i32 %v7

}

define i32 @spl.fn.siblings.const.3(i32 %arg0, i32 %arg1) {
entry:
  %v10 = mul i32 %arg0, %arg0
  %v11 = add i32 %v10, 2
  ret i32 %v11

}
