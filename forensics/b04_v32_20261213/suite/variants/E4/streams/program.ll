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
  %v94 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 0
  %v97 = getelementptr i32, ptr %v94, i32 4096
  %v99 = getelementptr [4096 x i32], ptr @spl.global.b, i32 0, i32 0
  %v102 = getelementptr [4096 x i32], ptr @spl.global.c, i32 0, i32 0
  %v105 = getelementptr [4096 x i32], ptr @spl.global.d, i32 0, i32 0
  br label %while.body.0
while.body.0:
  %merge0 = phi i32 [ 0, %entry ], [ %v23, %while.body.0 ]
  %v95 = phi ptr [ %v94, %entry ], [ %v96, %while.body.0 ]
  %v100 = phi ptr [ %v99, %entry ], [ %v101, %while.body.0 ]
  %v103 = phi ptr [ %v102, %entry ], [ %v104, %while.body.0 ]
  %v106 = phi ptr [ %v105, %entry ], [ %v107, %while.body.0 ]
  store i32 %merge0, ptr %v95
  %v19 = sub i32 %v3, %merge0
  store i32 %v19, ptr %v100
  %v23 = add i32 %merge0, 1
  store i32 %v23, ptr %v103
  %v28 = add i32 %v3, %merge0
  store i32 %v28, ptr %v106
  %v96 = getelementptr i32, ptr %v95, i64 1
  %v98 = icmp ne ptr %v96, %v97
  %v101 = getelementptr i32, ptr %v100, i64 1
  %v104 = getelementptr i32, ptr %v103, i64 1
  %v107 = getelementptr i32, ptr %v106, i64 1
  br i1 %v98, label %while.body.0, label %while.end.1
while.end.1:
  %v35 = icmp slt i32 0, %v1
  %v38 = icmp slt i32 1, %v3
  %v108 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 1
  %v111 = sub i32 %v3, 1
  %v114 = getelementptr [4096 x i32], ptr @spl.global.b, i32 0, i32 1
  %v117 = getelementptr [4096 x i32], ptr @spl.global.c, i32 0, i32 1
  %v120 = getelementptr [4096 x i32], ptr @spl.global.d, i32 0, i32 1
  %v112 = getelementptr i32, ptr %v108, i32 %v111
  br i1 %v35, label %while.body.2, label %while.end.3
while.body.2:
  %merge25 = phi i32 [ 0, %while.end.1 ], [ %v77, %while.end.5 ]
  %merge26 = phi i32 [ 0, %while.end.1 ], [ %merge28, %while.end.5 ]
  %merge30 = phi i32 [ 1, %while.end.1 ], [ %merge32, %while.end.5 ]
  %merge34 = phi i32 [ 2, %while.end.1 ], [ %merge36, %while.end.5 ]
  %merge38 = phi i32 [ 3, %while.end.1 ], [ %merge40, %while.end.5 ]
  br i1 %v38, label %while.body.4, label %while.end.5
while.body.4:
  %merge6 = phi i32 [ 1, %while.body.2 ], [ %v72, %while.body.4 ]
  %merge5 = phi i32 [ %merge26, %while.body.2 ], [ %v47, %while.body.4 ]
  %merge7 = phi i32 [ %merge30, %while.body.2 ], [ %v56, %while.body.4 ]
  %merge8 = phi i32 [ %merge34, %while.body.2 ], [ %v63, %while.body.4 ]
  %merge9 = phi i32 [ %merge38, %while.body.2 ], [ %v70, %while.body.4 ]
  %v109 = phi ptr [ %v108, %while.body.2 ], [ %v110, %while.body.4 ]
  %v115 = phi ptr [ %v114, %while.body.2 ], [ %v116, %while.body.4 ]
  %v118 = phi ptr [ %v117, %while.body.2 ], [ %v119, %while.body.4 ]
  %v121 = phi ptr [ %v120, %while.body.2 ], [ %v122, %while.body.4 ]
  %v42 = load i32, ptr %v109
  %v43 = add i32 %merge5, %v42
  %v46 = load i32, ptr %v115
  %v47 = add i32 %v43, %v46
  %v51 = load i32, ptr %v118
  %v55 = mul i32 %v51, %v42
  %v56 = add i32 %merge7, %v55
  %v62 = mul i32 %v46, %merge6
  %v63 = add i32 %merge8, %v62
  %v67 = load i32, ptr %v121
  %v68 = add i32 %merge9, %v67
  %v70 = add i32 %v68, %merge25
  %v72 = add i32 %merge6, 1
  %v110 = getelementptr i32, ptr %v109, i64 1
  %v113 = icmp ne ptr %v110, %v112
  %v116 = getelementptr i32, ptr %v115, i64 1
  %v119 = getelementptr i32, ptr %v118, i64 1
  %v122 = getelementptr i32, ptr %v121, i64 1
  br i1 %v113, label %while.body.4, label %while.end.5
while.end.5:
  %merge28 = phi i32 [ %merge26, %while.body.2 ], [ %v47, %while.body.4 ]
  %merge32 = phi i32 [ %merge30, %while.body.2 ], [ %v56, %while.body.4 ]
  %merge36 = phi i32 [ %merge34, %while.body.2 ], [ %v63, %while.body.4 ]
  %merge40 = phi i32 [ %merge38, %while.body.2 ], [ %v70, %while.body.4 ]
  %v77 = add i32 %merge25, 1
  %v80 = icmp slt i32 %v77, %v1
  br i1 %v80, label %while.body.2, label %while.end.3
while.end.3:
  %merge14 = phi i32 [ 0, %while.end.1 ], [ %merge28, %while.end.5 ]
  %merge15 = phi i32 [ 1, %while.end.1 ], [ %merge32, %while.end.5 ]
  %merge16 = phi i32 [ 2, %while.end.1 ], [ %merge36, %while.end.5 ]
  %merge17 = phi i32 [ 3, %while.end.1 ], [ %merge40, %while.end.5 ]
  %v83 = add i32 %merge14, %merge15
  %v85 = add i32 %v83, %merge16
  %v87 = add i32 %v85, %merge17
  %v88 = call i32 @write(i32 %v87)
  %v91 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %v111
  %v92 = load i32, ptr %v91
  %v93 = call i32 @write(i32 %v92)
  ret i32 0

}
