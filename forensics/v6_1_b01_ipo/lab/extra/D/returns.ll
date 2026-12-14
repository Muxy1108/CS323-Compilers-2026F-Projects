declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)





define i32 @spl.fn.choose(i32 %arg0, i32 %arg1) {
entry:
  %v4 = icmp slt i32 %arg0, %arg1
  br i1 %v4, label %if.then.0, label %if.end.1
if.then.0:
  %v6 = mul i32 %arg0, 2
  %v8 = add i32 %v6, %arg1
  ret i32 %v8
if.end.1:
  %v11 = mul i32 %arg1, 2
  %v12 = sub i32 %arg0, %v11
  ret i32 %v12

}

define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v3 = call i32 @read()
  %v21 = icmp slt i32 %v1, %v3
  br i1 %v21, label %ipo.20.if.then.0, label %ipo.20.if.end.1
ipo.20.if.then.0:
  %v22 = mul i32 %v1, 2
  %v23 = add i32 %v22, %v3
  br label %ipo.20.return
ipo.20.if.end.1:
  %v24 = mul i32 %v3, 2
  %v25 = sub i32 %v1, %v24
  br label %ipo.20.return
ipo.20.return:
  %v6 = phi i32 [ %v23, %ipo.20.if.then.0 ], [ %v25, %ipo.20.if.end.1 ]
  %v7 = call i32 @write(i32 %v6)
  %v27 = icmp slt i32 %v3, %v1
  br i1 %v27, label %ipo.26.if.then.0, label %ipo.26.if.end.1
ipo.26.if.then.0:
  %v28 = mul i32 %v3, 2
  %v29 = add i32 %v28, %v1
  br label %ipo.26.return
ipo.26.if.end.1:
  %v30 = mul i32 %v1, 2
  %v31 = sub i32 %v3, %v30
  br label %ipo.26.return
ipo.26.return:
  %v10 = phi i32 [ %v29, %ipo.26.if.then.0 ], [ %v31, %ipo.26.if.end.1 ]
  %v11 = call i32 @write(i32 %v10)
  br i1 %v21, label %ipo.32.if.then.0, label %ipo.32.if.end.1
ipo.32.if.then.0:
  %v34 = mul i32 %v1, 2
  %v35 = add i32 %v34, %v3
  br label %ipo.32.return
ipo.32.if.end.1:
  %v36 = mul i32 %v3, 2
  %v37 = sub i32 %v1, %v36
  br label %ipo.32.return
ipo.32.return:
  %v14 = phi i32 [ %v35, %ipo.32.if.then.0 ], [ %v37, %ipo.32.if.end.1 ]
  br i1 %v27, label %ipo.38.if.then.0, label %ipo.38.if.end.1
ipo.38.if.then.0:
  %v40 = mul i32 %v3, 2
  %v41 = add i32 %v40, %v1
  br label %ipo.38.return
ipo.38.if.end.1:
  %v42 = mul i32 %v1, 2
  %v43 = sub i32 %v3, %v42
  br label %ipo.38.return
ipo.38.return:
  %v17 = phi i32 [ %v41, %ipo.38.if.then.0 ], [ %v43, %ipo.38.if.end.1 ]
  %v45 = icmp slt i32 %v14, %v17
  br i1 %v45, label %ipo.44.if.then.0, label %ipo.44.if.end.1
ipo.44.if.then.0:
  %v46 = mul i32 %v14, 2
  %v47 = add i32 %v46, %v17
  br label %ipo.44.return
ipo.44.if.end.1:
  %v48 = mul i32 %v17, 2
  %v49 = sub i32 %v14, %v48
  br label %ipo.44.return
ipo.44.return:
  %v18 = phi i32 [ %v47, %ipo.44.if.then.0 ], [ %v49, %ipo.44.if.end.1 ]
  %v19 = call i32 @write(i32 %v18)
  ret i32 0

}
