declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

@spl.global.matrix = global [4 x [6 x i32]] zeroinitializer

define i32 @spl.fn.stride(i32 %arg0) {
entry:
  %v5 = icmp slt i32 0, %arg0
  %v7 = getelementptr [4 x [6 x i32]], ptr @spl.global.matrix, i32 0, i32 1
  %v17 = getelementptr [6 x i32], ptr %v7, i32 0, i32 0
  br i1 %v5, label %while.body.0, label %while.end.1
while.body.0:
  %merge1 = phi i32 [ 0, %entry ], [ %v13, %while.body.0 ]
  %merge0 = phi i32 [ 0, %entry ], [ %v11, %while.body.0 ]
  %v18 = phi ptr [ %v17, %entry ], [ %v19, %while.body.0 ]
  %v10 = load i32, ptr %v18
  %v11 = add i32 %merge0, %v10
  %v13 = add i32 %merge1, 2
  %v16 = icmp slt i32 %v13, %arg0
  %v19 = getelementptr i32, ptr %v18, i32 2
  br i1 %v16, label %while.body.0, label %while.end.1
while.end.1:
  %merge3 = phi i32 [ 0, %entry ], [ %v11, %while.body.0 ]
  ret i32 %merge3
}

define i32 @spl.fn.affine_offset(i32 %arg0) {
entry:
  %v5 = icmp slt i32 0, %arg0
  %v7 = getelementptr [4 x [6 x i32]], ptr @spl.global.matrix, i32 0, i32 2
  %v18 = add i32 0, 1
  %v19 = getelementptr [6 x i32], ptr %v7, i32 0, i32 %v18
  %v22 = getelementptr i32, ptr %v19, i32 %arg0
  br i1 %v5, label %while.body.0, label %while.end.1
while.body.0:
  %merge0 = phi i32 [ 0, %entry ], [ %v12, %while.body.0 ]
  %v20 = phi ptr [ %v19, %entry ], [ %v21, %while.body.0 ]
  %v11 = load i32, ptr %v20
  %v12 = add i32 %merge0, %v11
  %v21 = getelementptr i32, ptr %v20, i32 1
  %v23 = icmp ne ptr %v21, %v22
  br i1 %v23, label %while.body.0, label %while.end.1
while.end.1:
  %merge3 = phi i32 [ 0, %entry ], [ %v12, %while.body.0 ]
  ret i32 %merge3
}

define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v3 = call i32 @read()
  %v97 = getelementptr [4 x [6 x i32]], ptr @spl.global.matrix, i32 0, i32 0
  %v100 = getelementptr [6 x i32], ptr %v97, i32 4
  br label %while.body.0
while.body.0:
  %v98 = phi ptr [ %v97, %entry ], [ %v99, %while.end.3 ]
  %v92 = getelementptr [6 x i32], ptr %v98, i32 0, i32 0
  %v95 = getelementptr i32, ptr %v92, i32 6
  br label %while.body.2
while.body.2:
  %v93 = phi ptr [ %v92, %while.body.0 ], [ %v94, %while.body.2 ]
  store i32 0, ptr %v93
  %v94 = getelementptr i32, ptr %v93, i32 1
  %v96 = icmp ne ptr %v94, %v95
  br i1 %v96, label %while.body.2, label %while.end.3
while.end.3:
  %v99 = getelementptr [6 x i32], ptr %v98, i32 1
  %v101 = icmp ne ptr %v99, %v100
  br i1 %v101, label %while.body.0, label %while.end.1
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
  %v36 = getelementptr [4 x [6 x i32]], ptr @spl.global.matrix, i32 0, i32 %v31
  %v102 = getelementptr [6 x i32], ptr %v36, i32 0, i32 5
  br label %while.body.6
while.body.6:
  %merge6 = phi i32 [ 5, %while.body.4 ], [ %v49, %while.body.6 ]
  %v103 = phi ptr [ %v102, %while.body.4 ], [ %v104, %while.body.6 ]
  %v106 = phi ptr [ %v102, %while.body.4 ], [ %v107, %while.body.6 ]
  %v43 = load i32, ptr %v106
  %v45 = add i32 %v43, %v3
  %v47 = add i32 %v45, %merge6
  store i32 %v47, ptr %v103
  %v49 = sub i32 %merge6, 1
  %v51 = icmp sge i32 %v49, 0
  %v104 = getelementptr i32, ptr %v103, i32 -1
  %v107 = getelementptr i32, ptr %v106, i32 -1
  br i1 %v51, label %while.body.6, label %while.end.7
while.end.7:
  %v53 = add i32 %merge4, 1
  %v56 = icmp slt i32 %v53, %v1
  br i1 %v56, label %while.body.4, label %while.end.5
while.end.5:
  br label %while.body.8
while.body.8:
  %merge29 = phi i32 [ 0, %while.end.5 ], [ %v69, %while.end.11 ]
  %v114 = phi ptr [ %v97, %while.end.5 ], [ %v115, %while.end.11 ]
  %v108 = getelementptr [6 x i32], ptr %v114, i32 0, i32 0
  %v111 = getelementptr i32, ptr %v108, i32 6
  br label %while.body.10
while.body.10:
  %merge10 = phi i32 [ %merge29, %while.body.8 ], [ %v69, %while.body.10 ]
  %v109 = phi ptr [ %v108, %while.body.8 ], [ %v110, %while.body.10 ]
  %v68 = load i32, ptr %v109
  %v69 = add i32 %merge10, %v68
  %v110 = getelementptr i32, ptr %v109, i32 1
  %v112 = icmp ne ptr %v110, %v111
  br i1 %v112, label %while.body.10, label %while.end.11
while.end.11:
  %v115 = getelementptr [6 x i32], ptr %v114, i32 1
  %v117 = icmp ne ptr %v115, %v100
  br i1 %v117, label %while.body.8, label %while.end.9
while.end.9:
  %v79 = call i32 @write(i32 %v69)
  %v81 = getelementptr [6 x i32], ptr %v97, i32 0, i32 0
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
