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
  %v64 = getelementptr [4096 x i32], ptr @spl.global.source, i32 0, i32 0
  %v67 = getelementptr i32, ptr %v64, i32 4096
  br label %while.body.0
while.body.0:
  %merge0 = phi i32 [ 0, %entry ], [ %v11, %while.body.0 ]
  %v65 = phi ptr [ %v64, %entry ], [ %v66, %while.body.0 ]
  store i32 %merge0, ptr %v65
  %v11 = add i32 %merge0, 1
  %v66 = getelementptr i32, ptr %v65, i64 1
  %v68 = icmp ne ptr %v66, %v67
  br i1 %v68, label %while.body.0, label %while.end.1
while.end.1:
  %v17 = icmp slt i32 0, %v1
  %v20 = icmp slt i32 0, %v3
  %v60 = getelementptr i32, ptr @spl.global.target, i32 %v3
  br i1 %v17, label %while.body.2, label %while.end.3
while.body.2:
  %merge14 = phi i32 [ 0, %while.end.1 ], [ %v32, %while.end.5 ]
  br i1 %v20, label %while.body.4, label %while.end.5
while.body.4:
  %v46 = icmp sge i32 %v3, 16
  br i1 %v46, label %partial.41, label %simd.tail.43
while.end.5:
  %v32 = add i32 %merge14, 1
  %v35 = icmp slt i32 %v32, %v1
  br i1 %v35, label %while.body.2, label %while.end.3
while.end.3:
  %v37 = sub i32 %v3, 1
  %v38 = getelementptr [4096 x i32], ptr @spl.global.target, i32 0, i32 %v37
  %v39 = load i32, ptr %v38
  %v40 = call i32 @write(i32 %v39)
  ret i32 0
partial.41:
  %v44 = phi i32 [ 0, %while.body.4 ], [ %v45, %partial.41 ]
  %v47 = getelementptr [4096 x i32], ptr @spl.global.target, i32 0, i32 %v44
  %v48 = getelementptr [4096 x i32], ptr @spl.global.source, i32 0, i32 %v44
  %v49 = load <8 x i32>, ptr %v48, align 4
  store <8 x i32> %v49, ptr %v47, align 4
  %v45 = add i32 %v44, 8
  %v50 = sub i32 %v3, %v45
  %v51 = icmp sge i32 %v50, 8
  br i1 %v51, label %partial.41, label %simd.tail.42
simd.tail.42:
  %v52 = icmp slt i32 %v45, %v3
  %v58 = getelementptr i32, ptr @spl.global.target, i32 %v45
  %v62 = getelementptr i32, ptr @spl.global.source, i32 %v45
  br i1 %v52, label %simd.tail.43, label %while.end.5
simd.tail.43:
  %v55 = phi ptr [ @spl.global.source, %while.body.4 ], [ %v62, %simd.tail.42 ], [ %v63, %simd.tail.43 ]
  %v54 = phi ptr [ @spl.global.target, %while.body.4 ], [ %v58, %simd.tail.42 ], [ %v59, %simd.tail.43 ]
  %v56 = load i32, ptr %v55
  store i32 %v56, ptr %v54
  %v59 = getelementptr i32, ptr %v54, i32 1
  %v61 = icmp ne ptr %v59, %v60
  %v63 = getelementptr i32, ptr %v55, i32 1
  br i1 %v61, label %simd.tail.43, label %while.end.5

}
