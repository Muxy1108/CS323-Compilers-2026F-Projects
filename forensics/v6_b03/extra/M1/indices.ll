declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

@spl.global.a = global [2 x [4 x i32]] zeroinitializer


define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v6 = icmp slt i32 0, %v1
  %v14 = getelementptr [2 x [4 x i32]], ptr @spl.global.a, i32 0, i32 0
  %v33 = getelementptr [2 x [4 x i32]], ptr @spl.global.a, i32 0, i32 1
  br i1 %v6, label %while.body.0, label %while.end.1
while.body.0:
  %merge0 = phi i32 [ 0, %entry ], [ %v48, %if.end.3 ]
  %merge9 = phi i32 [ 0, %entry ], [ %v46, %if.end.3 ]
  %v9 = ashr i32 %merge0, 31
  %v10 = and i32 %v9, 3
  %v11 = add i32 %merge0, %v10
  %v12 = and i32 %v11, -4
  %v13 = sub i32 %merge0, %v12
  %v16 = getelementptr [4 x i32], ptr %v14, i32 0, i32 %v13
  store i32 %merge0, ptr %v16
  %v19 = lshr i32 %merge0, 31
  %v20 = add i32 %merge0, %v19
  %v21 = and i32 %v20, -2
  %v22 = sub i32 %merge0, %v21
  %v23 = icmp ne i32 %v22, 0
  br i1 %v23, label %if.then.2, label %if.end.3
if.then.2:
  %v26 = add i32 %merge0, 4
  %v27 = ashr i32 %v26, 31
  %v28 = and i32 %v27, 3
  %v29 = add i32 %v26, %v28
  %v30 = and i32 %v29, -4
  %v31 = sub i32 %v26, %v30
  %v32 = getelementptr [4 x i32], ptr %v14, i32 0, i32 %v31
  store i32 100, ptr %v32
  br label %if.end.3
if.end.3:
  %v35 = getelementptr [4 x i32], ptr %v33, i32 0, i32 %v13
  store i32 2, ptr %v35
  %v40 = load i32, ptr %v16
  %v41 = add i32 %merge9, %v40
  %v45 = load i32, ptr %v35
  %v46 = add i32 %v41, %v45
  %v48 = add i32 %merge0, 1
  %v51 = icmp slt i32 %v48, %v1
  br i1 %v51, label %while.body.0, label %while.end.1
while.end.1:
  %merge6 = phi i32 [ 0, %entry ], [ %v46, %if.end.3 ]
  %v53 = call i32 @write(i32 %merge6)
  ret i32 0

}
