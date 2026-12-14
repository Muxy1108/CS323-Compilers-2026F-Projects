declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

@spl.global.out = global [4 x i32] zeroinitializer








define i32 @spl.fn.recur(i32 %arg0, i32 %arg1) {
entry:
  br label %tail.loop
tail.loop:
  %v12 = phi i32 [ %arg0, %entry ], [ %v6, %if.end.1 ]
  %v13 = phi i32 [ %arg1, %entry ], [ %v10, %if.end.1 ]
  %v3 = icmp sle i32 %v12, 0
  br i1 %v3, label %if.then.0, label %if.end.1
if.then.0:
  ret i32 %v13
if.end.1:
  %v6 = sub i32 %v12, 1
  %v8 = mul i32 %v13, 3
  %v10 = add i32 %v8, %v12
  br label %tail.loop

}

define i32 @spl.fn.choose(i32 %arg0, i32 %arg1) {
entry:
  %v3 = sext i32 %arg0 to i64
  %v4 = mul i64 %v3, 2863311531
  %v5 = ashr i64 %v4, 33
  %v6 = trunc i64 %v5 to i32
  %v7 = ashr i32 %arg0, 31
  %v8 = sub i32 %v6, %v7
  %v9 = mul i32 %v8, 3
  %v10 = sub i32 %arg0, %v9
  %v11 = icmp eq i32 %v10, 0
  br i1 %v11, label %if.then.0, label %if.end.1
if.then.0:
  %v12 = getelementptr [4 x i32], ptr @spl.global.out, i32 0, i32 1
  %v14 = load i32, ptr %v12
  %v15 = add i32 %v14, 1
  store i32 %v15, ptr %v12
  %v18 = add i32 %arg0, %arg1
  %v21 = add i32 %v18, %v15
  ret i32 %v21
if.end.1:
  %v24 = sub i32 %arg0, %arg1
  ret i32 %v24
}

define i32 @spl.fn.chain(i32 %arg0, i32 %arg1) {
entry:
  %v18 = sext i32 %arg0 to i64
  %v19 = mul i64 %v18, 2863311531
  %v20 = ashr i64 %v19, 33
  %v21 = trunc i64 %v20 to i32
  %v22 = ashr i32 %arg0, 31
  %v23 = sub i32 %v21, %v22
  %v24 = mul i32 %v23, 3
  %v25 = sub i32 %arg0, %v24
  %v26 = icmp eq i32 %v25, 0
  br i1 %v26, label %ipo.17.if.then.0, label %ipo.17.if.end.1
ipo.17.if.then.0:
  %v27 = getelementptr [4 x i32], ptr @spl.global.out, i32 0, i32 1
  %v28 = load i32, ptr %v27
  %v29 = add i32 %v28, 1
  store i32 %v29, ptr %v27
  %v30 = add i32 %arg0, %arg1
  %v32 = add i32 %v30, %v29
  br label %ipo.17.return
ipo.17.if.end.1:
  %v33 = sub i32 %arg0, %arg1
  br label %ipo.17.return
ipo.17.return:
  %v4 = phi i32 [ %v32, %ipo.17.if.then.0 ], [ %v33, %ipo.17.if.end.1 ]
  %v7 = mul i64 %v18, 780903145
  %v8 = ashr i64 %v7, 33
  %v9 = trunc i64 %v8 to i32
  %v11 = sub i32 %v9, %v22
  %v12 = mul i32 %v11, 11
  %v13 = sub i32 %arg0, %v12
  %v15 = call i32 @spl.fn.recur(i32 %v13, i32 %arg1)
  %v16 = add i32 %v4, %v15
  ret i32 %v16
}

define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v3 = call i32 @read()
  %v8 = icmp slt i32 0, %v1
  br i1 %v8, label %while.body.0, label %while.end.1
while.body.0:
  %merge1 = phi i32 [ 0, %entry ], [ %v18, %ipo.53.ipo.17.return ]
  %merge0 = phi i32 [ 0, %entry ], [ %v16, %ipo.53.ipo.17.return ]
  %v28 = sext i32 %merge1 to i64
  %v29 = mul i64 %v28, 2863311531
  %v30 = ashr i64 %v29, 33
  %v31 = trunc i64 %v30 to i32
  %v32 = ashr i32 %merge1, 31
  %v33 = sub i32 %v31, %v32
  %v34 = mul i32 %v33, 3
  %v35 = sub i32 %merge1, %v34
  %v36 = icmp eq i32 %v35, 0
  br i1 %v36, label %ipo.27.ipo.17.if.then.0, label %ipo.27.ipo.17.if.end.1
ipo.27.ipo.17.if.then.0:
  %v37 = getelementptr [4 x i32], ptr @spl.global.out, i32 0, i32 1
  %v38 = load i32, ptr %v37
  %v39 = add i32 %v38, 1
  store i32 %v39, ptr %v37
  %v40 = add i32 %merge1, %v3
  %v42 = add i32 %v40, %v39
  br label %ipo.27.ipo.17.return
ipo.27.ipo.17.if.end.1:
  %v43 = sub i32 %merge1, %v3
  br label %ipo.27.ipo.17.return
ipo.27.ipo.17.return:
  %v44 = phi i32 [ %v42, %ipo.27.ipo.17.if.then.0 ], [ %v43, %ipo.27.ipo.17.if.end.1 ]
  %v45 = mul i64 %v28, 780903145
  %v46 = ashr i64 %v45, 33
  %v47 = trunc i64 %v46 to i32
  %v48 = sub i32 %v47, %v32
  %v49 = mul i32 %v48, 11
  %v50 = sub i32 %merge1, %v49
  %v51 = call i32 @spl.fn.recur(i32 %v50, i32 %v3)
  %v52 = add i32 %v44, %v51
  %v13 = add i32 %merge0, %v52
  br i1 %v36, label %ipo.53.ipo.17.if.then.0, label %ipo.53.ipo.17.if.end.1
ipo.53.ipo.17.if.then.0:
  %v63 = getelementptr [4 x i32], ptr @spl.global.out, i32 0, i32 1
  %v64 = load i32, ptr %v63
  %v65 = add i32 %v64, 1
  store i32 %v65, ptr %v63
  %v66 = add i32 %merge1, 7
  %v68 = add i32 %v66, %v65
  br label %ipo.53.ipo.17.return
ipo.53.ipo.17.if.end.1:
  %v69 = sub i32 %merge1, 7
  br label %ipo.53.ipo.17.return
ipo.53.ipo.17.return:
  %v70 = phi i32 [ %v68, %ipo.53.ipo.17.if.then.0 ], [ %v69, %ipo.53.ipo.17.if.end.1 ]
  %v77 = call i32 @spl.fn.recur(i32 %v50, i32 7)
  %v78 = add i32 %v70, %v77
  %v16 = add i32 %v13, %v78
  %v18 = add i32 %merge1, 1
  %v21 = icmp slt i32 %v18, %v1
  br i1 %v21, label %while.body.0, label %while.end.1
while.end.1:
  %merge4 = phi i32 [ 0, %entry ], [ %v16, %ipo.53.ipo.17.return ]
  %v23 = call i32 @write(i32 %merge4)
  %v24 = getelementptr [4 x i32], ptr @spl.global.out, i32 0, i32 1
  %v25 = load i32, ptr %v24
  %v26 = call i32 @write(i32 %v25)
  ret i32 0
}
