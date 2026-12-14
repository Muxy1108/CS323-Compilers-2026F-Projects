declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

@spl.global.left = global [192 x [192 x i32]] zeroinitializer
@spl.global.right = global [192 x [192 x i32]] zeroinitializer
@spl.global.product = global [192 x [192 x i32]] zeroinitializer


define i32 @main0() {
entry:
  %v60 = alloca i32
  %v61 = alloca i32
  %v1 = call i32 @read()
  %v5 = icmp slt i32 0, %v1
  %v135 = getelementptr [192 x [192 x i32]], ptr @spl.global.left, i32 0, i32 0
  br i1 %v5, label %while.body.0, label %while.end.1
while.body.0:
  %merge32 = phi i32 [ 0, %entry ], [ %v24, %while.end.3 ]
  %v136 = phi ptr [ %v135, %entry ], [ %v137, %while.end.3 ]
  %v15 = mul i32 %merge32, 10
  %v130 = getelementptr [192 x i32], ptr %v136, i32 0, i32 0
  %v133 = getelementptr i32, ptr %v130, i32 %v1
  br i1 %v5, label %while.body.2, label %while.end.3
while.body.2:
  %merge2 = phi i32 [ 0, %while.body.0 ], [ %v19, %while.body.2 ]
  %v131 = phi ptr [ %v130, %while.body.0 ], [ %v132, %while.body.2 ]
  %v17 = add i32 %v15, %merge2
  store i32 %v17, ptr %v131
  %v19 = add i32 %merge2, 1
  %v132 = getelementptr i32, ptr %v131, i32 1
  %v134 = icmp ne ptr %v132, %v133
  br i1 %v134, label %while.body.2, label %while.end.3
while.end.3:
  %v24 = add i32 %merge32, 1
  %v27 = icmp slt i32 %v24, %v1
  %v137 = getelementptr [192 x i32], ptr %v136, i32 1
  br i1 %v27, label %while.body.0, label %while.end.1
while.end.1:
  %v143 = getelementptr [192 x [192 x i32]], ptr @spl.global.right, i32 0, i32 0
  br i1 %v5, label %while.body.4, label %while.end.5
while.body.4:
  %merge33 = phi i32 [ 0, %while.end.1 ], [ %v49, %while.end.7 ]
  %v144 = phi ptr [ %v143, %while.end.1 ], [ %v145, %while.end.7 ]
  %v138 = getelementptr [192 x i32], ptr %v144, i32 0, i32 0
  %v141 = getelementptr i32, ptr %v138, i32 %v1
  br i1 %v5, label %while.body.6, label %while.end.7
while.body.6:
  %merge9 = phi i32 [ 0, %while.body.4 ], [ %v44, %while.body.6 ]
  %v139 = phi ptr [ %v138, %while.body.4 ], [ %v140, %while.body.6 ]
  %v41 = mul i32 %merge9, 2
  %v42 = add i32 %merge33, %v41
  store i32 %v42, ptr %v139
  %v44 = add i32 %merge9, 1
  %v140 = getelementptr i32, ptr %v139, i32 1
  %v142 = icmp ne ptr %v140, %v141
  br i1 %v142, label %while.body.6, label %while.end.7
while.end.7:
  %v49 = add i32 %merge33, 1
  %v52 = icmp slt i32 %v49, %v1
  %v145 = getelementptr [192 x i32], ptr %v144, i32 1
  br i1 %v52, label %while.body.4, label %while.end.5
while.end.5:
  %v154 = getelementptr [192 x [192 x i32]], ptr @spl.global.product, i32 0, i32 0
  br i1 %v5, label %while.body.8, label %while.end.9
while.body.8:
  %merge35 = phi i32 [ 0, %while.end.5 ], [ %v94, %while.end.11 ]
  %v152 = phi ptr [ %v135, %while.end.5 ], [ %v153, %while.end.11 ]
  %v155 = phi ptr [ %v154, %while.end.5 ], [ %v156, %while.end.11 ]
  %v146 = getelementptr [192 x i32], ptr %v155, i32 0, i32 0
  %v149 = getelementptr i32, ptr %v146, i32 %v1
  br i1 %v5, label %while.body.10, label %while.end.11
while.body.10:
  %merge36 = phi i32 [ 0, %while.body.8 ], [ %v89, %while.end.13 ]
  %v147 = phi ptr [ %v146, %while.body.8 ], [ %v148, %while.end.13 ]
  store i32 0, ptr %v60
  store i32 0, ptr %v61
  br i1 %v5, label %while.body.12, label %while.end.13
while.body.12:
  %v65 = load i32, ptr %v61
  %v68 = load i32, ptr %v60
  %v69 = getelementptr [192 x i32], ptr %v152, i32 0, i32 %v68
  %v70 = load i32, ptr %v69
  %v72 = getelementptr [192 x [192 x i32]], ptr @spl.global.right, i32 0, i32 %v68
  %v74 = getelementptr [192 x i32], ptr %v72, i32 0, i32 %merge36
  %v75 = load i32, ptr %v74
  %v76 = mul i32 %v70, %v75
  %v77 = add i32 %v65, %v76
  store i32 %v77, ptr %v61
  %v79 = add i32 %v68, 1
  store i32 %v79, ptr %v60
  %v82 = icmp slt i32 %v79, %v1
  br i1 %v82, label %while.body.12, label %while.end.13
while.end.13:
  %v87 = load i32, ptr %v61
  store i32 %v87, ptr %v147
  %v89 = add i32 %merge36, 1
  %v148 = getelementptr i32, ptr %v147, i32 1
  %v150 = icmp ne ptr %v148, %v149
  br i1 %v150, label %while.body.10, label %while.end.11
while.end.11:
  %v94 = add i32 %merge35, 1
  %v97 = icmp slt i32 %v94, %v1
  %v153 = getelementptr [192 x i32], ptr %v152, i32 1
  %v156 = getelementptr [192 x i32], ptr %v155, i32 1
  br i1 %v97, label %while.body.8, label %while.end.9
while.end.9:
  %v99 = getelementptr [192 x i32], ptr %v154, i32 0, i32 1
  %v100 = load i32, ptr %v99
  %v101 = call i32 @write(i32 %v100)
  %v103 = sub i32 %v1, 1
  %v104 = getelementptr [192 x [192 x i32]], ptr @spl.global.product, i32 0, i32 %v103
  %v105 = getelementptr [192 x i32], ptr %v104, i32 0, i32 0
  %v106 = load i32, ptr %v105
  %v107 = call i32 @write(i32 %v106)
  %v113 = getelementptr [192 x i32], ptr %v104, i32 0, i32 %v103
  %v114 = load i32, ptr %v113
  %v115 = call i32 @write(i32 %v114)
  br label %while.body.14
while.body.14:
  %merge29 = phi i32 [ 0, %while.end.9 ], [ %v125, %while.body.14 ]
  %merge28 = phi i32 [ 0, %while.end.9 ], [ %v123, %while.body.14 ]
  %v122 = mul i32 %merge29, %v1
  %v123 = add i32 %merge28, %v122
  %v125 = add i32 %merge29, 1
  %v127 = icmp slt i32 %v125, 3000000
  br i1 %v127, label %while.body.14, label %while.end.15
while.end.15:
  %v129 = call i32 @write(i32 %v123)
  ret i32 0

}
