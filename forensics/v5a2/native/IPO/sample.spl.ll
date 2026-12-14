declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)



define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v3 = call i32 @read()
  %v8 = icmp slt i32 0, %v1
  br i1 %v8, label %while.body.0, label %while.end.1
while.body.0:
  %merge0 = phi i32 [ %v3, %entry ], [ %v28, %while.body.0 ]
  %merge1 = phi i32 [ 0, %entry ], [ %v41, %while.body.0 ]
  %merge2 = phi i32 [ 0, %entry ], [ %v39, %while.body.0 ]
  %v10 = mul i32 %merge0, 17
  %v12 = sext i32 %merge1 to i64
  %v13 = mul i64 %v12, 354224107
  %v14 = ashr i64 %v13, 35
  %v15 = trunc i64 %v14 to i32
  %v16 = ashr i32 %merge1, 31
  %v17 = sub i32 %v15, %v16
  %v18 = mul i32 %v17, 97
  %v19 = sub i32 %merge1, %v18
  %v20 = add i32 %v10, %v19
  %v21 = sext i32 %v20 to i64
  %v22 = mul i64 %v21, 175916583
  %v23 = ashr i64 %v22, 44
  %v24 = trunc i64 %v23 to i32
  %v25 = ashr i32 %v20, 31
  %v26 = sub i32 %v24, %v25
  %v27 = mul i32 %v26, 100003
  %v28 = sub i32 %v20, %v27
  %v31 = add i32 %merge2, %v28
  %v32 = sext i32 %v31 to i64
  %v33 = mul i64 %v32, 175916583
  %v34 = ashr i64 %v33, 44
  %v35 = trunc i64 %v34 to i32
  %v36 = ashr i32 %v31, 31
  %v37 = sub i32 %v35, %v36
  %v38 = mul i32 %v37, 100003
  %v39 = sub i32 %v31, %v38
  %v41 = add i32 %merge1, 1
  %v44 = icmp slt i32 %v41, %v1
  br i1 %v44, label %while.body.0, label %while.end.1
while.end.1:
  %merge4 = phi i32 [ 0, %entry ], [ %v39, %while.body.0 ]
  %v46 = call i32 @write(i32 %merge4)
  ret i32 0

}
