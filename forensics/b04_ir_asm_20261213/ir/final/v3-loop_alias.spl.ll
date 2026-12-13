declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

@spl.global.data = global [4 x [8 x i32]] zeroinitializer












define i32 @spl.fn.readonly(i32 %arg0, i32 %arg1) {
entry:
  %v6 = icmp slt i32 0, %arg1
  %v9 = getelementptr [4 x [8 x i32]], ptr @spl.global.data, i32 0, i32 %arg0
  %v10 = getelementptr [8 x i32], ptr %v9, i32 0, i32 3
  %v11 = load i32, ptr %v10
  br i1 %v6, label %while.body.0, label %while.end.1
while.body.0:
  %v18 = sub i32 %arg1, 0
  %v19 = mul i32 %v18, %v11
  %v12 = add i32 0, %v19
  br label %while.end.1
while.end.1:
  %merge4 = phi i32 [ 0, %entry ], [ %v12, %while.body.0 ]
  ret i32 %merge4

}

define i32 @spl.fn.independent(i32 %arg0) {
entry:
  %v5 = call i32 @read()
  %v10 = icmp slt i32 0, %arg0
  br i1 %v10, label %while.body.0, label %while.end.1
while.body.0:
  %v29 = phi i32 [ %v5, %entry ], [ %v37, %partial.31 ]
  %merge1 = phi i32 [ 0, %entry ], [ %v39, %partial.31 ]
  %merge0 = phi i32 [ 0, %entry ], [ %v38, %partial.31 ]
  %v40 = add i32 %merge1, 1
  %v41 = icmp slt i32 %v40, %arg0
  br i1 %v41, label %partial.31, label %partial.32
while.end.1:
  %v30 = phi i32 [ %v5, %entry ], [ %v29, %partial.32 ], [ %v43, %partial.33 ]
  %merge3 = phi i32 [ 0, %entry ], [ %merge0, %partial.32 ], [ %v44, %partial.33 ]
  %v27 = add i32 %merge3, %v30
  ret i32 %v27
partial.31:
  %v34 = add i32 %v29, 1
  %v35 = add i32 %merge0, 7
  %v37 = add i32 %v34, 1
  %v38 = add i32 %v35, 7
  %v39 = add i32 %v40, 1
  br label %while.body.0
partial.32:
  %v42 = icmp slt i32 %merge1, %arg0
  br i1 %v42, label %partial.33, label %while.end.1
partial.33:
  %v43 = add i32 %v29, 1
  %v44 = add i32 %merge0, 7
  br label %while.end.1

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
  %v21 = load i32, ptr %v14
  %v22 = add i32 %v21, 1
  store i32 %v22, ptr %v14
  %v25 = load i32, ptr %v2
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
  %v7 = icmp slt i32 0, %arg0
  br i1 %v7, label %while.body.0, label %while.end.1
while.body.0:
  %merge1 = phi i32 [ 0, %entry ], [ %v26, %partial.18 ]
  %merge0 = phi i32 [ 0, %entry ], [ %v24, %partial.18 ]
  %v27 = add i32 %merge1, 1
  %v28 = icmp slt i32 %v27, %arg0
  br i1 %v28, label %partial.18, label %partial.19
while.end.1:
  %merge3 = phi i32 [ 0, %entry ], [ %merge0, %partial.19 ], [ %v30, %partial.20 ]
  ret i32 %merge3
partial.18:
  %v21 = add i32 %merge0, 7
  %v32 = call i32 @write(i32 1)
  %v24 = add i32 %v21, 7
  %v33 = call i32 @write(i32 1)
  %v26 = add i32 %v27, 1
  br label %while.body.0
partial.19:
  %v29 = icmp slt i32 %merge1, %arg0
  br i1 %v29, label %partial.20, label %while.end.1
partial.20:
  %v30 = add i32 %merge0, 7
  %v34 = call i32 @write(i32 1)
  br label %while.end.1

}

define i32 @main0() {
entry:
  %v0 = getelementptr [4 x [8 x i32]], ptr @spl.global.data, i32 0, i32 2
  %v1 = getelementptr [8 x i32], ptr %v0, i32 0, i32 3
  store i32 5, ptr %v1
  %v3 = call i32 @read()
  %v5 = call i32 @read()
  %v7 = call i32 @write(i32 0)
  %v23 = icmp slt i32 0, %v3
  br i1 %v23, label %inline.31, label %inline.32
inline.31:
  %v27 = sub i32 %v3, 0
  %v28 = mul i32 %v27, 5
  %v29 = add i32 0, %v28
  br label %inline.32
inline.32:
  %v30 = phi i32 [ 0, %entry ], [ %v29, %inline.31 ]
  %v10 = call i32 @write(i32 %v30)
  %v12 = call i32 @spl.fn.independent(i32 %v3)
  %v13 = call i32 @write(i32 %v12)
  %v15 = call i32 @spl.fn.aliasing(i32 %v3)
  %v16 = call i32 @write(i32 %v15)
  %v18 = call i32 @spl.fn.call_barrier(i32 %v3)
  %v19 = call i32 @write(i32 %v18)
  ret i32 0

}

define i32 @spl.fn.observe.const.0(i32 %arg0) {
entry:
  %v2 = call i32 @write(i32 1)
  ret i32 1

}

define i32 @spl.fn.readonly.const.1(i32 %arg0, i32 %arg1) {
entry:
  %v9 = getelementptr [4 x [8 x i32]], ptr @spl.global.data, i32 0, i32 2
  %v10 = getelementptr [8 x i32], ptr %v9, i32 0, i32 3
  %v11 = load i32, ptr %v10
  ret i32 0

}

define i32 @spl.fn.readonly.const.2(i32 %arg0, i32 %arg1) {
entry:
  %v6 = icmp slt i32 0, %arg1
  %v9 = getelementptr [4 x [8 x i32]], ptr @spl.global.data, i32 0, i32 2
  %v10 = getelementptr [8 x i32], ptr %v9, i32 0, i32 3
  %v11 = load i32, ptr %v10
  br i1 %v6, label %while.body.0, label %while.end.1
while.body.0:
  %v18 = sub i32 %arg1, 0
  %v19 = mul i32 %v18, %v11
  %v12 = add i32 0, %v19
  br label %while.end.1
while.end.1:
  %merge4 = phi i32 [ 0, %entry ], [ %v12, %while.body.0 ]
  ret i32 %merge4

}
