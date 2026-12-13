declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

@spl.global.a = global [1024 x [1024 x i32]] zeroinitializer
@spl.global.b = global [1024 x [1024 x i32]] zeroinitializer


define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v5 = icmp slt i32 0, %v1
  %v64 = getelementptr [1024 x [1024 x i32]], ptr @spl.global.a, i32 0, i32 0
  %v67 = getelementptr [1024 x i32], ptr %v64, i32 %v1
  br i1 %v5, label %while.body.0, label %while.end.1
while.body.0:
  %merge14 = phi i32 [ 0, %entry ], [ %v23, %while.end.3 ]
  %v65 = phi ptr [ %v64, %entry ], [ %v66, %while.end.3 ]
  %v59 = getelementptr [1024 x i32], ptr %v65, i32 0, i32 0
  %v62 = getelementptr i32, ptr %v59, i32 %v1
  br i1 %v5, label %while.body.2, label %while.end.3
while.body.2:
  %merge2 = phi i32 [ 0, %while.body.0 ], [ %v18, %while.body.2 ]
  %v60 = phi ptr [ %v59, %while.body.0 ], [ %v61, %while.body.2 ]
  %v16 = add i32 %merge14, %merge2
  store i32 %v16, ptr %v60
  %v18 = add i32 %merge2, 1
  %v61 = getelementptr i32, ptr %v60, i32 1
  %v63 = icmp ne ptr %v61, %v62
  br i1 %v63, label %while.body.2, label %while.end.3
while.end.3:
  %v23 = add i32 %merge14, 1
  %v66 = getelementptr [1024 x i32], ptr %v65, i32 1
  %v68 = icmp ne ptr %v66, %v67
  br i1 %v68, label %while.body.0, label %while.end.1
while.end.1:
  %v69 = getelementptr [1024 x [1024 x i32]], ptr @spl.global.b, i32 0, i32 0
  %v75 = getelementptr [1024 x i32], ptr %v69, i32 %v1
  br i1 %v5, label %while.body.4, label %while.end.5
while.body.4:
  %merge15 = phi i32 [ 0, %while.end.1 ], [ %v49, %while.end.7 ]
  %v78 = phi ptr [ %v64, %while.end.1 ], [ %v79, %while.end.7 ]
  %v72 = getelementptr [1024 x i32], ptr %v78, i32 0, i32 0
  br i1 %v5, label %while.body.6, label %while.end.7
while.body.6:
  %v70 = phi ptr [ %v69, %while.body.4 ], [ %v71, %while.body.6 ]
  %v73 = phi ptr [ %v72, %while.body.4 ], [ %v74, %while.body.6 ]
  %v37 = getelementptr [1024 x i32], ptr %v70, i32 0, i32 %merge15
  %v42 = load i32, ptr %v73
  store i32 %v42, ptr %v37
  %v71 = getelementptr [1024 x i32], ptr %v70, i32 1
  %v74 = getelementptr i32, ptr %v73, i32 1
  %v76 = icmp ne ptr %v71, %v75
  br i1 %v76, label %while.body.6, label %while.end.7
while.end.7:
  %v49 = add i32 %merge15, 1
  %v79 = getelementptr [1024 x i32], ptr %v78, i32 1
  %v81 = icmp ne ptr %v79, %v67
  br i1 %v81, label %while.body.4, label %while.end.5
while.end.5:
  %v54 = sub i32 %v1, 1
  %v55 = getelementptr [1024 x [1024 x i32]], ptr @spl.global.b, i32 0, i32 %v54
  %v56 = getelementptr [1024 x i32], ptr %v55, i32 0, i32 0
  %v57 = load i32, ptr %v56
  %v58 = call i32 @write(i32 %v57)
  ret i32 0

}
