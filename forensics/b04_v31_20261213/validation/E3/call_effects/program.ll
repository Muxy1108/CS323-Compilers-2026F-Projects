declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

@spl.global.a = global [2 x i32] zeroinitializer
@spl.global.b = global [2 x i32] zeroinitializer








define i32 @spl.fn.score(i32 %arg0) {
entry:
  %v2 = icmp sgt i32 %arg0, 0
  br i1 %v2, label %if.then.0, label %if.end.1
if.then.0:
  %v4 = getelementptr [2 x i32], ptr @spl.global.a, i32 0, i32 1
  %v5 = load i32, ptr %v4
  %v6 = add i32 %arg0, %v5
  ret i32 %v6
if.end.1:
  %v7 = getelementptr [2 x i32], ptr @spl.global.a, i32 0, i32 1
  %v8 = load i32, ptr %v7
  ret i32 %v8

}

define i32 @spl.fn.update(ptr %arg0, ptr %arg1, i32 %arg2) {
entry:
  %v2 = icmp sgt i32 %arg2, 0
  br i1 %v2, label %if.then.0, label %if.else.2
if.then.0:
  %v3 = getelementptr [2 x i32], ptr %arg1, i32 0, i32 0
  %v4 = getelementptr [2 x i32], ptr %arg0, i32 0, i32 0
  %v5 = load i32, ptr %v4
  %v7 = add i32 %v5, %arg2
  store i32 %v7, ptr %v3
  br label %if.end.1
if.else.2:
  %v8 = getelementptr [2 x i32], ptr %arg1, i32 0, i32 0
  %v9 = getelementptr [2 x i32], ptr %arg0, i32 0, i32 0
  %v10 = load i32, ptr %v9
  %v12 = sub i32 %v10, %arg2
  store i32 %v12, ptr %v8
  br label %if.end.1
if.end.1:
  %v13 = getelementptr [2 x i32], ptr %arg1, i32 0, i32 0
  %v14 = load i32, ptr %v13
  ret i32 %v14

}

define i32 @spl.fn.relay(ptr %arg0, ptr %arg1, i32 %arg2) {
entry:
  %v3 = icmp sgt i32 %arg2, 0
  br i1 %v3, label %inline.14, label %inline.15
inline.14:
  %v4 = getelementptr [2 x i32], ptr %arg1, i32 0, i32 0
  %v5 = getelementptr [2 x i32], ptr %arg0, i32 0, i32 0
  %v6 = load i32, ptr %v5
  %v7 = add i32 %v6, %arg2
  store i32 %v7, ptr %v4
  br label %inline.16
inline.15:
  %v8 = getelementptr [2 x i32], ptr %arg1, i32 0, i32 0
  %v9 = getelementptr [2 x i32], ptr %arg0, i32 0, i32 0
  %v10 = load i32, ptr %v9
  %v11 = sub i32 %v10, %arg2
  store i32 %v11, ptr %v8
  br label %inline.16
inline.16:
  %v12 = getelementptr [2 x i32], ptr %arg1, i32 0, i32 0
  %v13 = load i32, ptr %v12
  ret i32 %v13

}

define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v4 = getelementptr [2 x i32], ptr @spl.global.a, i32 0, i32 0
  store i32 5, ptr %v4
  %v7 = icmp slt i32 0, %v1
  %v56 = getelementptr [2 x i32], ptr @spl.global.b, i32 0, i32 0
  br i1 %v7, label %while.body.0, label %while.end.1
while.body.0:
  %merge0 = phi i32 [ 0, %entry ], [ %v18, %inline.60 ]
  %merge1 = phi i32 [ 0, %entry ], [ %v16, %inline.60 ]
  %v36 = icmp sgt i32 %merge0, 0
  br i1 %v36, label %inline.42, label %inline.43
inline.42:
  %v37 = getelementptr [2 x i32], ptr @spl.global.a, i32 0, i32 1
  %v38 = load i32, ptr %v37
  %v39 = add i32 %merge0, %v38
  br label %inline.44
inline.43:
  %v40 = getelementptr [2 x i32], ptr @spl.global.a, i32 0, i32 1
  %v41 = load i32, ptr %v40
  br label %inline.44
inline.44:
  %v10 = phi i32 [ %v39, %inline.42 ], [ %v41, %inline.43 ]
  %v47 = icmp sgt i32 %v10, 0
  br i1 %v47, label %inline.58, label %inline.59
inline.58:
  %v50 = load i32, ptr %v4
  %v51 = add i32 %v50, %v10
  store i32 %v51, ptr %v56
  br label %inline.60
inline.59:
  %v54 = load i32, ptr %v4
  %v55 = sub i32 %v54, %v10
  store i32 %v55, ptr %v56
  br label %inline.60
inline.60:
  %v57 = load i32, ptr %v56
  %v16 = add i32 %merge1, 5
  %v18 = add i32 %merge0, 1
  %v21 = icmp slt i32 %v18, %v1
  br i1 %v21, label %while.body.0, label %while.end.1
while.end.1:
  %merge3 = phi i32 [ 0, %entry ], [ %v16, %inline.60 ]
  %v24 = load i32, ptr %v4
  %v65 = add i32 %v24, 2
  store i32 %v65, ptr %v4
  %v27 = call i32 @write(i32 %merge3)
  %v29 = call i32 @write(i32 %v24)
  %v31 = load i32, ptr %v4
  %v32 = call i32 @write(i32 %v31)
  %v34 = load i32, ptr %v56
  %v35 = call i32 @write(i32 %v34)
  ret i32 0

}

define i32 @spl.fn.relay.const.0(ptr %arg0, ptr %arg1, i32 %arg2) {
entry:
  %v3 = getelementptr [2 x i32], ptr %arg1, i32 0, i32 0
  %v4 = getelementptr [2 x i32], ptr %arg0, i32 0, i32 0
  %v5 = load i32, ptr %v4
  %v6 = add i32 %v5, 2
  store i32 %v6, ptr %v3
  ret i32 %v6

}

define i32 @spl.fn.update.const.1(ptr %arg0, ptr %arg1, i32 %arg2) {
entry:
  %v3 = getelementptr [2 x i32], ptr %arg1, i32 0, i32 0
  %v4 = getelementptr [2 x i32], ptr %arg0, i32 0, i32 0
  %v5 = load i32, ptr %v4
  %v7 = add i32 %v5, 2
  store i32 %v7, ptr %v3
  ret i32 %v7

}
