declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)





define i32 @spl.fn.recursive(i32 %arg0) {
entry:
  %v2 = icmp eq i32 %arg0, 0
  br i1 %v2, label %if.then.0, label %if.end.1
if.then.0:
  ret i32 1
if.end.1:
  %v5 = sub i32 %arg0, 1
  %v6 = call i32 @spl.fn.recursive(i32 %v5)
  %v7 = add i32 %arg0, %v6
  ret i32 %v7

}

define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v7 = icmp eq i32 %v1, 0
  br i1 %v7, label %inline.13, label %inline.12
inline.12:
  %v8 = sub i32 %v1, 1
  %v16 = icmp eq i32 %v8, 0
  br i1 %v16, label %inline.22, label %inline.21
inline.21:
  %v17 = sub i32 %v8, 1
  %v27 = icmp eq i32 %v17, 0
  br i1 %v27, label %inline.33, label %inline.32
inline.32:
  %v28 = sub i32 %v17, 1
  %v38 = icmp eq i32 %v28, 0
  br i1 %v38, label %inline.44, label %inline.43
inline.43:
  %v39 = sub i32 %v28, 1
  %v40 = call i32 @spl.fn.recursive(i32 %v39)
  %v41 = add i32 %v28, %v40
  br label %inline.44
inline.44:
  %v29 = phi i32 [ 1, %inline.32 ], [ %v41, %inline.43 ]
  %v30 = add i32 %v17, %v29
  br label %inline.33
inline.33:
  %v18 = phi i32 [ 1, %inline.21 ], [ %v30, %inline.44 ]
  %v19 = add i32 %v8, %v18
  br label %inline.22
inline.22:
  %v9 = phi i32 [ 1, %inline.12 ], [ %v19, %inline.33 ]
  %v10 = add i32 %v1, %v9
  br label %inline.13
inline.13:
  %v3 = phi i32 [ 1, %entry ], [ %v10, %inline.22 ]
  %v4 = call i32 @write(i32 %v3)
  %v36 = call i32 @spl.fn.recursive(i32 1)
  %v37 = add i32 2, %v36
  %v26 = add i32 3, %v37
  %v15 = add i32 4, %v26
  %v6 = call i32 @write(i32 %v15)
  ret i32 0

}

define i32 @spl.fn.recursive.const.0(i32 %arg0) {
entry:
  ret i32 11

}
