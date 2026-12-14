declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

@spl.global.hits = global i32 zeroinitializer




define i32 @spl.fn.mark(i32 %arg0) {
entry:
  %v1 = load i32, ptr @spl.global.hits
  %v2 = add i32 %v1, 1
  store i32 %v2, ptr @spl.global.hits
  %v4 = icmp slt i32 %arg0, 3
  br i1 %v4, label %if.then.0, label %if.end.1
if.then.0:
  ret i32 1
if.end.1:
  ret i32 0

}

define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v3 = icmp eq i32 %v1, 0
  br i1 %v3, label %logic.rhs.2, label %if.end.1
logic.rhs.2:
  %v21 = load i32, ptr @spl.global.hits
  %v22 = add i32 %v21, 1
  store i32 %v22, ptr @spl.global.hits
  %v6 = call i32 @write(i32 99)
  br label %if.end.1
if.end.1:
  %v8 = icmp eq i32 %v1, 4
  br i1 %v8, label %if.then.3, label %logic.rhs.5
logic.rhs.5:
  %v25 = load i32, ptr @spl.global.hits
  %v26 = add i32 %v25, 1
  store i32 %v26, ptr @spl.global.hits
  br label %if.then.3
if.then.3:
  %v11 = call i32 @write(i32 7)
  %v13 = icmp sgt i32 %v1, 0
  br i1 %v13, label %logic.rhs.8, label %if.end.7
logic.rhs.8:
  %v29 = load i32, ptr @spl.global.hits
  %v30 = add i32 %v29, 1
  store i32 %v30, ptr @spl.global.hits
  %v31 = icmp slt i32 %v1, 3
  br i1 %v31, label %ipo.28.return, label %ipo.28.if.end.1
ipo.28.if.end.1:
  br label %ipo.28.return
ipo.28.return:
  %v15 = phi i32 [ 1, %logic.rhs.8 ], [ 0, %ipo.28.if.end.1 ]
  %v16 = icmp ne i32 %v15, 0
  br i1 %v16, label %if.then.6, label %if.end.7
if.then.6:
  %v17 = call i32 @write(i32 8)
  br label %if.end.7
if.end.7:
  %v18 = load i32, ptr @spl.global.hits
  %v19 = call i32 @write(i32 %v18)
  ret i32 0

}
