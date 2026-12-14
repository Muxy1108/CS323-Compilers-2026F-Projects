declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)



define i32 @main0() {
entry:
  %v4 = alloca i32
  %v5 = alloca i32
  %v1 = call i32 @read()
  %v3 = call i32 @read()
  store i32 0, ptr %v4
  store i32 0, ptr %v5
  %v8 = icmp slt i32 0, %v1
  br i1 %v8, label %while.body.0, label %while.end.1
while.body.0:
  %v9 = load i32, ptr %v4
  %v10 = lshr i32 %v9, 31
  %v11 = add i32 %v9, %v10
  %v12 = and i32 %v11, -2
  %v13 = sub i32 %v9, %v12
  %v14 = icmp eq i32 %v13, 0
  br i1 %v14, label %if.then.2, label %if.else.4
if.then.2:
  %v15 = call ptr @llvm.stacksave.p0()
  %v16 = alloca [350000 x i32]
  %v18 = load i32, ptr %v4
  %v19 = sext i32 %v18 to i64
  %v20 = mul i64 %v19, 2216757315
  %v21 = ashr i64 %v20, 36
  %v22 = trunc i64 %v21 to i32
  %v23 = ashr i32 %v18, 31
  %v24 = sub i32 %v22, %v23
  %v25 = mul i32 %v24, 31
  %v26 = sub i32 %v18, %v25
  %v28 = getelementptr [350000 x i32], ptr %v16, i32 0, i32 %v26
  %v29 = load i32, ptr %v5
  %v31 = add i32 %v29, %v18
  store i32 %v31, ptr %v28
  %v34 = icmp eq i32 %v18, %v3
  br i1 %v34, label %if.then.5, label %if.end.6
if.then.5:
  %v37 = load i32, ptr %v28
  %v38 = call i32 @write(i32 %v37)
  ret i32 0
if.end.6:
  %v41 = load i32, ptr %v28
  store i32 %v41, ptr %v5
  call void @llvm.stackrestore.p0(ptr %v15)
  br label %if.end.3
if.else.4:
  %v42 = call ptr @llvm.stacksave.p0()
  %v43 = alloca [131072 x i32]
  %v45 = load i32, ptr %v4
  %v46 = sext i32 %v45 to i64
  %v47 = mul i64 %v46, 1296593901
  %v48 = ashr i64 %v47, 36
  %v49 = trunc i64 %v48 to i32
  %v50 = ashr i32 %v45, 31
  %v51 = sub i32 %v49, %v50
  %v52 = mul i32 %v51, 53
  %v53 = sub i32 %v45, %v52
  %v55 = getelementptr [131072 x i32], ptr %v43, i32 0, i32 %v53
  %v56 = load i32, ptr %v5
  %v58 = sub i32 %v56, %v45
  store i32 %v58, ptr %v55
  %v61 = load i32, ptr %v55
  store i32 %v61, ptr %v5
  call void @llvm.stackrestore.p0(ptr %v42)
  br label %if.end.3
if.end.3:
  %v62 = load i32, ptr %v4
  %v63 = add i32 %v62, 1
  store i32 %v63, ptr %v4
  %v66 = icmp slt i32 %v63, %v1
  br i1 %v66, label %while.body.0, label %while.end.1
while.end.1:
  %v67 = load i32, ptr %v5
  %v68 = call i32 @write(i32 %v67)
  ret i32 0

}
