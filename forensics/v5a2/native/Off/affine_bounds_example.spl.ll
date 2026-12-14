declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

@spl.global.data = global [8 x i32] zeroinitializer








define i32 @spl.fn.ascending(i32 %arg0) {
entry:
  %v2 = icmp sgt i32 %arg0, 2147483646
  br i1 %v2, label %if.then.0, label %if.end.1
if.then.0:
  ret i32 99
if.end.1:
  %v7 = icmp slt i32 2147483643, %arg0
  %v25 = getelementptr [8 x i32], ptr @spl.global.data, i32 0, i32 0
  %v29 = getelementptr [8 x i32], ptr @spl.global.data, i32 0, i32 1
  br i1 %v7, label %while.body.2, label %while.end.3
while.body.2:
  %merge2 = phi i32 [ 2147483643, %if.end.1 ], [ %v20, %while.body.2 ]
  %merge1 = phi i32 [ 0, %if.end.1 ], [ %v18, %while.body.2 ]
  %v26 = phi ptr [ %v25, %if.end.1 ], [ %v27, %while.body.2 ]
  %v30 = phi ptr [ %v29, %if.end.1 ], [ %v31, %while.body.2 ]
  %v12 = load i32, ptr %v26
  %v13 = add i32 %merge1, %v12
  %v17 = load i32, ptr %v30
  %v18 = add i32 %v13, %v17
  %v20 = add i32 %merge2, 2
  %v23 = icmp slt i32 %v20, %arg0
  %v27 = getelementptr i32, ptr %v26, i32 2
  %v31 = getelementptr i32, ptr %v30, i32 2
  br i1 %v23, label %while.body.2, label %while.end.3
while.end.3:
  %merge4 = phi i32 [ 0, %if.end.1 ], [ %v18, %while.body.2 ]
  ret i32 %merge4

}

define i32 @spl.fn.descending(i32 %arg0) {
entry:
  %v2 = icmp slt i32 %arg0, -2147483646
  br i1 %v2, label %if.then.0, label %if.end.1
if.then.0:
  ret i32 88
if.end.1:
  %v8 = icmp sge i32 -2147483645, %arg0
  %v27 = getelementptr [8 x i32], ptr @spl.global.data, i32 0, i32 3
  %v31 = getelementptr [8 x i32], ptr @spl.global.data, i32 0, i32 2
  br i1 %v8, label %while.body.2, label %while.end.3
while.body.2:
  %merge2 = phi i32 [ -2147483645, %if.end.1 ], [ %v22, %while.body.2 ]
  %merge1 = phi i32 [ 0, %if.end.1 ], [ %v20, %while.body.2 ]
  %v28 = phi ptr [ %v27, %if.end.1 ], [ %v29, %while.body.2 ]
  %v32 = phi ptr [ %v31, %if.end.1 ], [ %v33, %while.body.2 ]
  %v14 = load i32, ptr %v28
  %v15 = add i32 %merge1, %v14
  %v19 = load i32, ptr %v32
  %v20 = add i32 %v15, %v19
  %v22 = sub i32 %merge2, 2
  %v25 = icmp sge i32 %v22, %arg0
  %v29 = getelementptr i32, ptr %v28, i32 -2
  %v33 = getelementptr i32, ptr %v32, i32 -2
  br i1 %v25, label %while.body.2, label %while.end.3
while.end.3:
  %merge5 = phi i32 [ 0, %if.end.1 ], [ %v20, %while.body.2 ]
  ret i32 %merge5

}

define i32 @spl.fn.wrapping(i32 %arg0) {
entry:
  %v5 = icmp slt i32 -2147483648, %arg0
  %v23 = getelementptr [8 x i32], ptr @spl.global.data, i32 0, i32 1
  %v27 = getelementptr [8 x i32], ptr @spl.global.data, i32 0, i32 2
  %v32 = sub i32 %arg0, -2147483648
  %v30 = getelementptr i32, ptr %v23, i32 %v32
  br i1 %v5, label %while.body.0, label %while.end.1
while.body.0:
  %merge0 = phi i32 [ 0, %entry ], [ %v16, %while.body.0 ]
  %v24 = phi ptr [ %v23, %entry ], [ %v25, %while.body.0 ]
  %v28 = phi ptr [ %v27, %entry ], [ %v29, %while.body.0 ]
  %v10 = load i32, ptr %v24
  %v11 = add i32 %merge0, %v10
  %v15 = load i32, ptr %v28
  %v16 = add i32 %v11, %v15
  %v25 = getelementptr i32, ptr %v24, i32 1
  %v29 = getelementptr i32, ptr %v28, i32 1
  %v31 = icmp ne ptr %v25, %v30
  br i1 %v31, label %while.body.0, label %while.end.1
while.end.1:
  %merge3 = phi i32 [ 0, %entry ], [ %v16, %while.body.0 ]
  ret i32 %merge3

}

define i32 @main0() {
entry:
  %v0 = getelementptr [8 x i32], ptr @spl.global.data, i32 0, i32 0
  store i32 10, ptr %v0
  %v1 = getelementptr [8 x i32], ptr @spl.global.data, i32 0, i32 1
  store i32 11, ptr %v1
  %v2 = getelementptr [8 x i32], ptr @spl.global.data, i32 0, i32 2
  store i32 12, ptr %v2
  %v3 = getelementptr [8 x i32], ptr @spl.global.data, i32 0, i32 3
  store i32 13, ptr %v3
  %v4 = getelementptr [8 x i32], ptr @spl.global.data, i32 0, i32 4
  store i32 14, ptr %v4
  %v5 = call i32 @read()
  %v6 = call i32 @spl.fn.ascending(i32 %v5)
  %v7 = call i32 @write(i32 %v6)
  %v8 = call i32 @read()
  %v9 = call i32 @spl.fn.descending(i32 %v8)
  %v10 = call i32 @write(i32 %v9)
  %v11 = call i32 @read()
  %v12 = call i32 @spl.fn.wrapping(i32 %v11)
  %v13 = call i32 @write(i32 %v12)
  ret i32 0

}
