declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

@spl.global.a = global [128 x i32] zeroinitializer


define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v3 = call i32 @read()
  %v10 = icmp slt i32 0, %v1
  br i1 %v10, label %while.body.0, label %while.end.1
while.body.0:
  %merge0 = phi i32 [ %v3, %entry ], [ %v48, %partial.35 ]
  %merge2 = phi i32 [ 0, %entry ], [ %v49, %partial.35 ]
  %merge3 = phi i32 [ 0, %entry ], [ %v47, %partial.35 ]
  %v50 = add i32 %merge2, 1
  %v51 = icmp slt i32 %v50, %v1
  br i1 %v51, label %partial.35, label %partial.36
while.end.1:
  %merge6 = phi i32 [ %v3, %entry ], [ %merge0, %partial.36 ], [ %v57, %partial.37 ]
  %merge5 = phi i32 [ 0, %entry ], [ %merge3, %partial.36 ], [ %v56, %partial.37 ]
  %v32 = call i32 @write(i32 %merge5)
  %v34 = call i32 @write(i32 %merge6)
  ret i32 0
partial.35:
  %v38 = sub i32 %merge0, %v3
  %v39 = getelementptr [128 x i32], ptr @spl.global.a, i32 0, i32 %v38
  %v40 = mul i32 %merge2, 3
  store i32 %v40, ptr %v39
  %v41 = add i32 %merge3, %v40
  %v42 = add i32 %merge0, 1
  %v44 = sub i32 %v42, %v3
  %v45 = getelementptr [128 x i32], ptr @spl.global.a, i32 0, i32 %v44
  %v46 = mul i32 %v50, 3
  store i32 %v46, ptr %v45
  %v47 = add i32 %v41, %v46
  %v48 = add i32 %v42, 1
  %v49 = add i32 %v50, 1
  br label %while.body.0
partial.36:
  %v52 = icmp slt i32 %merge2, %v1
  br i1 %v52, label %partial.37, label %while.end.1
partial.37:
  %v53 = sub i32 %merge0, %v3
  %v54 = getelementptr [128 x i32], ptr @spl.global.a, i32 0, i32 %v53
  %v55 = mul i32 %merge2, 3
  store i32 %v55, ptr %v54
  %v56 = add i32 %merge3, %v55
  %v57 = add i32 %merge0, 1
  br label %while.end.1

}
