declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)







define i32 @spl.fn.score(i32 %arg0) {
entry:
  %v2 = icmp sgt i32 %arg0, 5
  br i1 %v2, label %if.then.0, label %if.end.1
if.then.0:
  %v4 = sub i32 %arg0, 3
  ret i32 %v4
if.end.1:
  %v6 = add i32 %arg0, 4
  ret i32 %v6

}

define i32 @spl.fn.run(i32 %arg0, i32 %arg1) {
entry:
  %v5 = icmp slt i32 %arg0, %arg1
  br i1 %v5, label %if.then.0, label %if.else.2
if.then.0:
  %v19 = icmp sgt i32 %arg1, 5
  br i1 %v19, label %ipo.18.if.then.0, label %ipo.18.if.end.1
ipo.18.if.then.0:
  %v20 = sub i32 %arg1, 3
  br label %ipo.18.return
ipo.18.if.end.1:
  %v21 = add i32 %arg1, 4
  br label %ipo.18.return
ipo.18.return:
  %v7 = phi i32 [ %v20, %ipo.18.if.then.0 ], [ %v21, %ipo.18.if.end.1 ]
  %v23 = icmp sgt i32 %arg0, 5
  br i1 %v23, label %ipo.22.if.then.0, label %ipo.22.if.end.1
ipo.22.if.then.0:
  %v24 = sub i32 %arg0, 3
  br label %ipo.22.return
ipo.22.if.end.1:
  %v25 = add i32 %arg0, 4
  br label %ipo.22.return
ipo.22.return:
  %v9 = phi i32 [ %v24, %ipo.22.if.then.0 ], [ %v25, %ipo.22.if.end.1 ]
  %v10 = add i32 %v7, %v9
  br label %if.end.1
if.else.2:
  %v27 = icmp sgt i32 %arg0, 5
  br i1 %v27, label %ipo.26.if.then.0, label %ipo.26.if.end.1
ipo.26.if.then.0:
  %v28 = sub i32 %arg0, 3
  br label %ipo.26.return
ipo.26.if.end.1:
  %v29 = add i32 %arg0, 4
  br label %ipo.26.return
ipo.26.return:
  %v12 = phi i32 [ %v28, %ipo.26.if.then.0 ], [ %v29, %ipo.26.if.end.1 ]
  %v31 = icmp sgt i32 %arg1, 5
  br i1 %v31, label %ipo.30.if.then.0, label %ipo.30.if.end.1
ipo.30.if.then.0:
  %v32 = sub i32 %arg1, 3
  br label %ipo.30.return
ipo.30.if.end.1:
  %v33 = add i32 %arg1, 4
  br label %ipo.30.return
ipo.30.return:
  %v14 = phi i32 [ %v32, %ipo.30.if.then.0 ], [ %v33, %ipo.30.if.end.1 ]
  %v15 = sub i32 %v12, %v14
  br label %if.end.1
if.end.1:
  %merge4 = phi i32 [ %v10, %ipo.22.return ], [ %v15, %ipo.30.return ]
  %v17 = mul i32 %merge4, 2
  ret i32 %v17

}

define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v3 = call i32 @read()
  %v6 = call i32 @spl.fn.run(i32 %v1, i32 %v3)
  %v7 = call i32 @write(i32 %v6)
  %v10 = call i32 @spl.fn.run(i32 %v3, i32 %v1)
  %v11 = call i32 @write(i32 %v10)
  ret i32 0

}
