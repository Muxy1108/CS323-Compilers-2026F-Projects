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
  %v44 = add i32 0, 1
  %v48 = getelementptr [8 x [8 x i32]], ptr @spl.global.matrix, i32 0, i32 2
  %v49 = add i32 2, 1
  %v53 = getelementptr [8 x [8 x i32]], ptr @spl.global.matrix, i32 0, i32 4
  %v54 = add i32 4, 1
  %v45 = getelementptr [8 x i32], ptr %v43, i32 0, i32 %v44
  %v50 = getelementptr [8 x i32], ptr %v48, i32 0, i32 %v49
  %v55 = getelementptr [8 x i32], ptr %v53, i32 0, i32 %v54
  br i1 %v6, label %while.body.0, label %while.end.1
while.body.0:
  %merge11 = phi i32 [ 0, %entry ], [ %v37, %while.end.5 ]
  %merge16 = phi i32 [ 0, %entry ], [ %v74, %while.end.5 ]
  br label %while.body.2
while.body.2:
  %v46 = add i32 %merge11, 0
  store i32 %v46, ptr %v45
  %v51 = add i32 %merge11, 2
  store i32 %v51, ptr %v50
  %v56 = add i32 %merge11, 4
  store i32 %v56, ptr %v55
  br label %while.end.3
while.end.3:
  br label %while.body.4
while.body.4:
  %v62 = add i32 %merge16, %v56
  %v68 = add i32 %v62, %v51
  %v74 = add i32 %v68, %v46
  br label %while.end.5
while.end.5:
  %v37 = add i32 %merge11, 1
  %v40 = icmp slt i32 %v37, %v1
  br i1 %v40, label %while.body.0, label %while.end.1
while.end.1:
  %merge6 = phi i32 [ 0, %entry ], [ %v74, %while.end.5 ]
  %v42 = call i32 @write(i32 %merge6)
  ret i32 0
}
