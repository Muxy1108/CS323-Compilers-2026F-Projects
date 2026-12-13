declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

@spl.global.a = global [12300 x i32] zeroinitializer
@spl.global.b = global [4096 x i32] zeroinitializer
@spl.global.c = global [4096 x i32] zeroinitializer
@spl.global.d = global [4096 x i32] zeroinitializer
@spl.global.cube = global [4 x [8 x [4096 x i32]]] zeroinitializer

define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v3 = call i32 @read()
  %v11 = icmp slt i32 0, 4096
  br i1 %v11, label %while.body.0, label %while.end.1
while.body.0:
  %merge0 = phi i32 [ 0, %entry ], [ %v30, %while.body.0 ]
  %v13 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %merge0
  store i32 %merge0, ptr %v13
  %v16 = getelementptr [4096 x i32], ptr @spl.global.b, i32 0, i32 %merge0
  %v19 = sub i32 %v3, %merge0
  store i32 %v19, ptr %v16
  %v21 = getelementptr [4096 x i32], ptr @spl.global.c, i32 0, i32 %merge0
  %v23 = add i32 %merge0, 1
  store i32 %v23, ptr %v21
  %v25 = getelementptr [4096 x i32], ptr @spl.global.d, i32 0, i32 %merge0
  %v28 = add i32 %v3, %merge0
  store i32 %v28, ptr %v25
  %v30 = add i32 %merge0, 1
  %v32 = icmp slt i32 %v30, 4096
  br i1 %v32, label %while.body.0, label %while.end.1
while.end.1:
  %v35 = icmp slt i32 0, %v1
  br i1 %v35, label %while.body.2, label %while.end.3
while.body.2:
  %merge21 = phi i32 [ 0, %while.end.1 ], [ %v58, %while.end.5 ]
  %merge23 = phi i32 [ 0, %while.end.1 ], [ %merge25, %while.end.5 ]
  %v38 = icmp slt i32 1, %v3
  br i1 %v38, label %while.body.4, label %while.end.5
while.body.4:
  %merge5 = phi i32 [ 1, %while.body.2 ], [ %v53, %while.body.4 ]
  %merge6 = phi i32 [ %merge23, %while.body.2 ], [ %v51, %while.body.4 ]
  %v40 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %merge5
  %v42 = sub i32 %merge5, 1
  %v43 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %v42
  %v44 = load i32, ptr %v43
  %v46 = add i32 %v44, %merge5
  store i32 %v46, ptr %v40
  %v49 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %merge5
  %v50 = load i32, ptr %v49
  %v51 = add i32 %merge6, %v50
  %v53 = add i32 %merge5, 1
  %v56 = icmp slt i32 %v53, %v3
  br i1 %v56, label %while.body.4, label %while.end.5
while.end.5:
  %merge25 = phi i32 [ %merge23, %while.body.2 ], [ %v51, %while.body.4 ]
  %v58 = add i32 %merge21, 1
  %v61 = icmp slt i32 %v58, %v1
  br i1 %v61, label %while.body.2, label %while.end.3
while.end.3:
  %merge10 = phi i32 [ 0, %while.end.1 ], [ %merge25, %while.end.5 ]
  %v64 = add i32 %merge10, 1
  %v66 = add i32 %v64, 2
  %v68 = add i32 %v66, 3
  %v69 = call i32 @write(i32 %v68)
  %v71 = sub i32 %v3, 1
  %v72 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %v71
  %v73 = load i32, ptr %v72
  %v74 = call i32 @write(i32 %v73)
  ret i32 0
}

