declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

@spl.global.hits = global i32 zeroinitializer






define i32 @spl.fn.choose(i32 %arg0) {
entry:
  %v2 = lshr i32 %arg0, 31
  %v3 = add i32 %arg0, %v2
  %v4 = and i32 %v3, -2
  %v5 = sub i32 %arg0, %v4
  %v6 = icmp eq i32 %v5, 0
  br i1 %v6, label %if.then.0, label %if.end.1
if.then.0:
  %v8 = add i32 %arg0, 3
  ret i32 %v8
if.end.1:
  %v10 = sub i32 %arg0, 3
  ret i32 %v10

}

define i32 @spl.fn.observe(i32 %arg0) {
entry:
  %v1 = load i32, ptr @spl.global.hits
  %v2 = add i32 %v1, 1
  store i32 %v2, ptr @spl.global.hits
  %v4 = icmp sgt i32 %arg0, 0
  br i1 %v4, label %if.then.0, label %if.end.1
if.then.0:
  %v6 = add i32 %arg0, 7
  ret i32 %v6
if.end.1:
  %v8 = sub i32 %arg0, 7
  ret i32 %v8

}

define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v6 = icmp slt i32 0, %v1
  br i1 %v6, label %while.body.0, label %while.end.1
while.body.0:
  %merge1 = phi i32 [ 0, %entry ], [ %v12, %while.body.0 ]
  %merge0 = phi i32 [ 0, %entry ], [ %v10, %while.body.0 ]
  %v9 = call i32 @spl.fn.choose(i32 %merge1)
  %v10 = add i32 %merge0, %v9
  %v12 = add i32 %merge1, 1
  %v15 = icmp slt i32 %v12, %v1
  br i1 %v15, label %while.body.0, label %while.end.1
while.end.1:
  %merge7 = phi i32 [ 0, %entry ], [ %v10, %while.body.0 ]
  %v17 = icmp sgt i32 %v1, 0
  br i1 %v17, label %if.then.2, label %if.end.3
if.then.2:
  %v20 = call i32 @spl.fn.observe(i32 %v1)
  %v21 = add i32 %merge7, %v20
  br label %if.end.3
if.end.3:
  %merge6 = phi i32 [ %merge7, %while.end.1 ], [ %v21, %if.then.2 ]
  %v23 = call i32 @write(i32 %merge6)
  %v24 = load i32, ptr @spl.global.hits
  %v25 = call i32 @write(i32 %v24)
  ret i32 0

}
