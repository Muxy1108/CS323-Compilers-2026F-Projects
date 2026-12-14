declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

@spl.global.data = global [16 x [32 x i32]] zeroinitializer


define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v3 = call i32 @read()
  %v5 = call i32 @read()
  %v98 = getelementptr [16 x [32 x i32]], ptr @spl.global.data, i32 0, i32 0
  %v101 = getelementptr [32 x i32], ptr %v98, i32 16
  br label %while.body.0
while.body.0:
  %merge27 = phi i32 [ 0, %entry ], [ %v27, %while.end.3 ]
  %v99 = phi ptr [ %v98, %entry ], [ %v100, %while.end.3 ]
  %v18 = add i32 %v5, %merge27
  %v93 = getelementptr [32 x i32], ptr %v99, i32 0, i32 0
  %v96 = getelementptr i32, ptr %v93, i32 32
  br label %while.body.2
while.body.2:
  %merge1 = phi i32 [ 0, %while.body.0 ], [ %v23, %while.body.2 ]
  %v94 = phi ptr [ %v93, %while.body.0 ], [ %v95, %while.body.2 ]
  %v20 = mul i32 %merge1, 3
  %v21 = add i32 %v18, %v20
  store i32 %v21, ptr %v94
  %v23 = add i32 %merge1, 1
  %v95 = getelementptr i32, ptr %v94, i32 1
  %v97 = icmp ne ptr %v95, %v96
  br i1 %v97, label %while.body.2, label %while.end.3
while.end.3:
  %v27 = add i32 %merge27, 1
  %v100 = getelementptr [32 x i32], ptr %v99, i32 1
  %v102 = icmp ne ptr %v100, %v101
  br i1 %v102, label %while.body.0, label %while.end.1
while.end.1:
  %v34 = icmp slt i32 0, %v1
  %v53 = icmp slt i32 0, %v3
  br i1 %v34, label %while.body.4, label %while.end.5
while.body.4:
  %merge5 = phi i32 [ 0, %while.end.1 ], [ %v79, %while.end.7 ]
  %merge29 = phi i32 [ 0, %while.end.1 ], [ %merge30, %while.end.7 ]
  %v37 = ashr i32 %merge5, 31
  %v38 = and i32 %v37, 15
  %v39 = add i32 %merge5, %v38
  %v40 = and i32 %v39, -16
  %v41 = sub i32 %merge5, %v40
  %v44 = add i32 %v41, 3
  %v45 = ashr i32 %v44, 31
  %v46 = and i32 %v45, 15
  %v47 = add i32 %v44, %v46
  %v48 = and i32 %v47, -16
  %v49 = sub i32 %v44, %v48
  %v56 = getelementptr [16 x [32 x i32]], ptr @spl.global.data, i32 0, i32 %v41
  %v62 = getelementptr [16 x [32 x i32]], ptr @spl.global.data, i32 0, i32 %v49
  %v103 = getelementptr [32 x i32], ptr %v56, i32 0, i32 0
  %v106 = getelementptr [32 x i32], ptr %v62, i32 0, i32 0
  %v109 = getelementptr i32, ptr %v103, i32 %v3
  br i1 %v53, label %while.body.6, label %while.end.7
while.body.6:
  %merge10 = phi i32 [ %merge29, %while.body.4 ], [ %v72, %while.body.6 ]
  %v104 = phi ptr [ %v103, %while.body.4 ], [ %v105, %while.body.6 ]
  %v107 = phi ptr [ %v106, %while.body.4 ], [ %v108, %while.body.6 ]
  %v59 = load i32, ptr %v104
  %v65 = load i32, ptr %v107
  %v68 = add i32 %merge10, %v59
  %v70 = add i32 %v68, %v65
  %v72 = add i32 %v70, %v59
  %v105 = getelementptr i32, ptr %v104, i32 1
  %v108 = getelementptr i32, ptr %v107, i32 1
  %v110 = icmp ne ptr %v105, %v109
  br i1 %v110, label %while.body.6, label %while.end.7
while.end.7:
  %merge30 = phi i32 [ %merge29, %while.body.4 ], [ %v72, %while.body.6 ]
  %v79 = add i32 %merge5, 1
  %v82 = icmp slt i32 %v79, %v1
  br i1 %v82, label %while.body.4, label %while.end.5
while.end.5:
  %merge14 = phi i32 [ 0, %while.end.1 ], [ %merge30, %while.end.7 ]
  %v84 = call i32 @write(i32 %merge14)
  %v85 = getelementptr [16 x [32 x i32]], ptr @spl.global.data, i32 0, i32 3
  %v86 = getelementptr [32 x i32], ptr %v85, i32 0, i32 0
  %v87 = load i32, ptr %v86
  %v88 = call i32 @write(i32 %v87)
  %v89 = getelementptr [16 x [32 x i32]], ptr @spl.global.data, i32 0, i32 7
  %v90 = getelementptr [32 x i32], ptr %v89, i32 0, i32 31
  %v91 = load i32, ptr %v90
  %v92 = call i32 @write(i32 %v91)
  ret i32 0

}
