declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)



define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v3 = call i32 @read()
  %v5 = call i32 @read()
  %v10 = icmp slt i32 0, %v1
  br i1 %v10, label %while.body.0, label %while.end.1
while.body.0:
  %merge2 = phi i32 [ 0, %entry ], [ %v58, %while.body.0 ]
  %merge1 = phi i32 [ 0, %entry ], [ %v60, %while.body.0 ]
  %v14 = mul i32 %merge1, 37
  %v15 = add i32 %v3, %v14
  %v18 = mul i32 %v15, 9
  %v19 = add i32 %v18, 11
  %v21 = mul i32 %v15, 7
  %v22 = sub i32 %v21, 5
  %v23 = sub i32 %v19, %v22
  %v26 = sext i32 %v15 to i64
  %v27 = mul i64 %v26, 2454267027
  %v28 = ashr i64 %v27, 34
  %v29 = trunc i64 %v28 to i32
  %v30 = ashr i32 %v15, 31
  %v31 = sub i32 %v29, %v30
  %v32 = add i32 %merge2, %v31
  %v35 = mul i64 %v26, 780903145
  %v36 = ashr i64 %v35, 33
  %v37 = trunc i64 %v36 to i32
  %v39 = sub i32 %v37, %v30
  %v40 = mul i32 %v39, 11
  %v41 = sub i32 %v15, %v40
  %v42 = add i32 %v32, %v41
  %v45 = sdiv i32 %v15, %v5
  %v46 = add i32 %v42, %v45
  %v49 = srem i32 %v15, %v5
  %v50 = add i32 %v46, %v49
  %v52 = mul i32 %v23, 5
  %v54 = add i32 %v52, %v15
  %v55 = add i32 %v50, %v54
  %v57 = mul i32 %v15, 2
  %v58 = sub i32 %v55, %v57
  %v60 = add i32 %merge1, 1
  %v63 = icmp slt i32 %v60, %v1
  br i1 %v63, label %while.body.0, label %while.end.1
while.end.1:
  %merge5 = phi i32 [ 0, %entry ], [ %v58, %while.body.0 ]
  %v65 = call i32 @write(i32 %merge5)
  ret i32 0

}
