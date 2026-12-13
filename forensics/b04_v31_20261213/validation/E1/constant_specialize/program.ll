declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)





define i32 @spl.fn.choose(i32 %arg0, i32 %arg1) {
entry:
  %v3 = icmp eq i32 %arg1, 1
  br i1 %v3, label %if.then.0, label %if.end.1
if.then.0:
  %v5 = add i32 %arg0, 7
  ret i32 %v5
if.end.1:
  %v7 = icmp eq i32 %arg1, 0
  br i1 %v7, label %if.then.2, label %if.end.3
if.then.2:
  %v9 = sub i32 %arg0, 7
  ret i32 %v9
if.end.3:
  ret i32 %arg0

}

define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v12 = add i32 %v1, 7
  %v4 = call i32 @write(i32 %v12)
  %v13 = sub i32 %v1, 7
  %v7 = call i32 @write(i32 %v13)
  %v14 = icmp eq i32 %v1, 1
  br i1 %v14, label %inline.22, label %inline.19
inline.19:
  %v16 = icmp eq i32 %v1, 0
  br i1 %v16, label %inline.20, label %inline.22
inline.20:
  br label %inline.22
inline.22:
  %v10 = phi i32 [ %v12, %entry ], [ %v13, %inline.20 ], [ %v1, %inline.19 ]
  %v11 = call i32 @write(i32 %v10)
  ret i32 0

}

define i32 @spl.fn.choose.const.0(i32 %arg0, i32 %arg1) {
entry:
  %v5 = add i32 %arg0, 7
  ret i32 %v5

}

define i32 @spl.fn.choose.const.1(i32 %arg0, i32 %arg1) {
entry:
  %v9 = sub i32 %arg0, 7
  ret i32 %v9

}
