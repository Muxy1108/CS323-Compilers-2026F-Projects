declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

@spl.global.hits = global i32 zeroinitializer






define i32 @spl.fn.choose(i32 %arg0) {
entry:
  %v2 = lshr i32 %arg0, 31
  %v3 = add i32 %arg0, %v2
  %v4 = and i32 %v3, -2
  %v5 = sub i32 %arg0, %v4
  %v6 = icmp eq i32 %v5, 0
  br i1 %v6, label %if.then.0, label %if.end.1
if.then.0:
  %v8 = add i32 %arg0, 3
  ret i32 %v8
if.end.1:
  %v10 = sub i32 %arg0, 3
  ret i32 %v10

}

define i32 @spl.fn.observe(i32 %arg0) {
entry:
  %v1 = load i32, ptr @spl.global.hits
  %v2 = add i32 %v1, 1
  store i32 %v2, ptr @spl.global.hits
  %v4 = icmp sgt i32 %arg0, 0
  br i1 %v4, label %if.then.0, label %if.end.1
if.then.0:
  %v6 = add i32 %arg0, 7
  ret i32 %v6
if.end.1:
  %v8 = sub i32 %arg0, 7
  ret i32 %v8

}

define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v6 = icmp slt i32 0, %v1
  br i1 %v6, label %while.body.0, label %while.end.1
while.body.0:
  %merge1 = phi i32 [ 0, %entry ], [ %v34, %inline.67 ]
  %merge0 = phi i32 [ 0, %entry ], [ %v33, %inline.67 ]
  %v35 = add i32 %merge1, 1
  %v36 = icmp slt i32 %v35, %v1
  br i1 %v36, label %partial.26, label %partial.27
while.end.1:
  %merge7 = phi i32 [ 0, %entry ], [ %merge0, %partial.27 ], [ %v39, %inline.77 ]
  %v17 = icmp sgt i32 %v1, 0
  br i1 %v17, label %if.then.2, label %if.end.3
if.then.2:
  %v40 = load i32, ptr @spl.global.hits
  %v41 = add i32 %v40, 1
  store i32 %v41, ptr @spl.global.hits
  br i1 %v17, label %inline.45, label %inline.46
inline.45:
  %v43 = add i32 %v1, 7
  br label %inline.47
inline.46:
  %v44 = sub i32 %v1, 7
  br label %inline.47
inline.47:
  %v20 = phi i32 [ %v43, %inline.45 ], [ %v44, %inline.46 ]
  %v21 = add i32 %merge7, %v20
  br label %if.end.3
if.end.3:
  %merge6 = phi i32 [ %merge7, %while.end.1 ], [ %v21, %inline.47 ]
  %v23 = call i32 @write(i32 %merge6)
  %v24 = load i32, ptr @spl.global.hits
  %v25 = call i32 @write(i32 %v24)
  ret i32 0
partial.26:
  %v48 = lshr i32 %merge1, 31
  %v49 = add i32 %merge1, %v48
  %v50 = and i32 %v49, -2
  %v51 = sub i32 %merge1, %v50
  %v52 = icmp eq i32 %v51, 0
  br i1 %v52, label %inline.55, label %inline.56
inline.55:
  %v53 = add i32 %merge1, 3
  br label %inline.57
inline.56:
  %v54 = sub i32 %merge1, 3
  br label %inline.57
inline.57:
  %v29 = phi i32 [ %v53, %inline.55 ], [ %v54, %inline.56 ]
  %v30 = add i32 %merge0, %v29
  %v58 = lshr i32 %v35, 31
  %v59 = add i32 %v35, %v58
  %v60 = and i32 %v59, -2
  %v61 = sub i32 %v35, %v60
  %v62 = icmp eq i32 %v61, 0
  br i1 %v62, label %inline.65, label %inline.66
inline.65:
  %v63 = add i32 %v35, 3
  br label %inline.67
inline.66:
  %v64 = sub i32 %v35, 3
  br label %inline.67
inline.67:
  %v32 = phi i32 [ %v63, %inline.65 ], [ %v64, %inline.66 ]
  %v33 = add i32 %v30, %v32
  %v34 = add i32 %v35, 1
  br label %while.body.0
partial.27:
  %v37 = icmp slt i32 %merge1, %v1
  br i1 %v37, label %partial.28, label %while.end.1
partial.28:
  %v68 = lshr i32 %merge1, 31
  %v69 = add i32 %merge1, %v68
  %v70 = and i32 %v69, -2
  %v71 = sub i32 %merge1, %v70
  %v72 = icmp eq i32 %v71, 0
  br i1 %v72, label %inline.75, label %inline.76
inline.75:
  %v73 = add i32 %merge1, 3
  br label %inline.77
inline.76:
  %v74 = sub i32 %merge1, 3
  br label %inline.77
inline.77:
  %v38 = phi i32 [ %v73, %inline.75 ], [ %v74, %inline.76 ]
  %v39 = add i32 %merge0, %v38
  br label %while.end.1

}
