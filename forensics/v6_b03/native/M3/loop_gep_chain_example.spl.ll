declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

@spl.global.matrix = global [8 x [8 x i32]] zeroinitializer


define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v6 = icmp slt i32 0, %v1
  %v43 = getelementptr [8 x [8 x i32]], ptr @spl.global.matrix, i32 0, i32 0
  %v46 = getelementptr [8 x [8 x i32]], ptr @spl.global.matrix, i32 0, i32 4
  br i1 %v6, label %while.body.0, label %while.end.1
while.body.0:
  %merge11 = phi i32 [ 0, %entry ], [ %v37, %while.end.5 ]
  %merge16 = phi i32 [ 0, %entry ], [ %v31, %while.end.5 ]
  br label %while.body.2
while.body.2:
  %merge0 = phi i32 [ 0, %while.body.0 ], [ %v19, %while.body.2 ]
  %v44 = phi ptr [ %v43, %while.body.0 ], [ %v45, %while.body.2 ]
  %v13 = add i32 %merge0, 1
  %v14 = getelementptr [8 x i32], ptr %v44, i32 0, i32 %v13
  %v17 = add i32 %merge11, %merge0
  store i32 %v17, ptr %v14
  %v19 = add i32 %merge0, 2
  %v21 = icmp slt i32 %v19, 6
  %v45 = getelementptr [8 x i32], ptr %v44, i32 2
  br i1 %v21, label %while.body.2, label %while.end.3
while.end.3:
  br label %while.body.4
while.body.4:
  %merge2 = phi i32 [ %merge16, %while.end.3 ], [ %v31, %while.body.4 ]
  %merge3 = phi i32 [ 4, %while.end.3 ], [ %v33, %while.body.4 ]
  %v47 = phi ptr [ %v46, %while.end.3 ], [ %v48, %while.body.4 ]
  %v28 = add i32 %merge3, 1
  %v29 = getelementptr [8 x i32], ptr %v47, i32 0, i32 %v28
  %v30 = load i32, ptr %v29
  %v31 = add i32 %merge2, %v30
  %v33 = sub i32 %merge3, 2
  %v35 = icmp sge i32 %v33, 0
  %v48 = getelementptr [8 x i32], ptr %v47, i32 -2
  br i1 %v35, label %while.body.4, label %while.end.5
while.end.5:
  %v37 = add i32 %merge11, 1
  %v40 = icmp slt i32 %v37, %v1
  br i1 %v40, label %while.body.0, label %while.end.1
while.end.1:
  %merge6 = phi i32 [ 0, %entry ], [ %v31, %while.end.5 ]
  %v42 = call i32 @write(i32 %merge6)
  ret i32 0

}
