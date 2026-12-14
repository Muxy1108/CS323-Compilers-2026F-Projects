declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

%struct.Cell = type { i32, i32, i32 }
@spl.global.cells = global [8192 x %struct.Cell] zeroinitializer
@spl.global.state = global [8192 x i32] zeroinitializer




define i32 @spl.fn.touch(i32 %arg0, i32 %arg1) {
entry:
  %v3 = sext i32 %arg0 to i64
  %v4 = mul i64 %v3, 2454267027
  %v5 = ashr i64 %v4, 34
  %v6 = trunc i64 %v5 to i32
  %v7 = ashr i32 %arg0, 31
  %v8 = sub i32 %v6, %v7
  %v9 = mul i32 %v8, 7
  %v10 = sub i32 %arg0, %v9
  %v11 = icmp sgt i32 %v10, 2
  br i1 %v11, label %if.then.0, label %if.end.1
if.then.0:
  %v13 = mul i32 %arg0, 3
  %v15 = add i32 %v13, %arg1
  ret i32 %v15
if.end.1:
  %v18 = mul i32 %arg1, 2
  %v19 = sub i32 %arg0, %v18
  ret i32 %v19

}

define i32 @main0() {
entry:
  %v11 = alloca i32
  %v1 = call i32 @read()
  %v3 = call i32 @read()
  %v5 = call i32 @read()
  %v10 = icmp slt i32 0, %v1
  %v13 = sub i32 %v3, 1
  %v15 = icmp sge i32 %v13, 0
  br i1 %v10, label %while.body.0, label %while.end.1
while.body.0:
  %merge30 = phi i32 [ 0, %entry ], [ %v78, %while.end.3 ]
  %merge34 = phi i32 [ 0, %entry ], [ %merge37, %while.end.3 ]
  store i32 %v13, ptr %v11
  br i1 %v15, label %while.body.2, label %while.end.3
while.body.2:
  %merge3 = phi i32 [ %merge34, %while.body.0 ], [ %v71, %if.end.5 ]
  %v17 = load i32, ptr %v11
  %v91 = sext i32 %v17 to i64
  %v92 = mul i64 %v91, 2454267027
  %v93 = ashr i64 %v92, 34
  %v94 = trunc i64 %v93 to i32
  %v95 = ashr i32 %v17, 31
  %v96 = sub i32 %v94, %v95
  %v97 = mul i32 %v96, 7
  %v98 = sub i32 %v17, %v97
  %v99 = icmp sgt i32 %v98, 2
  br i1 %v99, label %ipo.90.if.then.0, label %ipo.90.if.end.1
ipo.90.if.then.0:
  %v100 = mul i32 %v17, 3
  %v101 = add i32 %v100, %merge30
  br label %ipo.90.return
ipo.90.if.end.1:
  %v102 = mul i32 %merge30, 2
  %v103 = sub i32 %v17, %v102
  br label %ipo.90.return
ipo.90.return:
  %v19 = phi i32 [ %v101, %ipo.90.if.then.0 ], [ %v103, %ipo.90.if.end.1 ]
  %v105 = sext i32 %merge3 to i64
  %v106 = mul i64 %v105, 2454267027
  %v107 = ashr i64 %v106, 34
  %v108 = trunc i64 %v107 to i32
  %v109 = ashr i32 %merge3, 31
  %v110 = sub i32 %v108, %v109
  %v111 = mul i32 %v110, 7
  %v112 = sub i32 %merge3, %v111
  %v113 = icmp sgt i32 %v112, 2
  br i1 %v113, label %ipo.104.if.then.0, label %ipo.104.if.end.1
ipo.104.if.then.0:
  %v114 = mul i32 %merge3, 3
  %v115 = add i32 %v114, %v17
  br label %ipo.104.return
ipo.104.if.end.1:
  %v116 = mul i32 %v17, 2
  %v117 = sub i32 %merge3, %v116
  br label %ipo.104.return
ipo.104.return:
  %v23 = phi i32 [ %v115, %ipo.104.if.then.0 ], [ %v117, %ipo.104.if.end.1 ]
  %v25 = getelementptr [8192 x %struct.Cell], ptr @spl.global.cells, i32 0, i32 %v17
  %v26 = getelementptr %struct.Cell, ptr %v25, i32 0, i32 0
  %v30 = load i32, ptr %v26
  %v32 = add i32 %v30, %v19
  store i32 %v32, ptr %v26
  %v35 = getelementptr %struct.Cell, ptr %v25, i32 0, i32 1
  store i32 %v23, ptr %v35
  %v39 = and i32 %v95, 3
  %v40 = add i32 %v17, %v39
  %v41 = and i32 %v40, -4
  %v42 = sub i32 %v17, %v41
  %v43 = icmp eq i32 %v42, 0
  br i1 %v43, label %if.then.4, label %if.else.6
if.then.4:
  %v44 = load i32, ptr %v11
  %v45 = getelementptr [8192 x %struct.Cell], ptr @spl.global.cells, i32 0, i32 %v44
  %v46 = getelementptr %struct.Cell, ptr %v45, i32 0, i32 2
  %v48 = getelementptr [8192 x i32], ptr @spl.global.state, i32 0, i32 %v44
  %v49 = load i32, ptr %v48
  %v52 = getelementptr %struct.Cell, ptr %v45, i32 0, i32 0
  %v53 = load i32, ptr %v52
  %v54 = add i32 %v49, %v53
  store i32 %v54, ptr %v46
  br label %if.end.5
if.else.6:
  %v55 = load i32, ptr %v11
  %v56 = getelementptr [8192 x %struct.Cell], ptr @spl.global.cells, i32 0, i32 %v55
  %v57 = getelementptr %struct.Cell, ptr %v56, i32 0, i32 2
  %v60 = sub i32 %v23, %v19
  store i32 %v60, ptr %v57
  br label %if.end.5
if.end.5:
  %v61 = load i32, ptr %v11
  %v62 = getelementptr [8192 x i32], ptr @spl.global.state, i32 0, i32 %v61
  %v64 = getelementptr [8192 x %struct.Cell], ptr @spl.global.cells, i32 0, i32 %v61
  %v65 = getelementptr %struct.Cell, ptr %v64, i32 0, i32 2
  %v66 = load i32, ptr %v65
  store i32 %v66, ptr %v62
  %v71 = add i32 %merge3, %v66
  %v74 = sub i32 %v61, %v5
  store i32 %v74, ptr %v11
  %v76 = icmp sge i32 %v74, 0
  br i1 %v76, label %while.body.2, label %while.end.3
while.end.3:
  %merge37 = phi i32 [ %merge34, %while.body.0 ], [ %v71, %if.end.5 ]
  %v78 = add i32 %merge30, 1
  %v81 = icmp slt i32 %v78, %v1
  br i1 %v81, label %while.body.0, label %while.end.1
while.end.1:
  %merge13 = phi i32 [ 0, %entry ], [ %merge37, %while.end.3 ]
  %v83 = call i32 @write(i32 %merge13)
  %v86 = getelementptr [8192 x %struct.Cell], ptr @spl.global.cells, i32 0, i32 %v13
  %v87 = getelementptr %struct.Cell, ptr %v86, i32 0, i32 0
  %v88 = load i32, ptr %v87
  %v89 = call i32 @write(i32 %v88)
  ret i32 0
}
