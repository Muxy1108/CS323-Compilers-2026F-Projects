declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

@spl.global.data = global [2 x i32] zeroinitializer

define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v6 = icmp slt i32 0, %v1
  br i1 %v6, label %while.body.0, label %while.end.1
while.body.0:
  %merge0 = phi i32 [ 0, %entry ], [ %v76, %partial.46 ]
  %merge1 = phi i32 [ 0, %entry ], [ %v75, %partial.46 ]
  %v77 = add i32 %merge0, 1
  %v78 = icmp slt i32 %v77, %v1
  br i1 %v78, label %partial.46, label %partial.47
while.end.1:
  %merge3 = phi i32 [ 0, %entry ], [ %merge1, %partial.47 ], [ %v92, %partial.48 ]
  %v39 = call i32 @write(i32 %merge3)
  %v40 = getelementptr [2 x i32], ptr @spl.global.data, i32 0, i32 0
  %v41 = load i32, ptr %v40
  %v42 = call i32 @write(i32 %v41)
  %v43 = getelementptr [2 x i32], ptr @spl.global.data, i32 0, i32 1
  %v44 = load i32, ptr %v43
  %v45 = call i32 @write(i32 %v44)
  ret i32 0
partial.46:
  %v49 = lshr i32 %merge0, 31
  %v50 = add i32 %merge0, %v49
  %v51 = and i32 %v50, -2
  %v52 = sub i32 %merge0, %v51
  %v53 = getelementptr [2 x i32], ptr @spl.global.data, i32 0, i32 %v52
  store i32 %merge0, ptr %v53
  %v55 = add i32 %merge0, 10
  store i32 %v55, ptr %v53
  %v60 = add i32 %merge1, %v55
  %v61 = add i32 %v60, %v55
  %v63 = lshr i32 %v77, 31
  %v64 = add i32 %v77, %v63
  %v65 = and i32 %v64, -2
  %v66 = sub i32 %v77, %v65
  %v67 = getelementptr [2 x i32], ptr @spl.global.data, i32 0, i32 %v66
  store i32 %v77, ptr %v67
  %v69 = add i32 %v77, 10
  store i32 %v69, ptr %v67
  %v74 = add i32 %v61, %v69
  %v75 = add i32 %v74, %v69
  %v76 = add i32 %v77, 1
  br label %while.body.0
partial.47:
  %v79 = icmp slt i32 %merge0, %v1
  br i1 %v79, label %partial.48, label %while.end.1
partial.48:
  %v80 = lshr i32 %merge0, 31
  %v81 = add i32 %merge0, %v80
  %v82 = and i32 %v81, -2
  %v83 = sub i32 %merge0, %v82
  %v84 = getelementptr [2 x i32], ptr @spl.global.data, i32 0, i32 %v83
  store i32 %merge0, ptr %v84
  %v86 = add i32 %merge0, 10
  store i32 %v86, ptr %v84
  %v91 = add i32 %merge1, %v86
  %v92 = add i32 %v91, %v86
  br label %while.end.1
}
