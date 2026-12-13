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
  %v67 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 0
  %v70 = getelementptr [4096 x i32], ptr @spl.global.b, i32 0, i32 0
  %v73 = getelementptr [4096 x i32], ptr @spl.global.c, i32 0, i32 0
  %v76 = getelementptr [4096 x i32], ptr @spl.global.d, i32 0, i32 0
  %v79 = getelementptr i32, ptr %v67, i32 4096
  br label %while.body.0
while.body.0:
  %merge0 = phi i32 [ 0, %entry ], [ %v23, %while.body.0 ]
  %v68 = phi ptr [ %v67, %entry ], [ %v69, %while.body.0 ]
  %v71 = phi ptr [ %v70, %entry ], [ %v72, %while.body.0 ]
  %v74 = phi ptr [ %v73, %entry ], [ %v75, %while.body.0 ]
  %v77 = phi ptr [ %v76, %entry ], [ %v78, %while.body.0 ]
  store i32 %merge0, ptr %v68
  %v19 = sub i32 %v3, %merge0
  store i32 %v19, ptr %v71
  %v23 = add i32 %merge0, 1
  store i32 %v23, ptr %v74
  %v28 = add i32 %v3, %merge0
  store i32 %v28, ptr %v77
  %v69 = getelementptr i32, ptr %v68, i32 1
  %v72 = getelementptr i32, ptr %v71, i32 1
  %v75 = getelementptr i32, ptr %v74, i32 1
  %v78 = getelementptr i32, ptr %v77, i32 1
  %v80 = icmp ne ptr %v69, %v79
  br i1 %v80, label %while.body.0, label %while.end.1
while.end.1:
  %v35 = icmp slt i32 0, %v1
  %v38 = icmp slt i32 1, %v3
  br i1 %v35, label %while.body.2, label %while.end.3
while.body.2:
  %merge21 = phi i32 [ 0, %while.end.1 ], [ %v50, %while.end.5 ]
  %merge23 = phi i32 [ 0, %while.end.1 ], [ %merge25, %while.end.5 ]
  %v81 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 1
  %v86 = sub i32 %v3, 1
  %v84 = getelementptr i32, ptr %v81, i32 %v86
  br i1 %v38, label %while.body.4, label %while.end.5
while.body.4:
  %merge5 = phi i32 [ %merge23, %while.body.2 ], [ %v43, %while.body.4 ]
  %v82 = phi ptr [ %v81, %while.body.2 ], [ %v83, %while.body.4 ]
  %v42 = load i32, ptr %v82
  %v43 = add i32 %merge5, %v42
  %v83 = getelementptr i32, ptr %v82, i32 1
  %v85 = icmp ne ptr %v83, %v84
  br i1 %v85, label %while.body.4, label %while.end.5
while.end.5:
  %merge25 = phi i32 [ %merge23, %while.body.2 ], [ %v43, %while.body.4 ]
  %v50 = add i32 %merge21, 1
  %v53 = icmp slt i32 %v50, %v1
  br i1 %v53, label %while.body.2, label %while.end.3
while.end.3:
  %merge10 = phi i32 [ 0, %while.end.1 ], [ %merge25, %while.end.5 ]
  %v56 = add i32 %merge10, 1
  %v58 = add i32 %v56, 2
  %v60 = add i32 %v58, 3
  %v61 = call i32 @write(i32 %v60)
  %v63 = sub i32 %v3, 1
  %v64 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %v63
  %v65 = load i32, ptr %v64
  %v66 = call i32 @write(i32 %v65)
  ret i32 0
}
