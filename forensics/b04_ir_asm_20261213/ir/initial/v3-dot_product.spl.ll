declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

@spl.global.left = global [4096 x i32] zeroinitializer
@spl.global.right = global [4096 x i32] zeroinitializer

define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v3 = call i32 @read()
  %v6 = icmp slt i32 0, 4096
  br i1 %v6, label %while.body.0, label %while.end.1
while.body.0:
  %merge0 = phi i32 [ 0, %entry ], [ %v14, %while.body.0 ]
  %v8 = getelementptr [4096 x i32], ptr @spl.global.left, i32 0, i32 %merge0
  store i32 %merge0, ptr %v8
  %v11 = getelementptr [4096 x i32], ptr @spl.global.right, i32 0, i32 %merge0
  store i32 %merge0, ptr %v11
  %v14 = add i32 %merge0, 1
  %v16 = icmp slt i32 %v14, 4096
  br i1 %v16, label %while.body.0, label %while.end.1
while.end.1:
  %v21 = icmp slt i32 0, %v1
  br i1 %v21, label %while.body.2, label %while.end.3
while.body.2:
  %merge15 = phi i32 [ 0, %while.end.1 ], [ %v40, %while.end.5 ]
  %merge17 = phi i32 [ 0, %while.end.1 ], [ %merge18, %while.end.5 ]
  %v24 = icmp slt i32 0, %v3
  br i1 %v24, label %while.body.4, label %while.end.5
while.body.4:
  %merge4 = phi i32 [ 0, %while.body.2 ], [ %v35, %while.body.4 ]
  %merge3 = phi i32 [ %merge17, %while.body.2 ], [ %v33, %while.body.4 ]
  %v27 = getelementptr [4096 x i32], ptr @spl.global.left, i32 0, i32 %merge4
  %v28 = load i32, ptr %v27
  %v30 = getelementptr [4096 x i32], ptr @spl.global.right, i32 0, i32 %merge4
  %v31 = load i32, ptr %v30
  %v32 = mul i32 %v28, %v31
  %v33 = add i32 %merge3, %v32
  %v35 = add i32 %merge4, 1
  %v38 = icmp slt i32 %v35, %v3
  br i1 %v38, label %while.body.4, label %while.end.5
while.end.5:
  %merge18 = phi i32 [ %merge17, %while.body.2 ], [ %v33, %while.body.4 ]
  %v40 = add i32 %merge15, 1
  %v43 = icmp slt i32 %v40, %v1
  br i1 %v43, label %while.body.2, label %while.end.3
while.end.3:
  %merge8 = phi i32 [ 0, %while.end.1 ], [ %merge18, %while.end.5 ]
  %v45 = call i32 @write(i32 %merge8)
  ret i32 0
}

