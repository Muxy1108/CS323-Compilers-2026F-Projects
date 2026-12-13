declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

@spl.global.data = global [4 x [8 x i32]] zeroinitializer

define i32 @spl.fn.readonly(i32 %arg0, i32 %arg1) {
entry:
  %v6 = icmp slt i32 0, %arg1
  br i1 %v6, label %while.body.0, label %while.end.1
while.body.0:
  %merge2 = phi i32 [ 0, %entry ], [ %v14, %while.body.0 ]
  %merge0 = phi i32 [ 0, %entry ], [ %v12, %while.body.0 ]
  %v9 = getelementptr [4 x [8 x i32]], ptr @spl.global.data, i32 0, i32 %arg0
  %v10 = getelementptr [8 x i32], ptr %v9, i32 0, i32 3
  %v11 = load i32, ptr %v10
  %v12 = add i32 %merge0, %v11
  %v14 = add i32 %merge2, 1
  %v17 = icmp slt i32 %v14, %arg1
  br i1 %v17, label %while.body.0, label %while.end.1
while.end.1:
  %merge4 = phi i32 [ 0, %entry ], [ %v12, %while.body.0 ]
  ret i32 %merge4
}


define i32 @spl.fn.independent(i32 %arg0) {
entry:
  %v1 = alloca [2 x i32]
  %v2 = alloca [2 x i32]
  %v3 = getelementptr [2 x i32], ptr %v1, i32 0, i32 0
  store i32 7, ptr %v3
  %v4 = getelementptr [2 x i32], ptr %v2, i32 0, i32 0
  %v5 = call i32 @read()
  store i32 %v5, ptr %v4
  %v10 = icmp slt i32 0, %arg0
  br i1 %v10, label %while.body.0, label %while.end.1
while.body.0:
  %merge1 = phi i32 [ 0, %entry ], [ %v20, %while.body.0 ]
  %merge0 = phi i32 [ 0, %entry ], [ %v18, %while.body.0 ]
  %v11 = getelementptr [2 x i32], ptr %v2, i32 0, i32 0
  %v12 = getelementptr [2 x i32], ptr %v2, i32 0, i32 0
  %v13 = load i32, ptr %v12
  %v14 = add i32 %v13, 1
  store i32 %v14, ptr %v11
  %v16 = getelementptr [2 x i32], ptr %v1, i32 0, i32 0
  %v17 = load i32, ptr %v16
  %v18 = add i32 %merge0, %v17
  %v20 = add i32 %merge1, 1
  %v23 = icmp slt i32 %v20, %arg0
  br i1 %v23, label %while.body.0, label %while.end.1
while.end.1:
  %merge3 = phi i32 [ 0, %entry ], [ %v18, %while.body.0 ]
  %v25 = getelementptr [2 x i32], ptr %v2, i32 0, i32 0
  %v26 = load i32, ptr %v25
  %v27 = add i32 %merge3, %v26
  ret i32 %v27
}


define i32 @spl.fn.aliasing(i32 %arg0) {
entry:
  %v1 = alloca [2 x i32]
  %v2 = getelementptr [2 x i32], ptr %v1, i32 0, i32 0
  store i32 9, ptr %v2
  %v3 = getelementptr [2 x i32], ptr %v1, i32 0, i32 1
  store i32 3, ptr %v3
  %v8 = icmp slt i32 0, %arg0
  br i1 %v8, label %while.body.0, label %while.end.1
while.body.0:
  %merge0 = phi i32 [ 0, %entry ], [ %v28, %while.body.0 ]
  %merge1 = phi i32 [ 0, %entry ], [ %v26, %while.body.0 ]
  %v10 = lshr i32 %merge0, 31
  %v11 = add i32 %merge0, %v10
  %v12 = and i32 %v11, -2
  %v13 = sub i32 %merge0, %v12
  %v14 = getelementptr [2 x i32], ptr %v1, i32 0, i32 %v13
  %v16 = lshr i32 %merge0, 31
  %v17 = add i32 %merge0, %v16
  %v18 = and i32 %v17, -2
  %v19 = sub i32 %merge0, %v18
  %v20 = getelementptr [2 x i32], ptr %v1, i32 0, i32 %v19
  %v21 = load i32, ptr %v20
  %v22 = add i32 %v21, 1
  store i32 %v22, ptr %v14
  %v24 = getelementptr [2 x i32], ptr %v1, i32 0, i32 0
  %v25 = load i32, ptr %v24
  %v26 = add i32 %merge1, %v25
  %v28 = add i32 %merge0, 1
  %v31 = icmp slt i32 %v28, %arg0
  br i1 %v31, label %while.body.0, label %while.end.1
while.end.1:
  %merge3 = phi i32 [ 0, %entry ], [ %v26, %while.body.0 ]
  ret i32 %merge3
}


define i32 @spl.fn.observe(i32 %arg0) {
entry:
  %v2 = call i32 @write(i32 %arg0)
  ret i32 %arg0
}


define i32 @spl.fn.call_barrier(i32 %arg0) {
entry:
  %v1 = alloca [2 x i32]
  %v2 = getelementptr [2 x i32], ptr %v1, i32 0, i32 0
  store i32 7, ptr %v2
  %v7 = icmp slt i32 0, %arg0
  br i1 %v7, label %while.body.0, label %while.end.1
while.body.0:
  %merge1 = phi i32 [ 0, %entry ], [ %v14, %while.body.0 ]
  %merge0 = phi i32 [ 0, %entry ], [ %v11, %while.body.0 ]
  %v9 = getelementptr [2 x i32], ptr %v1, i32 0, i32 0
  %v10 = load i32, ptr %v9
  %v11 = add i32 %merge0, %v10
  %v12 = call i32 @spl.fn.observe(i32 1)
  %v14 = add i32 %merge1, 1
  %v17 = icmp slt i32 %v14, %arg0
  br i1 %v17, label %while.body.0, label %while.end.1
while.end.1:
  %merge3 = phi i32 [ 0, %entry ], [ %v11, %while.body.0 ]
  ret i32 %merge3
}


define i32 @main0() {
entry:
  %v0 = getelementptr [4 x [8 x i32]], ptr @spl.global.data, i32 0, i32 2
  %v1 = getelementptr [8 x i32], ptr %v0, i32 0, i32 3
  store i32 5, ptr %v1
  %v3 = call i32 @read()
  %v5 = call i32 @read()
  %v6 = call i32 @spl.fn.readonly(i32 2, i32 0)
  %v7 = call i32 @write(i32 %v6)
  %v9 = call i32 @spl.fn.readonly(i32 2, i32 %v3)
  %v10 = call i32 @write(i32 %v9)
  %v12 = call i32 @spl.fn.independent(i32 %v3)
  %v13 = call i32 @write(i32 %v12)
  %v15 = call i32 @spl.fn.aliasing(i32 %v3)
  %v16 = call i32 @write(i32 %v15)
  %v18 = call i32 @spl.fn.call_barrier(i32 %v3)
  %v19 = call i32 @write(i32 %v18)
  ret i32 0
}

