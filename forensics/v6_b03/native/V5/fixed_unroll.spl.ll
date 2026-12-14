declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

@spl.global.matrix = global [2 x [4 x i32]] zeroinitializer


define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v3 = call i32 @read()
  %v8 = icmp slt i32 0, %v1
  br i1 %v8, label %while.body.0, label %while.end.1
while.body.0:
  %merge0 = phi i32 [ 0, %entry ], [ %v39, %while.end.3 ]
  %merge13 = phi i32 [ 0, %entry ], [ %v33, %while.end.3 ]
  %v11 = lshr i32 %merge0, 31
  %v12 = add i32 %merge0, %v11
  %v13 = and i32 %v12, -2
  %v14 = sub i32 %merge0, %v13
  %v19 = getelementptr [2 x [4 x i32]], ptr @spl.global.matrix, i32 0, i32 %v14
  %v24 = add i32 %v3, %merge0
  %v53 = getelementptr [4 x i32], ptr %v19, i32 0, i32 0
  %v59 = getelementptr i32, ptr %v53, i32 4
  br label %while.body.2
while.body.2:
  %merge5 = phi i32 [ %merge13, %while.body.0 ], [ %v33, %while.body.2 ]
  %merge2 = phi i32 [ 0, %while.body.0 ], [ %v35, %while.body.2 ]
  %v54 = phi ptr [ %v53, %while.body.0 ], [ %v55, %while.body.2 ]
  %v57 = phi ptr [ %v53, %while.body.0 ], [ %v58, %while.body.2 ]
  %v26 = add i32 %v24, %merge2
  store i32 %v26, ptr %v54
  %v32 = load i32, ptr %v57
  %v33 = add i32 %merge5, %v32
  %v35 = add i32 %merge2, 1
  %v55 = getelementptr i32, ptr %v54, i32 1
  %v58 = getelementptr i32, ptr %v57, i32 1
  %v60 = icmp ne ptr %v55, %v59
  br i1 %v60, label %while.body.2, label %while.end.3
while.end.3:
  %v39 = add i32 %merge0, 1
  %v42 = icmp slt i32 %v39, %v1
  br i1 %v42, label %while.body.0, label %while.end.1
while.end.1:
  %merge8 = phi i32 [ 0, %entry ], [ %v33, %while.end.3 ]
  %v44 = call i32 @write(i32 %merge8)
  %v45 = getelementptr [2 x [4 x i32]], ptr @spl.global.matrix, i32 0, i32 0
  %v46 = getelementptr [4 x i32], ptr %v45, i32 0, i32 0
  %v47 = load i32, ptr %v46
  %v48 = call i32 @write(i32 %v47)
  %v49 = getelementptr [2 x [4 x i32]], ptr @spl.global.matrix, i32 0, i32 1
  %v50 = getelementptr [4 x i32], ptr %v49, i32 0, i32 3
  %v51 = load i32, ptr %v50
  %v52 = call i32 @write(i32 %v51)
  ret i32 0

}
