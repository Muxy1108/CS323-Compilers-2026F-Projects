declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

@spl.global.source = global [4096 x i32] zeroinitializer
@spl.global.target = global [4096 x i32] zeroinitializer


define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v3 = call i32 @read()
  %v67 = getelementptr [4096 x i32], ptr @spl.global.source, i32 0, i32 0
  %v70 = getelementptr i32, ptr %v67, i32 4096
  br label %while.body.0
while.body.0:
  %merge0 = phi i32 [ 0, %entry ], [ %v11, %while.body.0 ]
  %v68 = phi ptr [ %v67, %entry ], [ %v69, %while.body.0 ]
  store i32 %merge0, ptr %v68
  %v11 = add i32 %merge0, 1
  %v69 = getelementptr i32, ptr %v68, i64 1
  %v71 = icmp ne ptr %v69, %v70
  br i1 %v71, label %while.body.0, label %while.end.1
while.end.1:
  %v17 = icmp slt i32 0, %v1
  %v20 = icmp slt i32 0, %v3
  br i1 %v17, label %while.body.2, label %while.end.3
while.body.2:
  %merge14 = phi i32 [ 0, %while.end.1 ], [ %v34, %while.end.5 ]
  br i1 %v20, label %while.body.4, label %while.end.5
while.body.4:
  %merge3 = phi i32 [ 0, %while.body.2 ], [ %v57, %partial.43 ]
  %v58 = add i32 %merge3, 1
  %v59 = icmp slt i32 %v58, %v3
  br i1 %v59, label %partial.43, label %partial.44
while.end.5:
  %v34 = add i32 %merge14, 1
  %v37 = icmp slt i32 %v34, %v1
  br i1 %v37, label %while.body.2, label %while.end.3
while.end.3:
  %v39 = sub i32 %v3, 1
  %v40 = getelementptr [4096 x i32], ptr @spl.global.target, i32 0, i32 %v39
  %v41 = load i32, ptr %v40
  %v42 = call i32 @write(i32 %v41)
  ret i32 0
partial.43:
  %v46 = getelementptr [4096 x i32], ptr @spl.global.target, i32 0, i32 %merge3
  %v47 = getelementptr [4096 x i32], ptr @spl.global.source, i32 0, i32 %merge3
  %v48 = load i32, ptr %v47
  %v49 = mul i32 %v48, 3
  %v50 = add i32 %v49, 1
  store i32 %v50, ptr %v46
  %v52 = getelementptr [4096 x i32], ptr @spl.global.target, i32 0, i32 %v58
  %v53 = getelementptr [4096 x i32], ptr @spl.global.source, i32 0, i32 %v58
  %v54 = load i32, ptr %v53
  %v55 = mul i32 %v54, 3
  %v56 = add i32 %v55, 1
  store i32 %v56, ptr %v52
  %v57 = add i32 %v58, 1
  br label %while.body.4
partial.44:
  %v60 = icmp slt i32 %merge3, %v3
  br i1 %v60, label %partial.45, label %while.end.5
partial.45:
  %v61 = getelementptr [4096 x i32], ptr @spl.global.target, i32 0, i32 %merge3
  %v62 = getelementptr [4096 x i32], ptr @spl.global.source, i32 0, i32 %merge3
  %v63 = load i32, ptr %v62
  %v64 = mul i32 %v63, 3
  %v65 = add i32 %v64, 1
  store i32 %v65, ptr %v61
  br label %while.end.5

}
