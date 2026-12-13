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
  %v72 = getelementptr [4096 x i32], ptr @spl.global.source, i32 0, i32 0
  %v75 = getelementptr i32, ptr %v72, i32 4096
  br label %while.body.0
while.body.0:
  %merge0 = phi i32 [ 0, %entry ], [ %v11, %while.body.0 ]
  %v73 = phi ptr [ %v72, %entry ], [ %v74, %while.body.0 ]
  store i32 %merge0, ptr %v73
  %v11 = add i32 %merge0, 1
  %v74 = getelementptr i32, ptr %v73, i64 1
  %v76 = icmp ne ptr %v74, %v75
  br i1 %v76, label %while.body.0, label %while.end.1
while.end.1:
  %v17 = icmp slt i32 0, %v1
  %v20 = icmp slt i32 0, %v3
  br i1 %v17, label %while.body.2, label %while.end.3
while.body.2:
  %merge14 = phi i32 [ 0, %while.end.1 ], [ %v34, %while.end.5 ]
  br i1 %v20, label %while.body.4, label %while.end.5
while.body.4:
  %v46 = phi i32 [ 0, %while.body.2 ], [ %v47, %partial.43 ]
  %v48 = sub i32 %v3, %v46
  %v49 = icmp sge i32 %v48, 8
  %v50 = ptrtoint ptr @spl.global.source to i64
  %v51 = and i64 %v50, 15
  %v52 = icmp eq i64 %v51, 0
  %v53 = ptrtoint ptr @spl.global.target to i64
  %v54 = and i64 %v53, 15
  %v55 = icmp eq i64 %v54, 0
  %v56 = and i1 %v52, %v55
  %v57 = and i1 %v49, %v56
  br i1 %v57, label %partial.43, label %partial.44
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
  %v58 = getelementptr [4096 x i32], ptr @spl.global.target, i32 0, i32 %v46
  %v59 = getelementptr [4096 x i32], ptr @spl.global.source, i32 0, i32 %v46
  %v60 = load <8 x i32>, ptr %v59, align 16
  %v61 = mul <8 x i32> %v60, <i32 3, i32 3, i32 3, i32 3, i32 3, i32 3, i32 3, i32 3>
  %v62 = add <8 x i32> %v61, <i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1>
  store <8 x i32> %v62, ptr %v58, align 16
  %v47 = add i32 %v46, 8
  br label %while.body.4
partial.44:
  %v63 = phi i32 [ %v46, %while.body.4 ], [ %v71, %partial.45 ]
  %v65 = icmp slt i32 %v63, %v3
  br i1 %v65, label %partial.45, label %while.end.5
partial.45:
  %v66 = getelementptr [4096 x i32], ptr @spl.global.target, i32 0, i32 %v63
  %v67 = getelementptr [4096 x i32], ptr @spl.global.source, i32 0, i32 %v63
  %v68 = load i32, ptr %v67
  %v69 = mul i32 %v68, 3
  %v70 = add i32 %v69, 1
  store i32 %v70, ptr %v66
  %v71 = add i32 %v63, 1
  br label %partial.44

}
