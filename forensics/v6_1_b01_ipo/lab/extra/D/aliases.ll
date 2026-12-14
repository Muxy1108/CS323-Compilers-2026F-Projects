declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

@spl.global.a = global [2 x i32] zeroinitializer
@spl.global.b = global [2 x i32] zeroinitializer




define i32 @spl.fn.touch(ptr %arg0, ptr %arg1, i32 %arg2) {
entry:
  %v2 = icmp sgt i32 %arg2, 0
  br i1 %v2, label %if.then.0, label %if.end.1
if.then.0:
  %v3 = getelementptr [2 x i32], ptr %arg0, i32 0, i32 0
  %v4 = getelementptr [2 x i32], ptr %arg1, i32 0, i32 0
  %v5 = load i32, ptr %v4
  %v7 = add i32 %v5, %arg2
  store i32 %v7, ptr %v3
  %v9 = load i32, ptr %v4
  ret i32 %v9
if.end.1:
  %v10 = getelementptr [2 x i32], ptr %arg1, i32 0, i32 0
  %v11 = getelementptr [2 x i32], ptr %arg0, i32 0, i32 0
  %v12 = load i32, ptr %v11
  %v14 = sub i32 %v12, %arg2
  store i32 %v14, ptr %v10
  %v16 = load i32, ptr %v11
  ret i32 %v16

}

define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v2 = getelementptr [2 x i32], ptr @spl.global.a, i32 0, i32 0
  store i32 2, ptr %v2
  %v3 = getelementptr [2 x i32], ptr @spl.global.b, i32 0, i32 0
  store i32 10, ptr %v3
  %v31 = icmp sgt i32 %v1, 0
  br i1 %v31, label %ipo.30.if.then.0, label %ipo.30.if.end.1
ipo.30.if.then.0:
  %v35 = add i32 10, %v1
  store i32 %v35, ptr %v2
  %v36 = load i32, ptr %v3
  br label %ipo.30.return
ipo.30.if.end.1:
  %v40 = sub i32 2, %v1
  store i32 %v40, ptr %v3
  %v41 = load i32, ptr %v2
  br label %ipo.30.return
ipo.30.return:
  %v5 = phi i32 [ %v36, %ipo.30.if.then.0 ], [ %v41, %ipo.30.if.end.1 ]
  %v6 = call i32 @write(i32 %v5)
  %v8 = load i32, ptr %v2
  %v9 = call i32 @write(i32 %v8)
  br i1 %v31, label %ipo.42.if.then.0, label %ipo.42.if.end.1
ipo.42.if.then.0:
  %v46 = load i32, ptr %v2
  %v47 = add i32 %v46, %v1
  store i32 %v47, ptr %v2
  %v48 = load i32, ptr %v2
  br label %ipo.42.return
ipo.42.if.end.1:
  %v51 = load i32, ptr %v2
  %v52 = sub i32 %v51, %v1
  store i32 %v52, ptr %v2
  %v53 = load i32, ptr %v2
  br label %ipo.42.return
ipo.42.return:
  %v11 = phi i32 [ %v48, %ipo.42.if.then.0 ], [ %v53, %ipo.42.if.end.1 ]
  %v12 = call i32 @write(i32 %v11)
  %v14 = load i32, ptr %v2
  %v15 = call i32 @write(i32 %v14)
  %v17 = sub i32 0, %v1
  %v55 = icmp sgt i32 %v17, 0
  br i1 %v55, label %ipo.54.if.then.0, label %ipo.54.if.end.1
ipo.54.if.then.0:
  %v58 = load i32, ptr %v3
  %v59 = add i32 %v58, %v17
  store i32 %v59, ptr %v2
  %v60 = load i32, ptr %v3
  br label %ipo.54.return
ipo.54.if.end.1:
  %v63 = load i32, ptr %v2
  %v64 = sub i32 %v63, %v17
  store i32 %v64, ptr %v3
  %v65 = load i32, ptr %v2
  br label %ipo.54.return
ipo.54.return:
  %v18 = phi i32 [ %v60, %ipo.54.if.then.0 ], [ %v65, %ipo.54.if.end.1 ]
  %v19 = call i32 @write(i32 %v18)
  %v21 = load i32, ptr %v3
  %v22 = call i32 @write(i32 %v21)
  br i1 %v55, label %ipo.66.if.then.0, label %ipo.66.if.end.1
ipo.66.if.then.0:
  %v70 = load i32, ptr %v3
  %v71 = add i32 %v70, %v17
  store i32 %v71, ptr %v3
  %v72 = load i32, ptr %v3
  br label %ipo.66.return
ipo.66.if.end.1:
  %v75 = load i32, ptr %v3
  %v76 = sub i32 %v75, %v17
  store i32 %v76, ptr %v3
  %v77 = load i32, ptr %v3
  br label %ipo.66.return
ipo.66.return:
  %v25 = phi i32 [ %v72, %ipo.66.if.then.0 ], [ %v77, %ipo.66.if.end.1 ]
  %v26 = call i32 @write(i32 %v25)
  %v28 = load i32, ptr %v3
  %v29 = call i32 @write(i32 %v28)
  ret i32 0
}
