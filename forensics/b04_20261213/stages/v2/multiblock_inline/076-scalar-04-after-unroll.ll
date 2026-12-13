entry:
  call i32 @read()
  icmp slt i32 0, %v1
  br i1 %v6, label %while.body.0, label %while.end.1
while.body.0:
  phi i32 [ 0, %entry ], [ %v34, %inline.67 ]
  phi i32 [ 0, %entry ], [ %v33, %inline.67 ]
  add i32 %merge1, 1
  icmp slt i32 %v35, %v1
  br i1 %v36, label %partial.26, label %partial.27
while.end.1:
  phi i32 [ 0, %entry ], [ %merge0, %partial.27 ], [ %v39, %inline.77 ]
  icmp sgt i32 %v1, 0
  br i1 %v17, label %if.then.2, label %if.end.3
if.then.2:
  load i32, ptr @spl.global.hits
  add i32 %v40, 1
  store i32 %v41, ptr @spl.global.hits
  icmp sgt i32 %v1, 0
  br i1 %v42, label %inline.45, label %inline.46
inline.45:
  add i32 %v1, 7
  br label %inline.47
inline.46:
  sub i32 %v1, 7
  br label %inline.47
inline.47:
  phi i32 [ %v43, %inline.45 ], [ %v44, %inline.46 ]
  add i32 %merge7, %v20
  br label %if.end.3
if.end.3:
  phi i32 [ %merge7, %while.end.1 ], [ %v21, %inline.47 ]
  call i32 @write(i32 %merge6)
  load i32, ptr @spl.global.hits
  call i32 @write(i32 %v24)
  ret i32 0
partial.26:
  lshr i32 %merge1, 31
  add i32 %merge1, %v48
  and i32 %v49, -2
  sub i32 %merge1, %v50
  icmp eq i32 %v51, 0
  br i1 %v52, label %inline.55, label %inline.56
inline.55:
  add i32 %merge1, 3
  br label %inline.57
inline.56:
  sub i32 %merge1, 3
  br label %inline.57
inline.57:
  phi i32 [ %v53, %inline.55 ], [ %v54, %inline.56 ]
  add i32 %merge0, %v29
  lshr i32 %v35, 31
  add i32 %v35, %v58
  and i32 %v59, -2
  sub i32 %v35, %v60
  icmp eq i32 %v61, 0
  br i1 %v62, label %inline.65, label %inline.66
inline.65:
  add i32 %v35, 3
  br label %inline.67
inline.66:
  sub i32 %v35, 3
  br label %inline.67
inline.67:
  phi i32 [ %v63, %inline.65 ], [ %v64, %inline.66 ]
  add i32 %v30, %v32
  add i32 %v35, 1
  br label %while.body.0
partial.27:
  icmp slt i32 %merge1, %v1
  br i1 %v37, label %partial.28, label %while.end.1
partial.28:
  lshr i32 %merge1, 31
  add i32 %merge1, %v68
  and i32 %v69, -2
  sub i32 %merge1, %v70
  icmp eq i32 %v71, 0
  br i1 %v72, label %inline.75, label %inline.76
inline.75:
  add i32 %merge1, 3
  br label %inline.77
inline.76:
  sub i32 %merge1, 3
  br label %inline.77
inline.77:
  phi i32 [ %v73, %inline.75 ], [ %v74, %inline.76 ]
  add i32 %merge0, %v38
  br label %while.end.1
