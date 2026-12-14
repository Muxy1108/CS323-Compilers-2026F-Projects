declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

%struct.P = type { i32, i32 }
@spl.global.a = global [512 x %struct.P] zeroinitializer
@spl.global.b = global [512 x %struct.P] zeroinitializer
@spl.global.g = global [513 x i32] zeroinitializer








define %struct.P @spl.fn.pair(i32 %arg0, i32 %arg1) {
entry:
  %v8 = insertvalue %struct.P undef, i32 %arg0, 0
  %v9 = insertvalue %struct.P %v8, i32 %arg1, 1
  ret %struct.P %v9

}

define i32 @spl.fn.mutate(ptr %arg0, i32 %arg1, i32 %arg2) {
entry:
  %v3 = getelementptr [512 x i32], ptr %arg0, i32 0, i32 %arg1
  store i32 %arg2, ptr %v3
  ret i32 %arg2

}

define i32 @spl.fn.worker(ptr %arg0, ptr %arg1, i32 %arg2, i32 %arg3) {
entry:
  %v2 = alloca i32
  store i32 0, ptr %v2
  %v6 = icmp slt i32 0, %arg2
  br i1 %v6, label %while.body.0, label %while.end.1
while.body.0:
  %merge20 = phi i32 [ 0, %entry ], [ %v76, %if.end.3 ]
  %v8 = load i32, ptr %v2
  %v9 = mul i32 %v8, 13
  %v10 = sext i32 %v9 to i64
  %v11 = mul i64 %v10, 2151686161
  %v12 = ashr i64 %v11, 40
  %v13 = trunc i64 %v12 to i32
  %v14 = ashr i32 %v9, 31
  %v15 = sub i32 %v13, %v14
  %v16 = mul i32 %v15, 511
  %v17 = sub i32 %v9, %v16
  %v20 = add i32 %v17, 7
  %v21 = sext i32 %v20 to i64
  %v22 = mul i64 %v21, 2151686161
  %v23 = ashr i64 %v22, 40
  %v24 = trunc i64 %v23 to i32
  %v25 = ashr i32 %v20, 31
  %v26 = sub i32 %v24, %v25
  %v27 = mul i32 %v26, 511
  %v28 = sub i32 %v20, %v27
  %v30 = getelementptr [512 x i32], ptr %arg0, i32 0, i32 %v17
  %v33 = add i32 %v8, %arg3
  store i32 %v33, ptr %v30
  %v35 = lshr i32 %v8, 31
  %v36 = add i32 %v8, %v35
  %v37 = and i32 %v36, -2
  %v38 = sub i32 %v8, %v37
  %v39 = icmp eq i32 %v38, 0
  br i1 %v39, label %if.then.2, label %if.else.4
if.then.2:
  %v41 = getelementptr [512 x i32], ptr %arg0, i32 0, i32 %v28
  %v42 = load i32, ptr %v2
  %v44 = sub i32 %v42, %arg3
  store i32 %v44, ptr %v41
  br label %if.end.3
if.else.4:
  %v46 = getelementptr [512 x i32], ptr %arg0, i32 0, i32 %v28
  %v47 = load i32, ptr %v2
  %v49 = mul i32 %arg3, 2
  %v50 = add i32 %v47, %v49
  store i32 %v50, ptr %v46
  br label %if.end.3
if.end.3:
  %v52 = getelementptr [512 x i32], ptr %arg1, i32 0, i32 %v28
  %v55 = load i32, ptr %v30
  %v57 = getelementptr [512 x i32], ptr %arg0, i32 0, i32 %v28
  %v58 = load i32, ptr %v57
  %v59 = add i32 %v55, %v58
  store i32 %v59, ptr %v52
  %v63 = load i32, ptr %v30
  %v64 = add i32 %merge20, %v63
  %v68 = add i32 %v64, %v59
  store i32 %v68, ptr %v30
  %v76 = add i32 %v68, %v68
  %v77 = load i32, ptr %v2
  %v78 = add i32 %v77, 1
  store i32 %v78, ptr %v2
  %v81 = icmp slt i32 %v78, %arg2
  br i1 %v81, label %while.body.0, label %while.end.1
while.end.1:
  %merge13 = phi i32 [ 0, %entry ], [ %v76, %if.end.3 ]
  ret i32 %merge13

}

define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v3 = call i32 @read()
  %v8 = icmp slt i32 0, %v1
  br i1 %v8, label %while.body.0, label %while.end.1
while.body.0:
  %merge1 = phi i32 [ 0, %entry ], [ %v124, %partial.71 ]
  %merge0 = phi i32 [ 0, %entry ], [ %v109, %partial.71 ]
  %v126 = add i32 %merge0, 1
  %v127 = icmp slt i32 %v126, %v1
  br i1 %v127, label %partial.71, label %partial.72
while.end.1:
  %merge11 = phi i32 [ 0, %entry ], [ %merge1, %partial.72 ], [ %v153, %partial.73 ]
  %v51 = icmp eq i32 %v3, 0
  br i1 %v51, label %if.then.2, label %if.else.4
if.then.2:
  %v55 = call i32 @spl.fn.worker(ptr @spl.global.g, ptr @spl.global.g, i32 %v1, i32 %merge11)
  %v56 = add i32 %merge11, %v55
  br label %if.end.3
if.else.4:
  %v58 = getelementptr [513 x i32], ptr @spl.global.g, i32 0, i32 1
  %v61 = call i32 @spl.fn.worker(ptr @spl.global.g, ptr %v58, i32 %v1, i32 %merge11)
  %v62 = add i32 %merge11, %v61
  br label %if.end.3
if.end.3:
  %merge8 = phi i32 [ %v56, %if.then.2 ], [ %v62, %if.else.4 ]
  %v64 = call i32 @write(i32 %merge8)
  %v65 = getelementptr [513 x i32], ptr @spl.global.g, i32 0, i32 0
  %v66 = load i32, ptr %v65
  %v67 = call i32 @write(i32 %v66)
  %v68 = getelementptr [513 x i32], ptr @spl.global.g, i32 0, i32 511
  %v69 = load i32, ptr %v68
  %v70 = call i32 @write(i32 %v69)
  ret i32 0
partial.71:
  %v74 = sext i32 %merge0 to i64
  %v75 = mul i64 %v74, 2151686161
  %v76 = ashr i64 %v75, 40
  %v77 = trunc i64 %v76 to i32
  %v78 = ashr i32 %merge0, 31
  %v79 = sub i32 %v77, %v78
  %v80 = mul i32 %v79, 511
  %v81 = sub i32 %merge0, %v80
  %v82 = getelementptr [512 x %struct.P], ptr @spl.global.a, i32 0, i32 %v81
  %v154 = insertvalue %struct.P undef, i32 %merge0, 0
  %v155 = insertvalue %struct.P %v154, i32 %v126, 1
  store %struct.P %v155, ptr %v82
  %v85 = getelementptr [512 x %struct.P], ptr @spl.global.b, i32 0, i32 %v81
  %v87 = getelementptr %struct.P, ptr %v82, i32 0, i32 0
  %v88 = load i32, ptr %v87
  %v89 = mul i32 %merge0, 3
  %v156 = insertvalue %struct.P undef, i32 %v88, 0
  %v157 = insertvalue %struct.P %v156, i32 %v89, 1
  store %struct.P %v157, ptr %v85
  %v92 = getelementptr %struct.P, ptr %v85, i32 0, i32 0
  %v93 = load i32, ptr %v92
  %v94 = add i32 %merge1, %v93
  %v96 = getelementptr %struct.P, ptr %v82, i32 0, i32 1
  %v97 = load i32, ptr %v96
  %v98 = add i32 %v94, %v97
  %v100 = sext i32 %v126 to i64
  %v101 = mul i64 %v100, 2151686161
  %v102 = ashr i64 %v101, 40
  %v103 = trunc i64 %v102 to i32
  %v104 = ashr i32 %v126, 31
  %v105 = sub i32 %v103, %v104
  %v106 = mul i32 %v105, 511
  %v107 = sub i32 %v126, %v106
  %v108 = getelementptr [512 x %struct.P], ptr @spl.global.a, i32 0, i32 %v107
  %v109 = add i32 %v126, 1
  %v158 = insertvalue %struct.P undef, i32 %v126, 0
  %v159 = insertvalue %struct.P %v158, i32 %v109, 1
  store %struct.P %v159, ptr %v108
  %v111 = getelementptr [512 x %struct.P], ptr @spl.global.b, i32 0, i32 %v107
  %v113 = getelementptr %struct.P, ptr %v108, i32 0, i32 0
  %v114 = load i32, ptr %v113
  %v115 = mul i32 %v126, 3
  %v160 = insertvalue %struct.P undef, i32 %v114, 0
  %v161 = insertvalue %struct.P %v160, i32 %v115, 1
  store %struct.P %v161, ptr %v111
  %v118 = getelementptr %struct.P, ptr %v111, i32 0, i32 0
  %v119 = load i32, ptr %v118
  %v120 = add i32 %v98, %v119
  %v122 = getelementptr %struct.P, ptr %v108, i32 0, i32 1
  %v123 = load i32, ptr %v122
  %v124 = add i32 %v120, %v123
  br label %while.body.0
partial.72:
  %v128 = icmp slt i32 %merge0, %v1
  br i1 %v128, label %partial.73, label %while.end.1
partial.73:
  %v129 = sext i32 %merge0 to i64
  %v130 = mul i64 %v129, 2151686161
  %v131 = ashr i64 %v130, 40
  %v132 = trunc i64 %v131 to i32
  %v133 = ashr i32 %merge0, 31
  %v134 = sub i32 %v132, %v133
  %v135 = mul i32 %v134, 511
  %v136 = sub i32 %merge0, %v135
  %v137 = getelementptr [512 x %struct.P], ptr @spl.global.a, i32 0, i32 %v136
  %v162 = insertvalue %struct.P undef, i32 %merge0, 0
  %v163 = insertvalue %struct.P %v162, i32 %v126, 1
  store %struct.P %v163, ptr %v137
  %v140 = getelementptr [512 x %struct.P], ptr @spl.global.b, i32 0, i32 %v136
  %v142 = getelementptr %struct.P, ptr %v137, i32 0, i32 0
  %v143 = load i32, ptr %v142
  %v144 = mul i32 %merge0, 3
  %v164 = insertvalue %struct.P undef, i32 %v143, 0
  %v165 = insertvalue %struct.P %v164, i32 %v144, 1
  store %struct.P %v165, ptr %v140
  %v147 = getelementptr %struct.P, ptr %v140, i32 0, i32 0
  %v148 = load i32, ptr %v147
  %v149 = add i32 %merge1, %v148
  %v151 = getelementptr %struct.P, ptr %v137, i32 0, i32 1
  %v152 = load i32, ptr %v151
  %v153 = add i32 %v149, %v152
  br label %while.end.1

}
