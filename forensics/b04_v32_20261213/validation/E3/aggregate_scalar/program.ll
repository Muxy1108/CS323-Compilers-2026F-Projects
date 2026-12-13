declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

%struct.Pair = type { i32, i32 }




define %struct.Pair @spl.fn.pick(i32 %arg0) {
entry:
  %v8 = insertvalue %struct.Pair undef, i32 8, 1
  %v4 = icmp ne i32 %arg0, 0
  br i1 %v4, label %if.then.0, label %if.else.2
if.then.0:
  %v10 = insertvalue %struct.Pair %v8, i32 1, 0
  br label %if.end.1
if.else.2:
  %v12 = insertvalue %struct.Pair %v8, i32 2, 0
  br label %if.end.1
if.end.1:
  %v13 = phi %struct.Pair [ %v10, %if.then.0 ], [ %v12, %if.else.2 ]
  ret %struct.Pair %v13

}

define i32 @main0() {
entry:
  %v2 = alloca i32
  %v1 = call i32 @read()
  store i32 0, ptr %v2
  %v5 = icmp sgt i32 %v1, 0
  br i1 %v5, label %if.end.1, label %if.else.2
if.else.2:
  br label %if.end.1
if.end.1:
  %v69 = phi i32 [ 4, %entry ], [ 7, %if.else.2 ]
  %v12 = icmp slt i32 0, %v1
  br i1 %v12, label %while.body.3, label %while.end.4
while.body.3:
  %v70 = phi i32 [ %v69, %if.end.1 ], [ %v44, %if.end.6 ]
  %v16 = load i32, ptr %v2
  %v17 = lshr i32 %v16, 31
  %v18 = add i32 %v16, %v17
  %v19 = and i32 %v18, -2
  %v20 = sub i32 %v16, %v19
  %v21 = icmp ne i32 %v20, 0
  br i1 %v21, label %if.then.5, label %if.else.7
if.then.5:
  %v24 = add i32 %v16, 2
  br label %if.end.6
if.else.7:
  %v27 = add i32 %v16, 1
  br label %if.end.6
if.end.6:
  %v71 = phi i32 [ %v24, %if.then.5 ], [ %v27, %if.else.7 ]
  %v44 = add i32 %v71, %v70
  %v46 = add i32 %v16, 1
  store i32 %v46, ptr %v2
  %v49 = icmp slt i32 %v46, %v1
  br i1 %v49, label %while.body.3, label %while.end.4
while.end.4:
  %v66 = phi i32 [ %v69, %if.end.1 ], [ %v44, %if.end.6 ]
  %v53 = zext i1 %v5 to i32
  %v72 = insertvalue %struct.Pair undef, i32 8, 1
  %v73 = icmp ne i32 %v53, 0
  br i1 %v73, label %inline.77, label %inline.78
inline.77:
  %v74 = insertvalue %struct.Pair %v72, i32 1, 0
  br label %inline.79
inline.78:
  %v75 = insertvalue %struct.Pair %v72, i32 2, 0
  br label %inline.79
inline.79:
  %v76 = phi %struct.Pair [ %v74, %inline.77 ], [ %v75, %inline.78 ]
  %v58 = call i32 @write(i32 %v66)
  %v60 = extractvalue %struct.Pair %v76, 0
  %v62 = extractvalue %struct.Pair %v76, 1
  %v63 = add i32 %v60, %v62
  %v64 = call i32 @write(i32 %v63)
  ret i32 0

}
