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
  %v121 = getelementptr [192 x [192 x i32]], ptr @spl.global.left, i32 0, i32 0
  %v124 = getelementptr [192 x i32], ptr %v121, i32 %v1
  br i1 %v5, label %while.body.0, label %while.end.1
while.body.0:
  %merge28 = phi i32 [ 0, %entry ], [ %v24, %while.end.3 ]
  %v122 = phi ptr [ %v121, %entry ], [ %v123, %while.end.3 ]
  %v15 = mul i32 %merge28, 10
  %v116 = getelementptr [192 x i32], ptr %v122, i32 0, i32 0
  %v119 = getelementptr i32, ptr %v116, i32 %v1
  br i1 %v5, label %while.body.2, label %while.end.3
while.body.2:
  %merge2 = phi i32 [ 0, %while.body.0 ], [ %v19, %while.body.2 ]
  %v117 = phi ptr [ %v116, %while.body.0 ], [ %v118, %while.body.2 ]
  %v17 = add i32 %v15, %merge2
  store i32 %v17, ptr %v117
  %v19 = add i32 %merge2, 1
  %v118 = getelementptr i32, ptr %v117, i32 1
  %v120 = icmp ne ptr %v118, %v119
  br i1 %v120, label %while.body.2, label %while.end.3
while.end.3:
  %v24 = add i32 %merge28, 1
  %v123 = getelementptr [192 x i32], ptr %v122, i32 1
  %v125 = icmp ne ptr %v123, %v124
  br i1 %v125, label %while.body.0, label %while.end.1
while.end.1:
  %v131 = getelementptr [192 x [192 x i32]], ptr @spl.global.right, i32 0, i32 0
  %v134 = getelementptr [192 x i32], ptr %v131, i32 %v1
  br i1 %v5, label %while.body.4, label %while.end.5
while.body.4:
  %merge29 = phi i32 [ 0, %while.end.1 ], [ %v49, %while.end.7 ]
  %v132 = phi ptr [ %v131, %while.end.1 ], [ %v133, %while.end.7 ]
  %v126 = getelementptr [192 x i32], ptr %v132, i32 0, i32 0
  %v129 = getelementptr i32, ptr %v126, i32 %v1
  br i1 %v5, label %while.body.6, label %while.end.7
while.body.6:
  %merge9 = phi i32 [ 0, %while.body.4 ], [ %v44, %while.body.6 ]
  %v127 = phi ptr [ %v126, %while.body.4 ], [ %v128, %while.body.6 ]
  %v41 = mul i32 %merge9, 2
  %v42 = add i32 %merge29, %v41
  store i32 %v42, ptr %v127
  %v44 = add i32 %merge9, 1
  %v128 = getelementptr i32, ptr %v127, i32 1
  %v130 = icmp ne ptr %v128, %v129
  br i1 %v130, label %while.body.6, label %while.end.7
while.end.7:
  %v49 = add i32 %merge29, 1
  %v133 = getelementptr [192 x i32], ptr %v132, i32 1
  %v135 = icmp ne ptr %v133, %v134
  br i1 %v135, label %while.body.4, label %while.end.5
while.end.5:
  %v144 = getelementptr [192 x [192 x i32]], ptr @spl.global.product, i32 0, i32 0
  br i1 %v5, label %while.body.8, label %while.end.9
while.body.8:
  %v142 = phi ptr [ %v121, %while.end.5 ], [ %v143, %while.end.11 ]
  %v145 = phi ptr [ %v144, %while.end.5 ], [ %v146, %while.end.11 ]
  %v136 = getelementptr [192 x i32], ptr %v145, i32 0, i32 0
  %v139 = getelementptr i32, ptr %v136, i32 %v1
  br i1 %v5, label %while.body.10, label %while.end.11
while.body.10:
  %merge32 = phi i32 [ 0, %while.body.8 ], [ %v89, %while.end.13 ]
  %v137 = phi ptr [ %v136, %while.body.8 ], [ %v138, %while.end.13 ]
  store i32 0, ptr %v60
  store i32 0, ptr %v61
  br i1 %v5, label %while.body.12, label %while.end.13
while.body.12:
  %v65 = load i32, ptr %v61
  %v68 = load i32, ptr %v60
  %v69 = getelementptr [192 x i32], ptr %v142, i32 0, i32 %v68
  %v70 = load i32, ptr %v69
  %v72 = getelementptr [192 x [192 x i32]], ptr @spl.global.right, i32 0, i32 %v68
  %v74 = getelementptr [192 x i32], ptr %v72, i32 0, i32 %merge32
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
  store i32 %v87, ptr %v137
  %v89 = add i32 %merge32, 1
  %v138 = getelementptr i32, ptr %v137, i32 1
  %v140 = icmp ne ptr %v138, %v139
  br i1 %v140, label %while.body.10, label %while.end.11
while.end.11:
  %v143 = getelementptr [192 x i32], ptr %v142, i32 1
  %v146 = getelementptr [192 x i32], ptr %v145, i32 1
  %v148 = icmp ne ptr %v143, %v124
  br i1 %v148, label %while.body.8, label %while.end.9
while.end.9:
  %v99 = getelementptr [192 x i32], ptr %v144, i32 0, i32 1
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
  ret i32 0

}
