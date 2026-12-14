declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)





define i32 @spl.fn.leaf(i32 %arg0) {
entry:
  %v2 = mul i32 %arg0, 3
  %v3 = add i32 %v2, 1
  %v4 = mul i32 %v3, 3
  %v5 = add i32 %v4, 2
  %v6 = mul i32 %v5, 3
  %v7 = add i32 %v6, 3
  %v8 = mul i32 %v7, 3
  %v9 = add i32 %v8, 4
  %v10 = mul i32 %v9, 3
  %v11 = add i32 %v10, 5
  %v12 = mul i32 %v11, 3
  %v13 = add i32 %v12, 6
  %v14 = mul i32 %v13, 3
  %v15 = add i32 %v14, 7
  %v16 = mul i32 %v15, 3
  %v17 = add i32 %v16, 8
  %v18 = mul i32 %v17, 3
  %v19 = add i32 %v18, 9
  %v20 = mul i32 %v19, 3
  %v21 = add i32 %v20, 10
  %v22 = mul i32 %v21, 3
  %v23 = add i32 %v22, 11
  %v24 = mul i32 %v23, 3
  %v25 = add i32 %v24, 12
  %v26 = mul i32 %v25, 3
  %v27 = add i32 %v26, 13
  ret i32 %v27

}

define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v6 = icmp slt i32 0, %v1
  br i1 %v6, label %while.body.0, label %while.end.1
while.body.0:
  %merge1 = phi i32 [ 0, %entry ], [ %v12, %while.body.0 ]
  %merge0 = phi i32 [ 0, %entry ], [ %v10, %while.body.0 ]
  %v18 = mul i32 %merge1, 3
  %v19 = add i32 %v18, 1
  %v21 = mul i32 %v19, 3
  %v23 = add i32 %v21, 2
  %v25 = mul i32 %v23, 3
  %v27 = add i32 %v25, 3
  %v29 = mul i32 %v27, 3
  %v31 = add i32 %v29, 4
  %v33 = mul i32 %v31, 3
  %v35 = add i32 %v33, 5
  %v37 = mul i32 %v35, 3
  %v39 = add i32 %v37, 6
  %v41 = mul i32 %v39, 3
  %v43 = add i32 %v41, 7
  %v45 = mul i32 %v43, 3
  %v47 = add i32 %v45, 8
  %v49 = mul i32 %v47, 3
  %v51 = add i32 %v49, 9
  %v53 = mul i32 %v51, 3
  %v55 = add i32 %v53, 10
  %v57 = mul i32 %v55, 3
  %v59 = add i32 %v57, 11
  %v61 = mul i32 %v59, 3
  %v63 = add i32 %v61, 12
  %v65 = mul i32 %v63, 3
  %v67 = add i32 %v65, 13
  %v10 = add i32 %merge0, %v67
  %v12 = add i32 %merge1, 1
  %v15 = icmp slt i32 %v12, %v1
  br i1 %v15, label %while.body.0, label %while.end.1
while.end.1:
  %merge3 = phi i32 [ 0, %entry ], [ %v10, %while.body.0 ]
  %v17 = call i32 @write(i32 %merge3)
  ret i32 0

}
