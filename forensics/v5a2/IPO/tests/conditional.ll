declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

@spl.global.a = global [32 x i32] zeroinitializer


define i32 @main0() {
entry:
  %v3 = call i32 @read()
  %v40 = getelementptr [32 x i32], ptr @spl.global.a, i32 0, i32 0
  %v43 = getelementptr i32, ptr %v40, i32 32
  br label %while.body.0
while.body.0:
  %merge0 = phi i32 [ 0, %entry ], [ %v11, %while.body.0 ]
  %v41 = phi ptr [ %v40, %entry ], [ %v42, %while.body.0 ]
  store i32 %merge0, ptr %v41
  %v11 = add i32 %merge0, 1
  %v42 = getelementptr i32, ptr %v41, i32 1
  %v44 = icmp ne ptr %v42, %v43
  br i1 %v44, label %while.body.0, label %while.end.1
while.end.1:
  %v16 = icmp sgt i32 %v3, 0
  %v45 = getelementptr [32 x i32], ptr @spl.global.a, i32 0, i32 %v3
  br i1 %v16, label %while.body.2, label %while.end.3
while.body.2:
  %merge3 = phi i32 [ %v3, %while.end.1 ], [ %v35, %if.end.5 ]
  %merge4 = phi i32 [ 0, %while.end.1 ], [ %merge10, %if.end.5 ]
  %merge2 = phi i32 [ 0, %while.end.1 ], [ %v25, %if.end.5 ]
  %v46 = phi ptr [ %v45, %while.end.1 ], [ %v47, %if.end.5 ]
  %v20 = load i32, ptr %v46
  %v21 = add i32 %merge2, %v20
  %v23 = getelementptr [32 x i32], ptr @spl.global.a, i32 0, i32 %merge4
  %v24 = load i32, ptr %v23
  %v25 = add i32 %v21, %v24
  %v27 = lshr i32 %merge3, 31
  %v28 = add i32 %merge3, %v27
  %v29 = and i32 %v28, -2
  %v30 = sub i32 %merge3, %v29
  %v31 = icmp eq i32 %v30, 0
  br i1 %v31, label %if.then.4, label %if.end.5
if.then.4:
  %v33 = add i32 %merge4, 1
  br label %if.end.5
if.end.5:
  %merge10 = phi i32 [ %merge4, %while.body.2 ], [ %v33, %if.then.4 ]
  %v35 = sub i32 %merge3, 1
  %v37 = icmp sgt i32 %v35, 0
  %v47 = getelementptr i32, ptr %v46, i32 -1
  br i1 %v37, label %while.body.2, label %while.end.3
while.end.3:
  %merge7 = phi i32 [ 0, %while.end.1 ], [ %v25, %if.end.5 ]
  %v39 = call i32 @write(i32 %merge7)
  ret i32 0

}
