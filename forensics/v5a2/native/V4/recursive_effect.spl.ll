declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

@spl.global.out = global [4 x i32] zeroinitializer








define i32 @spl.fn.recur(i32 %arg0, i32 %arg1) {
entry:
  br label %tail.loop
tail.loop:
  %v12 = phi i32 [ %arg0, %entry ], [ %v6, %if.end.1 ]
  %v13 = phi i32 [ %arg1, %entry ], [ %v10, %if.end.1 ]
  %v3 = icmp sle i32 %v12, 0
  br i1 %v3, label %if.then.0, label %if.end.1
if.then.0:
  ret i32 %v13
if.end.1:
  %v6 = sub i32 %v12, 1
  %v8 = mul i32 %v13, 3
  %v10 = add i32 %v8, %v12
  br label %tail.loop

}

define i32 @spl.fn.choose(i32 %arg0, i32 %arg1) {
entry:
  %v3 = sext i32 %arg0 to i64
  %v4 = mul i64 %v3, 2863311531
  %v5 = ashr i64 %v4, 33
  %v6 = trunc i64 %v5 to i32
  %v7 = ashr i32 %arg0, 31
  %v8 = sub i32 %v6, %v7
  %v9 = mul i32 %v8, 3
  %v10 = sub i32 %arg0, %v9
  %v11 = icmp eq i32 %v10, 0
  br i1 %v11, label %if.then.0, label %if.end.1
if.then.0:
  %v12 = getelementptr [4 x i32], ptr @spl.global.out, i32 0, i32 1
  %v14 = load i32, ptr %v12
  %v15 = add i32 %v14, 1
  store i32 %v15, ptr %v12
  %v18 = add i32 %arg0, %arg1
  %v21 = add i32 %v18, %v15
  ret i32 %v21
if.end.1:
  %v24 = sub i32 %arg0, %arg1
  ret i32 %v24

}

define i32 @spl.fn.chain(i32 %arg0, i32 %arg1) {
entry:
  %v17 = sext i32 %arg0 to i64
  %v18 = mul i64 %v17, 2863311531
  %v19 = ashr i64 %v18, 33
  %v20 = trunc i64 %v19 to i32
  %v21 = ashr i32 %arg0, 31
  %v22 = sub i32 %v20, %v21
  %v23 = mul i32 %v22, 3
  %v24 = sub i32 %arg0, %v23
  %v25 = icmp eq i32 %v24, 0
  br i1 %v25, label %inline.32, label %inline.33
inline.32:
  %v26 = getelementptr [4 x i32], ptr @spl.global.out, i32 0, i32 1
  %v27 = load i32, ptr %v26
  %v28 = add i32 %v27, 1
  store i32 %v28, ptr %v26
  %v29 = add i32 %arg0, %arg1
  %v30 = add i32 %v29, %v28
  br label %inline.34
inline.33:
  %v31 = sub i32 %arg0, %arg1
  br label %inline.34
inline.34:
  %v4 = phi i32 [ %v30, %inline.32 ], [ %v31, %inline.33 ]
  %v7 = mul i64 %v17, 780903145
  %v8 = ashr i64 %v7, 33
  %v9 = trunc i64 %v8 to i32
  %v11 = sub i32 %v9, %v21
  %v12 = mul i32 %v11, 11
  %v13 = sub i32 %arg0, %v12
  %v15 = call i32 @spl.fn.recur(i32 %v13, i32 %arg1)
  %v16 = add i32 %v4, %v15
  ret i32 %v16

}

define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v3 = call i32 @read()
  %v8 = icmp slt i32 0, %v1
  %v122 = getelementptr [4 x i32], ptr @spl.global.out, i32 0, i32 1
  br i1 %v8, label %while.body.0, label %while.end.1
while.body.0:
  %merge1 = phi i32 [ 0, %entry ], [ %v39, %inline.184 ]
  %merge0 = phi i32 [ 0, %entry ], [ %v38, %inline.184 ]
  %v40 = add i32 %merge1, 1
  %v41 = icmp slt i32 %v40, %v1
  br i1 %v41, label %partial.27, label %partial.28
while.end.1:
  %merge4 = phi i32 [ 0, %entry ], [ %merge0, %partial.28 ], [ %v46, %partial.29 ]
  %v23 = call i32 @write(i32 %merge4)
  %v25 = load i32, ptr %v122
  %v26 = call i32 @write(i32 %v25)
  ret i32 0
partial.27:
  %v113 = sext i32 %merge1 to i64
  %v114 = mul i64 %v113, 2863311531
  %v115 = ashr i64 %v114, 33
  %v116 = trunc i64 %v115 to i32
  %v117 = ashr i32 %merge1, 31
  %v118 = sub i32 %v116, %v117
  %v119 = mul i32 %v118, 3
  %v120 = sub i32 %merge1, %v119
  %v121 = icmp eq i32 %v120, 0
  br i1 %v121, label %inline.128, label %inline.129
inline.128:
  %v123 = load i32, ptr %v122
  %v124 = add i32 %v123, 1
  store i32 %v124, ptr %v122
  %v125 = add i32 %merge1, %v3
  %v126 = add i32 %v125, %v124
  br label %inline.130
inline.129:
  %v127 = sub i32 %merge1, %v3
  br label %inline.130
inline.130:
  %v47 = phi i32 [ %v126, %inline.128 ], [ %v127, %inline.129 ]
  %v49 = mul i64 %v113, 780903145
  %v50 = ashr i64 %v49, 33
  %v51 = trunc i64 %v50 to i32
  %v53 = sub i32 %v51, %v117
  %v54 = mul i32 %v53, 11
  %v55 = sub i32 %merge1, %v54
  %v56 = call i32 @spl.fn.recur(i32 %v55, i32 %v3)
  %v57 = add i32 %v47, %v56
  %v31 = add i32 %merge0, %v57
  br i1 %v121, label %inline.146, label %inline.147
inline.146:
  %v141 = load i32, ptr %v122
  %v142 = add i32 %v141, 1
  store i32 %v142, ptr %v122
  %v143 = add i32 %merge1, 7
  %v144 = add i32 %v143, %v142
  br label %inline.148
inline.147:
  %v145 = sub i32 %merge1, 7
  br label %inline.148
inline.148:
  %v58 = phi i32 [ %v144, %inline.146 ], [ %v145, %inline.147 ]
  %v67 = call i32 @spl.fn.recur.const.2(i32 %v55, i32 7)
  %v68 = add i32 %v58, %v67
  %v33 = add i32 %v31, %v68
  %v149 = sext i32 %v40 to i64
  %v150 = mul i64 %v149, 2863311531
  %v151 = ashr i64 %v150, 33
  %v152 = trunc i64 %v151 to i32
  %v153 = ashr i32 %v40, 31
  %v154 = sub i32 %v152, %v153
  %v155 = mul i32 %v154, 3
  %v156 = sub i32 %v40, %v155
  %v157 = icmp eq i32 %v156, 0
  br i1 %v157, label %inline.164, label %inline.165
inline.164:
  %v159 = load i32, ptr %v122
  %v160 = add i32 %v159, 1
  store i32 %v160, ptr %v122
  %v161 = add i32 %v40, %v3
  %v162 = add i32 %v161, %v160
  br label %inline.166
inline.165:
  %v163 = sub i32 %v40, %v3
  br label %inline.166
inline.166:
  %v69 = phi i32 [ %v162, %inline.164 ], [ %v163, %inline.165 ]
  %v71 = mul i64 %v149, 780903145
  %v72 = ashr i64 %v71, 33
  %v73 = trunc i64 %v72 to i32
  %v75 = sub i32 %v73, %v153
  %v76 = mul i32 %v75, 11
  %v77 = sub i32 %v40, %v76
  %v78 = call i32 @spl.fn.recur(i32 %v77, i32 %v3)
  %v79 = add i32 %v69, %v78
  %v36 = add i32 %v33, %v79
  br i1 %v157, label %inline.182, label %inline.183
inline.182:
  %v177 = load i32, ptr %v122
  %v178 = add i32 %v177, 1
  store i32 %v178, ptr %v122
  %v179 = add i32 %v40, 7
  %v180 = add i32 %v179, %v178
  br label %inline.184
inline.183:
  %v181 = sub i32 %v40, 7
  br label %inline.184
inline.184:
  %v80 = phi i32 [ %v180, %inline.182 ], [ %v181, %inline.183 ]
  %v89 = call i32 @spl.fn.recur.const.2(i32 %v77, i32 7)
  %v90 = add i32 %v80, %v89
  %v38 = add i32 %v36, %v90
  %v39 = add i32 %v40, 1
  br label %while.body.0
partial.28:
  %v42 = icmp slt i32 %merge1, %v1
  br i1 %v42, label %partial.29, label %while.end.1
partial.29:
  %v91 = call i32 @spl.fn.choose(i32 %merge1, i32 %v3)
  %v92 = sext i32 %merge1 to i64
  %v93 = mul i64 %v92, 780903145
  %v94 = ashr i64 %v93, 33
  %v95 = trunc i64 %v94 to i32
  %v96 = ashr i32 %merge1, 31
  %v97 = sub i32 %v95, %v96
  %v98 = mul i32 %v97, 11
  %v99 = sub i32 %merge1, %v98
  %v100 = call i32 @spl.fn.recur(i32 %v99, i32 %v3)
  %v101 = add i32 %v91, %v100
  %v44 = add i32 %merge0, %v101
  %v102 = call i32 @spl.fn.choose.const.1(i32 %merge1, i32 7)
  %v111 = call i32 @spl.fn.recur.const.2(i32 %v99, i32 7)
  %v112 = add i32 %v102, %v111
  %v46 = add i32 %v44, %v112
  br label %while.end.1

}

define i32 @spl.fn.chain.const.0(i32 %arg0, i32 %arg1) {
entry:
  %v17 = sext i32 %arg0 to i64
  %v18 = mul i64 %v17, 2863311531
  %v19 = ashr i64 %v18, 33
  %v20 = trunc i64 %v19 to i32
  %v21 = ashr i32 %arg0, 31
  %v22 = sub i32 %v20, %v21
  %v23 = mul i32 %v22, 3
  %v24 = sub i32 %arg0, %v23
  %v25 = icmp eq i32 %v24, 0
  br i1 %v25, label %inline.32, label %inline.33
inline.32:
  %v26 = getelementptr [4 x i32], ptr @spl.global.out, i32 0, i32 1
  %v27 = load i32, ptr %v26
  %v28 = add i32 %v27, 1
  store i32 %v28, ptr %v26
  %v29 = add i32 %arg0, 7
  %v30 = add i32 %v29, %v28
  br label %inline.34
inline.33:
  %v31 = sub i32 %arg0, 7
  br label %inline.34
inline.34:
  %v4 = phi i32 [ %v30, %inline.32 ], [ %v31, %inline.33 ]
  %v7 = mul i64 %v17, 780903145
  %v8 = ashr i64 %v7, 33
  %v9 = trunc i64 %v8 to i32
  %v11 = sub i32 %v9, %v21
  %v12 = mul i32 %v11, 11
  %v13 = sub i32 %arg0, %v12
  %v15 = call i32 @spl.fn.recur.const.2(i32 %v13, i32 7)
  %v16 = add i32 %v4, %v15
  ret i32 %v16

}

define i32 @spl.fn.choose.const.1(i32 %arg0, i32 %arg1) {
entry:
  %v3 = sext i32 %arg0 to i64
  %v4 = mul i64 %v3, 2863311531
  %v5 = ashr i64 %v4, 33
  %v6 = trunc i64 %v5 to i32
  %v7 = ashr i32 %arg0, 31
  %v8 = sub i32 %v6, %v7
  %v9 = mul i32 %v8, 3
  %v10 = sub i32 %arg0, %v9
  %v11 = icmp eq i32 %v10, 0
  br i1 %v11, label %if.then.0, label %if.end.1
if.then.0:
  %v12 = getelementptr [4 x i32], ptr @spl.global.out, i32 0, i32 1
  %v14 = load i32, ptr %v12
  %v15 = add i32 %v14, 1
  store i32 %v15, ptr %v12
  %v18 = add i32 %arg0, 7
  %v21 = add i32 %v18, %v15
  ret i32 %v21
if.end.1:
  %v24 = sub i32 %arg0, 7
  ret i32 %v24

}

define i32 @spl.fn.recur.const.2(i32 %arg0, i32 %arg1) {
entry:
  br label %tail.loop
tail.loop:
  %v12 = phi i32 [ %arg0, %entry ], [ %v6, %if.end.1 ]
  %v13 = phi i32 [ 7, %entry ], [ %v10, %if.end.1 ]
  %v3 = icmp sle i32 %v12, 0
  br i1 %v3, label %if.then.0, label %if.end.1
if.then.0:
  ret i32 %v13
if.end.1:
  %v6 = sub i32 %v12, 1
  %v8 = mul i32 %v13, 3
  %v10 = add i32 %v8, %v12
  br label %tail.loop

}
