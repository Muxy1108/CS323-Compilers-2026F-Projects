declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

@spl.global.a = global [2 x i32] zeroinitializer
@spl.global.b = global [2 x i32] zeroinitializer








define i32 @spl.fn.score(i32 %arg0) {
entry:
  %v2 = icmp sgt i32 %arg0, 0
  br i1 %v2, label %if.then.0, label %if.end.1
if.then.0:
  %v4 = getelementptr [2 x i32], ptr @spl.global.a, i32 0, i32 1
  %v5 = load i32, ptr %v4
  %v6 = add i32 %arg0, %v5
  ret i32 %v6
if.end.1:
  %v7 = getelementptr [2 x i32], ptr @spl.global.a, i32 0, i32 1
  %v8 = load i32, ptr %v7
  ret i32 %v8

}

define i32 @spl.fn.update(ptr %arg0, ptr %arg1, i32 %arg2) {
entry:
  %v2 = icmp sgt i32 %arg2, 0
  br i1 %v2, label %if.then.0, label %if.else.2
if.then.0:
  %v3 = getelementptr [2 x i32], ptr %arg1, i32 0, i32 0
  %v4 = getelementptr [2 x i32], ptr %arg0, i32 0, i32 0
  %v5 = load i32, ptr %v4
  %v7 = add i32 %v5, %arg2
  store i32 %v7, ptr %v3
  br label %if.end.1
if.else.2:
  %v8 = getelementptr [2 x i32], ptr %arg1, i32 0, i32 0
  %v9 = getelementptr [2 x i32], ptr %arg0, i32 0, i32 0
  %v10 = load i32, ptr %v9
  %v12 = sub i32 %v10, %arg2
  store i32 %v12, ptr %v8
  br label %if.end.1
if.end.1:
  %v13 = getelementptr [2 x i32], ptr %arg1, i32 0, i32 0
  %v14 = load i32, ptr %v13
  ret i32 %v14

}

define i32 @spl.fn.relay(ptr %arg0, ptr %arg1, i32 %arg2) {
entry:
  %v4 = icmp sgt i32 %arg2, 0
  br i1 %v4, label %ipo.3.if.then.0, label %ipo.3.if.else.2
ipo.3.if.then.0:
  %v5 = getelementptr [2 x i32], ptr %arg1, i32 0, i32 0
  %v6 = getelementptr [2 x i32], ptr %arg0, i32 0, i32 0
  %v7 = load i32, ptr %v6
  %v8 = add i32 %v7, %arg2
  store i32 %v8, ptr %v5
  br label %ipo.3.if.end.1
ipo.3.if.else.2:
  %v9 = getelementptr [2 x i32], ptr %arg1, i32 0, i32 0
  %v10 = getelementptr [2 x i32], ptr %arg0, i32 0, i32 0
  %v11 = load i32, ptr %v10
  %v12 = sub i32 %v11, %arg2
  store i32 %v12, ptr %v9
  br label %ipo.3.if.end.1
ipo.3.if.end.1:
  %v13 = getelementptr [2 x i32], ptr %arg1, i32 0, i32 0
  %v14 = load i32, ptr %v13
  ret i32 %v14

}

define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v4 = getelementptr [2 x i32], ptr @spl.global.a, i32 0, i32 0
  store i32 5, ptr %v4
  %v7 = icmp slt i32 0, %v1
  br i1 %v7, label %while.body.0, label %while.end.1
while.body.0:
  %merge0 = phi i32 [ 0, %entry ], [ %v18, %ipo.52.ipo.3.if.end.1 ]
  %merge1 = phi i32 [ 0, %entry ], [ %v16, %ipo.52.ipo.3.if.end.1 ]
  %v37 = icmp sgt i32 %merge0, 0
  br i1 %v37, label %ipo.36.if.then.0, label %ipo.36.if.end.1
ipo.36.if.then.0:
  %v38 = getelementptr [2 x i32], ptr @spl.global.a, i32 0, i32 1
  %v39 = load i32, ptr %v38
  %v40 = add i32 %merge0, %v39
  br label %ipo.36.return
ipo.36.if.end.1:
  %v41 = getelementptr [2 x i32], ptr @spl.global.a, i32 0, i32 1
  %v42 = load i32, ptr %v41
  br label %ipo.36.return
ipo.36.return:
  %v10 = phi i32 [ %v40, %ipo.36.if.then.0 ], [ %v42, %ipo.36.if.end.1 ]
  %v53 = icmp sgt i32 %v10, 0
  br i1 %v53, label %ipo.52.ipo.3.if.then.0, label %ipo.52.ipo.3.if.else.2
ipo.52.ipo.3.if.then.0:
  %v54 = getelementptr [2 x i32], ptr @spl.global.b, i32 0, i32 0
  %v56 = load i32, ptr %v4
  %v57 = add i32 %v56, %v10
  store i32 %v57, ptr %v54
  br label %ipo.52.ipo.3.if.end.1
ipo.52.ipo.3.if.else.2:
  %v58 = getelementptr [2 x i32], ptr @spl.global.b, i32 0, i32 0
  %v60 = load i32, ptr %v4
  %v61 = sub i32 %v60, %v10
  store i32 %v61, ptr %v58
  br label %ipo.52.ipo.3.if.end.1
ipo.52.ipo.3.if.end.1:
  %v62 = getelementptr [2 x i32], ptr @spl.global.b, i32 0, i32 0
  %v63 = load i32, ptr %v62
  %v15 = load i32, ptr %v4
  %v16 = add i32 %merge1, %v15
  %v18 = add i32 %merge0, 1
  %v21 = icmp slt i32 %v18, %v1
  br i1 %v21, label %while.body.0, label %while.end.1
while.end.1:
  %merge3 = phi i32 [ 0, %entry ], [ %v16, %ipo.52.ipo.3.if.end.1 ]
  %v24 = load i32, ptr %v4
  %v45 = load i32, ptr %v4
  %v47 = add i32 %v45, 2
  store i32 %v47, ptr %v4
  %v27 = call i32 @write(i32 %merge3)
  %v29 = call i32 @write(i32 %v24)
  %v31 = load i32, ptr %v4
  %v32 = call i32 @write(i32 %v31)
  %v33 = getelementptr [2 x i32], ptr @spl.global.b, i32 0, i32 0
  %v34 = load i32, ptr %v33
  %v35 = call i32 @write(i32 %v34)
  ret i32 0
}
