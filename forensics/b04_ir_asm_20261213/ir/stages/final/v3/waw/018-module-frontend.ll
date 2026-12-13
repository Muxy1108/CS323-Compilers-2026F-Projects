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
  %v116 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 0
  %v119 = getelementptr i32, ptr %v116, i32 4096
  %v121 = getelementptr [4096 x i32], ptr @spl.global.b, i32 0, i32 0
  %v124 = getelementptr [4096 x i32], ptr @spl.global.c, i32 0, i32 0
  %v127 = getelementptr [4096 x i32], ptr @spl.global.d, i32 0, i32 0
  br label %while.body.0
while.body.0:
  %merge0 = phi i32 [ 0, %entry ], [ %v23, %while.body.0 ]
  %v117 = phi ptr [ %v116, %entry ], [ %v118, %while.body.0 ]
  %v122 = phi ptr [ %v121, %entry ], [ %v123, %while.body.0 ]
  %v125 = phi ptr [ %v124, %entry ], [ %v126, %while.body.0 ]
  %v128 = phi ptr [ %v127, %entry ], [ %v129, %while.body.0 ]
  store i32 %merge0, ptr %v117
  %v19 = sub i32 %v3, %merge0
  store i32 %v19, ptr %v122
  %v23 = add i32 %merge0, 1
  store i32 %v23, ptr %v125
  %v28 = add i32 %v3, %merge0
  store i32 %v28, ptr %v128
  %v118 = getelementptr i32, ptr %v117, i64 1
  %v120 = icmp ne ptr %v118, %v119
  %v123 = getelementptr i32, ptr %v122, i64 1
  %v126 = getelementptr i32, ptr %v125, i64 1
  %v129 = getelementptr i32, ptr %v128, i64 1
  br i1 %v120, label %while.body.0, label %while.end.1
while.end.1:
  %v35 = icmp slt i32 0, %v1
  %v38 = icmp slt i32 1, %v3
  br i1 %v35, label %while.body.2, label %while.end.3
while.body.2:
  %merge22 = phi i32 [ 0, %while.end.1 ], [ %v63, %while.end.5 ]
  %merge23 = phi i32 [ 0, %while.end.1 ], [ %merge25, %while.end.5 ]
  br i1 %v38, label %while.body.4, label %while.end.5
while.body.4:
  %merge5 = phi i32 [ 1, %while.body.2 ], [ %v102, %partial.80 ]
  %merge7 = phi i32 [ %merge23, %while.body.2 ], [ %v101, %partial.80 ]
  %v103 = add i32 %merge5, 1
  %v104 = icmp slt i32 %v103, %v3
  br i1 %v104, label %partial.80, label %partial.81
while.end.5:
  %merge25 = phi i32 [ %merge23, %while.body.2 ], [ %merge7, %partial.81 ], [ %v114, %partial.82 ]
  %v63 = add i32 %merge22, 1
  %v66 = icmp slt i32 %v63, %v1
  br i1 %v66, label %while.body.2, label %while.end.3
while.end.3:
  %merge11 = phi i32 [ 0, %while.end.1 ], [ %merge25, %while.end.5 ]
  %v69 = add i32 %merge11, 1
  %v71 = add i32 %v69, 2
  %v73 = add i32 %v71, 3
  %v74 = call i32 @write(i32 %v73)
  %v76 = sub i32 %v3, 1
  %v77 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %v76
  %v78 = load i32, ptr %v77
  %v79 = call i32 @write(i32 %v78)
  ret i32 0
partial.80:
  %v83 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %merge5
  store i32 %merge5, ptr %v83
  %v84 = getelementptr [4096 x i32], ptr @spl.global.b, i32 0, i32 %merge5
  store i32 %merge5, ptr %v84
  %v88 = add i32 %merge5, %merge22
  store i32 %v88, ptr %v83
  %v91 = add i32 %merge7, %merge5
  %v93 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %v103
  store i32 %v103, ptr %v93
  %v94 = getelementptr [4096 x i32], ptr @spl.global.b, i32 0, i32 %v103
  store i32 %v103, ptr %v94
  %v98 = add i32 %v103, %merge22
  store i32 %v98, ptr %v93
  %v101 = add i32 %v91, %v103
  %v102 = add i32 %v103, 1
  br label %while.body.4
partial.81:
  %v105 = icmp slt i32 %merge5, %v3
  br i1 %v105, label %partial.82, label %while.end.5
partial.82:
  %v106 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %merge5
  store i32 %merge5, ptr %v106
  %v107 = getelementptr [4096 x i32], ptr @spl.global.b, i32 0, i32 %merge5
  store i32 %merge5, ptr %v107
  %v111 = add i32 %merge5, %merge22
  store i32 %v111, ptr %v106
  %v114 = add i32 %merge7, %merge5
  br label %while.end.5
}
