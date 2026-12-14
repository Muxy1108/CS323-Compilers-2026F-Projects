declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

@spl.global.cells = global [4 x i32] zeroinitializer




define i32 @spl.fn.observe(i32 %arg0) {
entry:
  %v3 = icmp sgt i32 %arg0, 0
  %v5 = getelementptr [4 x i32], ptr @spl.global.cells, i32 0, i32 2
  %v6 = load i32, ptr %v5
  br i1 %v3, label %while.body.0, label %while.end.1
while.body.0:
  %merge1 = phi i32 [ %arg0, %entry ], [ %v9, %while.body.0 ]
  %merge0 = phi i32 [ 0, %entry ], [ %v7, %while.body.0 ]
  %v7 = add i32 %merge0, %v6
  %v9 = sub i32 %merge1, 1
  %v11 = icmp sgt i32 %v9, 0
  br i1 %v11, label %while.body.0, label %while.end.1
while.end.1:
  %merge2 = phi i32 [ 0, %entry ], [ %v7, %while.body.0 ]
  ret i32 %merge2

}

define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v2 = getelementptr [4 x i32], ptr @spl.global.cells, i32 0, i32 2
  store i32 5, ptr %v2
  %v4 = icmp sgt i32 %v1, 0
  br i1 %v4, label %if.then.0, label %if.else.2
if.then.0:
  %v6 = call i32 @spl.fn.observe(i32 %v1)
  %v7 = call i32 @write(i32 %v6)
  store i32 7, ptr %v2
  br label %if.end.1
if.else.2:
  store i32 9, ptr %v2
  br label %if.end.1
if.end.1:
  %v11 = load i32, ptr %v2
  %v12 = call i32 @write(i32 %v11)
  ret i32 0

}
