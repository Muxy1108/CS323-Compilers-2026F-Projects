declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

@spl.global.data = global [4 x i32] zeroinitializer




define i32 @spl.fn.mutate(ptr %arg0, ptr %arg1) {
entry:
  %v1 = getelementptr [4 x i32], ptr %arg0, i32 0, i32 0
  %v2 = load i32, ptr %v1
  %v3 = getelementptr [4 x i32], ptr %arg1, i32 0, i32 0
  %v5 = add i32 %v2, 7
  store i32 %v5, ptr %v3
  %v7 = load i32, ptr %v1
  ret i32 %v7

}

define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v4 = getelementptr [4 x i32], ptr @spl.global.data, i32 0, i32 0
  store i32 5, ptr %v4
  %v7 = icmp slt i32 0, %v1
  %v11 = getelementptr [4 x i32], ptr @spl.global.data, i32 0, i32 1
  br i1 %v7, label %while.body.0, label %while.end.1
while.body.0:
  %merge0 = phi i32 [ 0, %entry ], [ %v66, %partial.52 ]
  %merge1 = phi i32 [ 0, %entry ], [ %v65, %partial.52 ]
  %v67 = add i32 %merge0, 1
  %v68 = icmp slt i32 %v67, %v1
  br i1 %v68, label %partial.52, label %partial.53
while.end.1:
  %merge3 = phi i32 [ 0, %entry ], [ %merge1, %partial.53 ], [ %v74, %partial.54 ]
  %v35 = load i32, ptr %v4
  %v50 = add i32 %v35, 7
  store i32 %v50, ptr %v4
  %v39 = call i32 @write(i32 %merge3)
  %v41 = call i32 @write(i32 %v35)
  %v43 = call i32 @write(i32 %v50)
  %v45 = load i32, ptr %v4
  %v46 = call i32 @write(i32 %v45)
  ret i32 0
partial.52:
  %v55 = add i32 %merge0, 2
  %v56 = add i32 %merge1, 5
  %v57 = add i32 %v56, 5
  %v58 = add i32 %v57, %v55
  %v59 = add i32 %v58, %v55
  %v61 = add i32 %v67, 2
  store i32 %v61, ptr %v11
  %v62 = add i32 %v59, 5
  %v63 = add i32 %v62, 5
  %v64 = add i32 %v63, %v61
  %v65 = add i32 %v64, %v61
  %v66 = add i32 %v67, 1
  br label %while.body.0
partial.53:
  %v69 = icmp slt i32 %merge0, %v1
  br i1 %v69, label %partial.54, label %while.end.1
partial.54:
  %v70 = add i32 %merge0, 2
  store i32 %v70, ptr %v11
  %v71 = add i32 %merge1, 5
  %v72 = add i32 %v71, 5
  %v73 = add i32 %v72, %v70
  %v74 = add i32 %v73, %v70
  br label %while.end.1

}
