declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

@spl.global.data = global [64 x i32] zeroinitializer
@spl.global.result = global [64 x i32] zeroinitializer


define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v3 = call i32 @read()
  %v8 = icmp slt i32 %v1, %v3
  %v57 = getelementptr [64 x i32], ptr @spl.global.data, i32 0, i32 %v1
  br i1 %v8, label %while.body.0, label %while.end.1
while.body.0:
  %merge0 = phi i32 [ %v1, %entry ], [ %v13, %while.body.0 ]
  %v58 = phi ptr [ %v57, %entry ], [ %v59, %while.body.0 ]
  store i32 %merge0, ptr %v58
  %v13 = add i32 %merge0, 1
  %v16 = icmp slt i32 %v13, %v3
  %v59 = getelementptr i32, ptr %v58, i32 1
  br i1 %v16, label %while.body.0, label %while.end.1
while.end.1:
  br i1 %v8, label %while.body.2, label %while.end.3
while.body.2:
  %merge5 = phi i32 [ %v1, %while.end.1 ], [ %v29, %while.body.2 ]
  %merge4 = phi i32 [ 0, %while.end.1 ], [ %v27, %while.body.2 ]
  %v61 = phi ptr [ %v57, %while.end.1 ], [ %v62, %while.body.2 ]
  %v25 = load i32, ptr %v61
  %v26 = mul i32 %v25, 3
  %v27 = add i32 %merge4, %v26
  %v29 = add i32 %merge5, 1
  %v32 = icmp slt i32 %v29, %v3
  %v62 = getelementptr i32, ptr %v61, i32 1
  br i1 %v32, label %while.body.2, label %while.end.3
while.end.3:
  %merge14 = phi i32 [ 0, %while.end.1 ], [ %v27, %while.body.2 ]
  %v63 = getelementptr [64 x i32], ptr @spl.global.result, i32 0, i32 %v1
  br i1 %v8, label %while.body.4, label %while.end.5
while.body.4:
  %merge9 = phi i32 [ %v1, %while.end.3 ], [ %v45, %while.body.4 ]
  %v64 = phi ptr [ %v63, %while.end.3 ], [ %v65, %while.body.4 ]
  %v67 = phi ptr [ %v57, %while.end.3 ], [ %v68, %while.body.4 ]
  %v41 = load i32, ptr %v67
  %v42 = mul i32 %v41, 2
  %v43 = add i32 %v42, 1
  store i32 %v43, ptr %v64
  %v45 = add i32 %merge9, 1
  %v48 = icmp slt i32 %v45, %v3
  %v65 = getelementptr i32, ptr %v64, i32 1
  %v68 = getelementptr i32, ptr %v67, i32 1
  br i1 %v48, label %while.body.4, label %while.end.5
while.end.5:
  %v50 = call i32 @write(i32 %merge14)
  %v51 = getelementptr [64 x i32], ptr @spl.global.result, i32 0, i32 1
  %v52 = load i32, ptr %v51
  %v53 = call i32 @write(i32 %v52)
  %v54 = getelementptr [64 x i32], ptr @spl.global.result, i32 0, i32 16
  %v55 = load i32, ptr %v54
  %v56 = call i32 @write(i32 %v55)
  ret i32 0

}
