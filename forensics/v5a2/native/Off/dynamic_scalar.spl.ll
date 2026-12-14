declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)



define i32 @main0() {
entry:
  %v6 = alloca i32
  %v1 = call i32 @read()
  %v3 = call i32 @read()
  store i32 %v3, ptr %v6
  %v10 = icmp slt i32 0, %v1
  br i1 %v10, label %while.body.0, label %while.end.1
while.body.0:
  %merge0 = phi i32 [ 0, %entry ], [ %v32, %if.end.3 ]
  %merge19 = phi i32 [ 3, %entry ], [ %v34, %if.end.3 ]
  %v12 = sext i32 %merge0 to i64
  %v13 = mul i64 %v12, 1717986919
  %v14 = ashr i64 %v13, 33
  %v15 = trunc i64 %v14 to i32
  %v16 = ashr i32 %merge0, 31
  %v17 = sub i32 %v15, %v16
  %v18 = mul i32 %v17, 5
  %v19 = sub i32 %merge0, %v18
  %v20 = icmp slt i32 %v19, 2
  br i1 %v20, label %if.then.2, label %if.else.4
if.then.2:
  %v21 = load i32, ptr %v6
  %v24 = mul i32 %merge19, %v3
  %v25 = add i32 %v21, %v24
  store i32 %v25, ptr %v6
  br label %if.end.3
if.else.4:
  %v26 = load i32, ptr %v6
  %v28 = sub i32 %v26, %merge19
  %v30 = add i32 %v28, %v3
  store i32 %v30, ptr %v6
  br label %if.end.3
if.end.3:
  %v32 = add i32 %merge0, 1
  %v34 = add i32 %merge19, 3
  %v37 = icmp slt i32 %v32, %v1
  br i1 %v37, label %while.body.0, label %while.end.1
while.end.1:
  %merge11 = phi i32 [ 3, %entry ], [ %v34, %if.end.3 ]
  %v38 = load i32, ptr %v6
  %v39 = call i32 @write(i32 %v38)
  %v41 = call i32 @write(i32 %merge11)
  ret i32 0

}
