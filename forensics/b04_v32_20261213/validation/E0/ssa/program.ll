declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)





define i32 @spl.fn.compute(i32 %arg0) {
entry:
  %v3 = alloca i32
  %v10 = alloca i32
  store i32 0, ptr %v3
  %v5 = icmp sgt i32 %arg0, 0
  br i1 %v5, label %while.body.0, label %while.end.1
while.body.0:
  %merge2 = phi i32 [ %arg0, %entry ], [ %v29, %if.end.6 ]
  %merge0 = phi i32 [ 1, %entry ], [ %merge1, %if.end.6 ]
  %merge1 = phi i32 [ 2, %entry ], [ %merge0, %if.end.6 ]
  %v12 = lshr i32 %merge2, 31
  %v13 = add i32 %merge2, %v12
  %v14 = and i32 %v13, -2
  %v15 = sub i32 %merge2, %v14
  %v16 = icmp ne i32 %v15, 0
  br i1 %v16, label %if.then.2, label %if.else.4
if.then.2:
  store i32 3, ptr %v10
  br label %if.end.3
if.else.4:
  store i32 1, ptr %v10
  br label %if.end.3
if.end.3:
  %v18 = icmp eq i32 %merge2, 2
  br i1 %v18, label %if.then.5, label %logic.rhs.7
logic.rhs.7:
  %v19 = load i32, ptr %v3
  %v20 = load i32, ptr %v10
  %v21 = add i32 %v19, %v20
  store i32 %v21, ptr %v3
  %v22 = icmp ne i32 %v21, 0
  br i1 %v22, label %if.then.5, label %if.end.6
if.then.5:
  %v24 = load i32, ptr %v10
  %v25 = load i32, ptr %v3
  %v27 = add i32 %v25, %v24
  store i32 %v27, ptr %v3
  br label %if.end.6
if.end.6:
  %v29 = sub i32 %merge2, 1
  %v31 = icmp sgt i32 %v29, 0
  br i1 %v31, label %while.body.0, label %while.end.1
while.end.1:
  %merge9 = phi i32 [ 1, %entry ], [ %merge1, %if.end.6 ]
  %merge10 = phi i32 [ 2, %entry ], [ %merge0, %if.end.6 ]
  %v33 = mul i32 100, %merge9
  %v35 = mul i32 10, %merge10
  %v36 = add i32 %v33, %v35
  %v37 = load i32, ptr %v3
  %v38 = add i32 %v36, %v37
  ret i32 %v38

}

define i32 @main0() {
entry:
  %v0 = call i32 @spl.fn.compute.const.0(i32 0)
  %v1 = call i32 @write(i32 %v0)
  %v2 = call i32 @read()
  %v3 = call i32 @spl.fn.compute(i32 %v2)
  %v4 = call i32 @write(i32 %v3)
  ret i32 0

}

define i32 @spl.fn.compute.const.0(i32 %arg0) {
entry:
  %v3 = alloca i32
  %v10 = alloca i32
  store i32 0, ptr %v3
  ret i32 120

}
