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
  %merge13 = phi i32 [ 0, %entry ], [ %v87, %while.end.3 ]
  %v11 = lshr i32 %merge0, 31
  %v12 = add i32 %merge0, %v11
  %v13 = and i32 %v12, -2
  %v14 = sub i32 %merge0, %v13
  br label %while.body.2
while.body.2:
  %v53 = getelementptr [2 x [4 x i32]], ptr @spl.global.matrix, i32 0, i32 %v14
  %v54 = getelementptr [4 x i32], ptr %v53, i32 0, i32 0
  %v55 = add i32 %v3, %merge0
  %v56 = add i32 %v55, 0
  store i32 %v56, ptr %v54
  %v60 = add i32 %merge13, %v56
  %v63 = getelementptr [4 x i32], ptr %v53, i32 0, i32 1
  %v65 = add i32 %v55, 1
  store i32 %v65, ptr %v63
  %v69 = add i32 %v60, %v65
  %v72 = getelementptr [4 x i32], ptr %v53, i32 0, i32 2
  %v74 = add i32 %v55, 2
  store i32 %v74, ptr %v72
  %v78 = add i32 %v69, %v74
  %v81 = getelementptr [4 x i32], ptr %v53, i32 0, i32 3
  %v83 = add i32 %v55, 3
  store i32 %v83, ptr %v81
  %v87 = add i32 %v78, %v83
  br label %while.end.3
while.end.3:
  %v39 = add i32 %merge0, 1
  %v42 = icmp slt i32 %v39, %v1
  br i1 %v42, label %while.body.0, label %while.end.1
while.end.1:
  %merge8 = phi i32 [ 0, %entry ], [ %v87, %while.end.3 ]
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
