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
  %v69 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 0
  %v72 = getelementptr [4096 x i32], ptr @spl.global.b, i32 0, i32 0
  %v75 = getelementptr [4096 x i32], ptr @spl.global.c, i32 0, i32 0
  %v78 = getelementptr [4096 x i32], ptr @spl.global.d, i32 0, i32 0
  %v81 = getelementptr i32, ptr %v69, i32 4096
  br label %while.body.0
while.body.0:
  %merge0 = phi i32 [ 0, %entry ], [ %v23, %while.body.0 ]
  %v70 = phi ptr [ %v69, %entry ], [ %v71, %while.body.0 ]
  %v73 = phi ptr [ %v72, %entry ], [ %v74, %while.body.0 ]
  %v76 = phi ptr [ %v75, %entry ], [ %v77, %while.body.0 ]
  %v79 = phi ptr [ %v78, %entry ], [ %v80, %while.body.0 ]
  store i32 %merge0, ptr %v70
  %v19 = sub i32 %v3, %merge0
  store i32 %v19, ptr %v73
  %v23 = add i32 %merge0, 1
  store i32 %v23, ptr %v76
  %v28 = add i32 %v3, %merge0
  store i32 %v28, ptr %v79
  %v71 = getelementptr i32, ptr %v70, i32 1
  %v74 = getelementptr i32, ptr %v73, i32 1
  %v77 = getelementptr i32, ptr %v76, i32 1
  %v80 = getelementptr i32, ptr %v79, i32 1
  %v82 = icmp ne ptr %v71, %v81
  br i1 %v82, label %while.body.0, label %while.end.1
while.end.1:
  %v35 = icmp slt i32 0, %v1
  %v38 = icmp slt i32 1, %v3
  br i1 %v35, label %while.body.2, label %while.end.3
while.body.2:
  %merge21 = phi i32 [ 0, %while.end.1 ], [ %v52, %while.end.5 ]
  %merge23 = phi i32 [ 0, %while.end.1 ], [ %merge25, %while.end.5 ]
  br i1 %v38, label %while.body.4, label %while.end.5
while.body.4:
  %merge6 = phi i32 [ 1, %while.body.2 ], [ %v47, %while.body.4 ]
  %merge5 = phi i32 [ %merge23, %while.body.2 ], [ %v45, %while.body.4 ]
  %v41 = mul i32 %merge6, 3
  %v42 = add i32 %v41, 1
  %v43 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %v42
  %v44 = load i32, ptr %v43
  %v45 = add i32 %merge5, %v44
  %v47 = add i32 %merge6, 1
  %v50 = icmp slt i32 %v47, %v3
  br i1 %v50, label %while.body.4, label %while.end.5
while.end.5:
  %merge25 = phi i32 [ %merge23, %while.body.2 ], [ %v45, %while.body.4 ]
  %v52 = add i32 %merge21, 1
  %v55 = icmp slt i32 %v52, %v1
  br i1 %v55, label %while.body.2, label %while.end.3
while.end.3:
  %merge10 = phi i32 [ 0, %while.end.1 ], [ %merge25, %while.end.5 ]
  %v58 = add i32 %merge10, 1
  %v60 = add i32 %v58, 2
  %v62 = add i32 %v60, 3
  %v63 = call i32 @write(i32 %v62)
  %v65 = sub i32 %v3, 1
  %v66 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %v65
  %v67 = load i32, ptr %v66
  %v68 = call i32 @write(i32 %v67)
  ret i32 0

}
