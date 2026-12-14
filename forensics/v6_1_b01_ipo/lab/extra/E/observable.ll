declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

@spl.global.ticks = global i32 zeroinitializer




define i32 @spl.fn.visitor(i32 %arg0) {
entry:
  %v1 = load i32, ptr @spl.global.ticks
  %v2 = add i32 %v1, 1
  store i32 %v2, ptr @spl.global.ticks
  %v4 = icmp eq i32 %arg0, 0
  br i1 %v4, label %if.then.0, label %if.end.1
if.then.0:
  %v6 = call i32 @write(i32 %v2)
  ret i32 17
if.end.1:
  %v8 = mul i32 %arg0, 10
  %v9 = call i32 @write(i32 %v8)
  %v10 = call i32 @read()
  ret i32 %v10
}

define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v11 = load i32, ptr @spl.global.ticks
  %v12 = add i32 %v11, 1
  store i32 %v12, ptr @spl.global.ticks
  %v13 = icmp eq i32 %v1, 0
  br i1 %v13, label %ipo.10.if.then.0, label %ipo.10.if.end.1
ipo.10.if.then.0:
  %v15 = call i32 @write(i32 %v12)
  br label %ipo.10.return
ipo.10.if.end.1:
  %v16 = mul i32 %v1, 10
  %v17 = call i32 @write(i32 %v16)
  %v18 = call i32 @read()
  br label %ipo.10.return
ipo.10.return:
  %v20 = load i32, ptr @spl.global.ticks
  %v21 = add i32 %v20, 1
  store i32 %v21, ptr @spl.global.ticks
  %v24 = call i32 @write(i32 %v21)
  %v29 = load i32, ptr @spl.global.ticks
  %v30 = add i32 %v29, 1
  store i32 %v30, ptr @spl.global.ticks
  br i1 %v13, label %ipo.28.if.then.0, label %ipo.28.if.end.1
ipo.28.if.then.0:
  %v33 = call i32 @write(i32 %v30)
  br label %ipo.28.return
ipo.28.if.end.1:
  %v34 = mul i32 %v1, 10
  %v35 = call i32 @write(i32 %v34)
  %v36 = call i32 @read()
  br label %ipo.28.return
ipo.28.return:
  %v6 = phi i32 [ 17, %ipo.28.if.then.0 ], [ %v36, %ipo.28.if.end.1 ]
  %v7 = call i32 @write(i32 %v6)
  %v8 = load i32, ptr @spl.global.ticks
  %v9 = call i32 @write(i32 %v8)
  ret i32 0
}
