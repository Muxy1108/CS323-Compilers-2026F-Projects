declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

@spl.global.data = global [4 x [8 x i32]] zeroinitializer


define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v2 = getelementptr [4 x [8 x i32]], ptr @spl.global.data, i32 0, i32 2
  %v3 = getelementptr [8 x i32], ptr %v2, i32 0, i32 3
  store i32 5, ptr %v3
  %v8 = icmp slt i32 0, %v1
  br i1 %v8, label %while.body.0, label %while.end.1
while.body.0:
  %merge1 = phi i32 [ 0, %entry ], [ %v33, %partial.21 ]
  %merge0 = phi i32 [ 0, %entry ], [ %v32, %partial.21 ]
  %v34 = add i32 %merge1, 1
  %v35 = icmp slt i32 %v34, %v1
  br i1 %v35, label %partial.21, label %partial.22
while.end.1:
  %merge3 = phi i32 [ 0, %entry ], [ %merge0, %partial.22 ], [ %v40, %partial.23 ]
  %v20 = call i32 @write(i32 %merge3)
  ret i32 0
partial.21:
  %v27 = add i32 %merge0, 5
  %v32 = add i32 %v27, 5
  %v33 = add i32 %v34, 1
  br label %while.body.0
partial.22:
  %v36 = icmp slt i32 %merge1, %v1
  br i1 %v36, label %partial.23, label %while.end.1
partial.23:
  %v39 = load i32, ptr %v3
  %v40 = add i32 %merge0, %v39
  br label %while.end.1

}
