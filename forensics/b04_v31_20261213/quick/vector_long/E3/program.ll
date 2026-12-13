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
  %v70 = getelementptr [4096 x i32], ptr @spl.global.source, i32 0, i32 0
  %v73 = getelementptr i32, ptr %v70, i32 4096
  br label %while.body.0
while.body.0:
  %merge0 = phi i32 [ 0, %entry ], [ %v11, %while.body.0 ]
  %v71 = phi ptr [ %v70, %entry ], [ %v72, %while.body.0 ]
  store i32 %merge0, ptr %v71
  %v11 = add i32 %merge0, 1
  %v72 = getelementptr i32, ptr %v71, i64 1
  %v74 = icmp ne ptr %v72, %v73
  br i1 %v74, label %while.body.0, label %while.end.1
while.end.1:
  %v17 = icmp slt i32 0, %v1
  %v20 = icmp slt i32 0, %v3
  %v66 = getelementptr i32, ptr @spl.global.target, i32 %v3
  br i1 %v17, label %while.body.2, label %while.end.3
while.body.2:
  %merge14 = phi i32 [ 0, %while.end.1 ], [ %v34, %while.end.5 ]
  br i1 %v20, label %while.body.4, label %while.end.5
while.body.4:
  %v48 = icmp sge i32 %v3, 16
  br i1 %v48, label %partial.43, label %simd.tail.45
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
  %v46 = phi i32 [ 0, %while.body.4 ], [ %v47, %partial.43 ]
  %v49 = getelementptr [4096 x i32], ptr @spl.global.target, i32 0, i32 %v46
  %v50 = getelementptr [4096 x i32], ptr @spl.global.source, i32 0, i32 %v46
  %v51 = load <8 x i32>, ptr %v50, align 4
  %v52 = mul <8 x i32> %v51, <i32 3, i32 3, i32 3, i32 3, i32 3, i32 3, i32 3, i32 3>
  %v53 = add <8 x i32> %v52, <i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1>
  store <8 x i32> %v53, ptr %v49, align 4
  %v47 = add i32 %v46, 8
  %v54 = sub i32 %v3, %v47
  %v55 = icmp sge i32 %v54, 8
  br i1 %v55, label %partial.43, label %simd.tail.44
simd.tail.44:
  %v56 = icmp slt i32 %v47, %v3
  %v64 = getelementptr i32, ptr @spl.global.target, i32 %v47
  %v68 = getelementptr i32, ptr @spl.global.source, i32 %v47
  br i1 %v56, label %simd.tail.45, label %while.end.5
simd.tail.45:
  %v59 = phi ptr [ @spl.global.source, %while.body.4 ], [ %v68, %simd.tail.44 ], [ %v69, %simd.tail.45 ]
  %v58 = phi ptr [ @spl.global.target, %while.body.4 ], [ %v64, %simd.tail.44 ], [ %v65, %simd.tail.45 ]
  %v60 = load i32, ptr %v59
  %v61 = mul i32 %v60, 3
  %v62 = add i32 %v61, 1
  store i32 %v62, ptr %v58
  %v65 = getelementptr i32, ptr %v58, i32 1
  %v67 = icmp ne ptr %v65, %v66
  %v69 = getelementptr i32, ptr %v59, i32 1
  br i1 %v67, label %simd.tail.45, label %while.end.5

}
