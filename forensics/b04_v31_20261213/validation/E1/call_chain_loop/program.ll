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
  %v6 = icmp slt i32 0, %v1
  br i1 %v6, label %while.body.0, label %while.end.1
while.body.0:
  %merge1 = phi i32 [ 0, %entry ], [ %v26, %inline.45 ]
  %merge0 = phi i32 [ 0, %entry ], [ %v25, %inline.45 ]
  %v27 = add i32 %merge1, 1
  %v28 = icmp slt i32 %v27, %v1
  br i1 %v28, label %partial.18, label %partial.19
while.end.1:
  %merge3 = phi i32 [ 0, %entry ], [ %merge0, %partial.19 ], [ %v31, %inline.52 ]
  %v17 = call i32 @write(i32 %merge3)
  ret i32 0
partial.18:
  %v32 = icmp sgt i32 %merge1, 0
  br i1 %v32, label %inline.36, label %inline.37
inline.36:
  %v50 = mul i32 %merge1, 3
  %v51 = add i32 %v50, 1
  br label %inline.38
inline.37:
  %v34 = sub i32 0, %merge1
  %v52 = mul i32 %v34, 3
  %v53 = add i32 %v52, 1
  br label %inline.38
inline.38:
  %v21 = phi i32 [ %v51, %inline.36 ], [ %v53, %inline.37 ]
  %v22 = add i32 %merge0, %v21
  %v39 = icmp sgt i32 %v27, 0
  br i1 %v39, label %inline.43, label %inline.44
inline.43:
  %v54 = mul i32 %v27, 3
  %v55 = add i32 %v54, 1
  br label %inline.45
inline.44:
  %v41 = sub i32 0, %v27
  %v56 = mul i32 %v41, 3
  %v57 = add i32 %v56, 1
  br label %inline.45
inline.45:
  %v24 = phi i32 [ %v55, %inline.43 ], [ %v57, %inline.44 ]
  %v25 = add i32 %v22, %v24
  %v26 = add i32 %v27, 1
  br label %while.body.0
partial.19:
  %v29 = icmp slt i32 %merge1, %v1
  br i1 %v29, label %partial.20, label %while.end.1
partial.20:
  %v46 = icmp sgt i32 %merge1, 0
  br i1 %v46, label %inline.50, label %inline.51
inline.50:
  %v58 = mul i32 %merge1, 3
  %v59 = add i32 %v58, 1
  br label %inline.52
inline.51:
  %v48 = sub i32 0, %merge1
  %v60 = mul i32 %v48, 3
  %v61 = add i32 %v60, 1
  br label %inline.52
inline.52:
  %v30 = phi i32 [ %v59, %inline.50 ], [ %v61, %inline.51 ]
  %v31 = add i32 %merge0, %v30
  br label %while.end.1

}
