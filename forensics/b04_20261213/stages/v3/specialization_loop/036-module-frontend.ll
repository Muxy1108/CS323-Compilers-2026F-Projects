declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)


define i32 @spl.fn.pick(i32 %arg0, i32 %arg1) {
entry:
  %v3 = icmp eq i32 %arg1, 0
  br i1 %v3, label %if.then.0, label %if.end.1
if.then.0:
  %v5 = sub i32 %arg0, 8
  ret i32 %v5
if.end.1:
  %v7 = icmp eq i32 %arg1, 1
  br i1 %v7, label %if.then.2, label %if.end.3
if.then.2:
  %v9 = add i32 %arg0, 1
  ret i32 %v9
if.end.3:
  %v11 = icmp eq i32 %arg1, 2
  br i1 %v11, label %if.then.4, label %if.end.5
if.then.4:
  %v13 = mul i32 %arg0, 2
  ret i32 %v13
if.end.5:
  %v15 = icmp eq i32 %arg1, 3
  br i1 %v15, label %if.then.6, label %if.end.7
if.then.6:
  %v17 = sub i32 %arg0, 3
  ret i32 %v17
if.end.7:
  %v19 = icmp eq i32 %arg1, 4
  br i1 %v19, label %if.then.8, label %if.end.9
if.then.8:
  %v21 = add i32 %arg0, 4
  ret i32 %v21
if.end.9:
  %v23 = icmp eq i32 %arg1, 5
  br i1 %v23, label %if.then.10, label %if.end.11
if.then.10:
  %v25 = sub i32 %arg0, 5
  ret i32 %v25
if.end.11:
  %v27 = icmp eq i32 %arg1, 6
  br i1 %v27, label %if.then.12, label %if.end.13
if.then.12:
  %v29 = mul i32 %arg0, 6
  ret i32 %v29
if.end.13:
  %v31 = icmp eq i32 %arg1, 7
  br i1 %v31, label %if.then.14, label %if.end.15
if.then.14:
  %v33 = mul i32 %arg0, 3
  %v34 = add i32 %v33, 1
  ret i32 %v34
if.end.15:
  ret i32 %arg0
}

define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v6 = icmp slt i32 0, %v1
  br i1 %v6, label %while.body.0, label %while.end.1
while.body.0:
  %merge1 = phi i32 [ 0, %entry ], [ %v26, %partial.18 ]
  %merge0 = phi i32 [ 0, %entry ], [ %v25, %partial.18 ]
  %v27 = add i32 %merge1, 1
  %v28 = icmp slt i32 %v27, %v1
  br i1 %v28, label %partial.18, label %partial.19
while.end.1:
  %merge3 = phi i32 [ 0, %entry ], [ %merge0, %partial.19 ], [ %v31, %partial.20 ]
  %v17 = call i32 @write(i32 %merge3)
  ret i32 0
partial.18:
  %v21 = call i32 @spl.fn.pick(i32 %merge1, i32 1)
  %v22 = add i32 %merge0, %v21
  %v24 = call i32 @spl.fn.pick(i32 %v27, i32 1)
  %v25 = add i32 %v22, %v24
  %v26 = add i32 %v27, 1
  br label %while.body.0
partial.19:
  %v29 = icmp slt i32 %merge1, %v1
  br i1 %v29, label %partial.20, label %while.end.1
partial.20:
  %v30 = call i32 @spl.fn.pick(i32 %merge1, i32 1)
  %v31 = add i32 %merge0, %v30
  br label %while.end.1
}
