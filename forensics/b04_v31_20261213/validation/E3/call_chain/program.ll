declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)







define i32 @spl.fn.leaf(i32 %arg0) {
entry:
  %v2 = mul i32 %arg0, 3
  %v3 = add i32 %v2, 1
  ret i32 %v3

}

define i32 @spl.fn.middle(i32 %arg0) {
entry:
  %v2 = icmp sgt i32 %arg0, 0
  br i1 %v2, label %if.then.0, label %if.end.1
if.then.0:
  %v8 = mul i32 %arg0, 3
  %v9 = add i32 %v8, 1
  ret i32 %v9
if.end.1:
  %v6 = sub i32 0, %arg0
  %v10 = mul i32 %v6, 3
  %v11 = add i32 %v10, 1
  ret i32 %v11

}

define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v7 = icmp sgt i32 %v1, 0
  br i1 %v7, label %inline.11, label %inline.12
inline.11:
  %v15 = mul i32 %v1, 3
  %v16 = add i32 %v15, 1
  br label %inline.13
inline.12:
  %v9 = sub i32 0, %v1
  %v17 = mul i32 %v9, 3
  %v18 = add i32 %v17, 1
  br label %inline.13
inline.13:
  %v3 = phi i32 [ %v16, %inline.11 ], [ %v18, %inline.12 ]
  %v4 = call i32 @write(i32 %v3)
  %v6 = call i32 @write(i32 1)
  ret i32 0

}

define i32 @spl.fn.middle.const.0(i32 %arg0) {
entry:
  ret i32 1

}

define i32 @spl.fn.leaf.const.1(i32 %arg0) {
entry:
  ret i32 1

}
