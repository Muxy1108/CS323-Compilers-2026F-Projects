declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

@spl.global.matrix = global [4 x [6 x i32]] zeroinitializer

define i32 @spl.fn.stride(i32 %arg0) {
entry:
  %v5 = icmp slt i32 0, %arg0
  br i1 %v5, label %while.body.0, label %while.end.1
while.body.0:
  %merge1 = phi i32 [ 0, %entry ], [ %v13, %while.body.0 ]
  %merge0 = phi i32 [ 0, %entry ], [ %v11, %while.body.0 ]
  %v7 = getelementptr [4 x [6 x i32]], ptr @spl.global.matrix, i32 0, i32 1
  %v9 = getelementptr [6 x i32], ptr %v7, i32 0, i32 %merge1
  %v10 = load i32, ptr %v9
  %v11 = add i32 %merge0, %v10
  %v13 = add i32 %merge1, 2
  %v16 = icmp slt i32 %v13, %arg0
  br i1 %v16, label %while.body.0, label %while.end.1
while.end.1:
  %merge3 = phi i32 [ 0, %entry ], [ %v11, %while.body.0 ]
  ret i32 %merge3
}


define i32 @spl.fn.affine_offset(i32 %arg0) {
entry:
  %v5 = icmp slt i32 0, %arg0
  br i1 %v5, label %while.body.0, label %while.end.1
while.body.0:
  %merge1 = phi i32 [ 0, %entry ], [ %v14, %while.body.0 ]
  %merge0 = phi i32 [ 0, %entry ], [ %v12, %while.body.0 ]
  %v7 = getelementptr [4 x [6 x i32]], ptr @spl.global.matrix, i32 0, i32 2
  %v9 = add i32 %merge1, 1
  %v10 = getelementptr [6 x i32], ptr %v7, i32 0, i32 %v9
  %v11 = load i32, ptr %v10
  %v12 = add i32 %merge0, %v11
  %v14 = add i32 %merge1, 1
  %v17 = icmp slt i32 %v14, %arg0
  br i1 %v17, label %while.body.0, label %while.end.1
while.end.1:
  %merge3 = phi i32 [ 0, %entry ], [ %v12, %while.body.0 ]
  ret i32 %merge3
}


define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v3 = call i32 @read()
  %v6 = icmp slt i32 0, 4
  br i1 %v6, label %while.body.0, label %while.end.1
while.body.0:
  %merge26 = phi i32 [ 0, %entry ], [ %v19, %while.end.3 ]
  %v9 = icmp slt i32 0, 6
  br i1 %v9, label %while.body.2, label %while.end.3
while.body.2:
  %merge1 = phi i32 [ 0, %while.body.0 ], [ %v15, %while.body.2 ]
  %v11 = getelementptr [4 x [6 x i32]], ptr @spl.global.matrix, i32 0, i32 %merge26
  %v13 = getelementptr [6 x i32], ptr %v11, i32 0, i32 %merge1
  store i32 0, ptr %v13
  %v15 = add i32 %merge1, 1
  %v17 = icmp slt i32 %v15, 6
  br i1 %v17, label %while.body.2, label %while.end.3
while.end.3:
  %v19 = add i32 %merge26, 1
  %v21 = icmp slt i32 %v19, 4
  br i1 %v21, label %while.body.0, label %while.end.1
while.end.1:
  %v24 = icmp slt i32 0, %v1
  br i1 %v24, label %while.body.4, label %while.end.5
while.body.4:
  %merge4 = phi i32 [ 0, %while.end.1 ], [ %v53, %while.end.7 ]
  %v27 = ashr i32 %merge4, 31
  %v28 = and i32 %v27, 3
  %v29 = add i32 %merge4, %v28
  %v30 = and i32 %v29, -4
  %v31 = sub i32 %merge4, %v30
  %v34 = icmp sge i32 5, 0
  br i1 %v34, label %while.body.6, label %while.end.7
while.body.6:
  %merge6 = phi i32 [ 5, %while.body.4 ], [ %v49, %while.body.6 ]
  %v36 = getelementptr [4 x [6 x i32]], ptr @spl.global.matrix, i32 0, i32 %v31
  %v38 = getelementptr [6 x i32], ptr %v36, i32 0, i32 %merge6
  %v40 = getelementptr [4 x [6 x i32]], ptr @spl.global.matrix, i32 0, i32 %v31
  %v42 = getelementptr [6 x i32], ptr %v40, i32 0, i32 %merge6
  %v43 = load i32, ptr %v42
  %v45 = add i32 %v43, %v3
  %v47 = add i32 %v45, %merge6
  store i32 %v47, ptr %v38
  %v49 = sub i32 %merge6, 1
  %v51 = icmp sge i32 %v49, 0
  br i1 %v51, label %while.body.6, label %while.end.7
while.end.7:
  %v53 = add i32 %merge4, 1
  %v56 = icmp slt i32 %v53, %v1
  br i1 %v56, label %while.body.4, label %while.end.5
while.end.5:
  %v59 = icmp slt i32 0, 4
  br i1 %v59, label %while.body.8, label %while.end.9
while.body.8:
  %merge28 = phi i32 [ 0, %while.end.5 ], [ %v75, %while.end.11 ]
  %merge29 = phi i32 [ 0, %while.end.5 ], [ %merge30, %while.end.11 ]
  %v62 = icmp slt i32 0, 6
  br i1 %v62, label %while.body.10, label %while.end.11
while.body.10:
  %merge10 = phi i32 [ %merge29, %while.body.8 ], [ %v69, %while.body.10 ]
  %merge12 = phi i32 [ 0, %while.body.8 ], [ %v71, %while.body.10 ]
  %v65 = getelementptr [4 x [6 x i32]], ptr @spl.global.matrix, i32 0, i32 %merge28
  %v67 = getelementptr [6 x i32], ptr %v65, i32 0, i32 %merge12
  %v68 = load i32, ptr %v67
  %v69 = add i32 %merge10, %v68
  %v71 = add i32 %merge12, 1
  %v73 = icmp slt i32 %v71, 6
  br i1 %v73, label %while.body.10, label %while.end.11
while.end.11:
  %merge30 = phi i32 [ %merge29, %while.body.8 ], [ %v69, %while.body.10 ]
  %v75 = add i32 %merge28, 1
  %v77 = icmp slt i32 %v75, 4
  br i1 %v77, label %while.body.8, label %while.end.9
while.end.9:
  %merge14 = phi i32 [ 0, %while.end.5 ], [ %merge30, %while.end.11 ]
  %v79 = call i32 @write(i32 %merge14)
  %v80 = getelementptr [4 x [6 x i32]], ptr @spl.global.matrix, i32 0, i32 0
  %v81 = getelementptr [6 x i32], ptr %v80, i32 0, i32 0
  %v82 = load i32, ptr %v81
  %v83 = call i32 @write(i32 %v82)
  %v84 = getelementptr [4 x [6 x i32]], ptr @spl.global.matrix, i32 0, i32 3
  %v85 = getelementptr [6 x i32], ptr %v84, i32 0, i32 5
  %v86 = load i32, ptr %v85
  %v87 = call i32 @write(i32 %v86)
  %v88 = call i32 @spl.fn.stride(i32 6)
  %v89 = call i32 @write(i32 %v88)
  %v90 = call i32 @spl.fn.affine_offset(i32 3)
  %v91 = call i32 @write(i32 %v90)
  ret i32 0
}

