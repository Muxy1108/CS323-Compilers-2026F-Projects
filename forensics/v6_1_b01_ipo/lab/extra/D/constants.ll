declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

@spl.global.hits = global i32 zeroinitializer




define i32 @spl.fn.mode(i32 %arg0, i32 %arg1) {
entry:
  %v3 = icmp eq i32 %arg1, 1
  br i1 %v3, label %if.then.0, label %if.end.1
if.then.0:
  %v4 = load i32, ptr @spl.global.hits
  %v5 = add i32 %v4, 1
  store i32 %v5, ptr @spl.global.hits
  %v7 = add i32 %arg0, 1
  ret i32 %v7
if.end.1:
  %v9 = icmp eq i32 %arg1, 2
  br i1 %v9, label %if.then.2, label %if.end.3
if.then.2:
  %v10 = load i32, ptr @spl.global.hits
  %v11 = add i32 %v10, 2
  store i32 %v11, ptr @spl.global.hits
  %v13 = sub i32 %arg0, 1
  ret i32 %v13
if.end.3:
  %v14 = load i32, ptr @spl.global.hits
  %v15 = add i32 %v14, 4
  store i32 %v15, ptr @spl.global.hits
  %v17 = mul i32 %arg0, 2
  ret i32 %v17

}

define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v15 = load i32, ptr @spl.global.hits
  %v16 = add i32 %v15, 1
  store i32 %v16, ptr @spl.global.hits
  %v19 = add i32 %v1, 1
  %v4 = call i32 @write(i32 %v19)
  %v20 = load i32, ptr @spl.global.hits
  %v21 = add i32 %v20, 1
  store i32 %v21, ptr @spl.global.hits
  %v6 = call i32 @write(i32 4)
  %v8 = call i32 @spl.fn.mode(i32 %v1, i32 2)
  %v9 = call i32 @write(i32 %v8)
  %v11 = call i32 @spl.fn.mode(i32 7, i32 %v1)
  %v12 = call i32 @write(i32 %v11)
  %v13 = load i32, ptr @spl.global.hits
  %v14 = call i32 @write(i32 %v13)
  ret i32 0

}
