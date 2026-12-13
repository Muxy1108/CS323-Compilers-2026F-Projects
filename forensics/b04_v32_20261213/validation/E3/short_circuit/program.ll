declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)







define i32 @spl.fn.trace(i32 %arg0) {
entry:
  %v2 = call i32 @write(i32 %arg0)
  ret i32 %arg0

}

define i32 @spl.fn.choose(i32 %arg0) {
entry:
  %v2 = icmp slt i32 %arg0, 0
  br i1 %v2, label %if.else.2, label %logic.rhs.3
logic.rhs.3:
  %v4 = icmp eq i32 %arg0, 0
  br i1 %v4, label %logic.rhs.4, label %if.then.0
logic.rhs.4:
  %v7 = call i32 @write(i32 7)
  br label %if.else.2
if.then.0:
  ret i32 30
if.else.2:
  ret i32 40

}

define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v5 = icmp sgt i32 %v1, 0
  br i1 %v5, label %logic.rhs.4, label %logic.rhs.3
logic.rhs.4:
  %v47 = call i32 @write(i32 11)
  br label %if.then.0
logic.rhs.3:
  %v9 = icmp slt i32 %v1, 0
  br i1 %v9, label %if.else.2, label %logic.rhs.5
logic.rhs.5:
  %v48 = call i32 @write(i32 22)
  br label %if.then.0
if.then.0:
  %v12 = call i32 @write(i32 33)
  br label %while.cond.8
if.else.2:
  %v13 = call i32 @write(i32 44)
  br label %while.cond.8
while.cond.8:
  %merge1 = phi i32 [ 0, %if.then.0 ], [ 0, %if.else.2 ], [ %v26, %while.body.6 ]
  %merge29 = phi i32 [ 0, %if.then.0 ], [ 0, %if.else.2 ], [ %v24, %while.body.6 ]
  %v15 = icmp slt i32 %merge1, 3
  br i1 %v15, label %logic.rhs.9, label %while.end.7
logic.rhs.9:
  %v17 = icmp ne i32 %merge1, 1
  br i1 %v17, label %while.body.6, label %logic.rhs.10
logic.rhs.10:
  %v49 = call i32 @write(i32 55)
  br label %while.body.6
while.body.6:
  %v22 = icmp slt i32 %merge1, 2
  %v23 = zext i1 %v22 to i32
  %v24 = add i32 %merge29, %v23
  %v26 = add i32 %merge1, 1
  br label %while.cond.8
while.end.7:
  %v28 = call i32 @write(i32 %merge29)
  %v50 = icmp slt i32 %v1, 0
  br i1 %v50, label %inline.58, label %inline.54
inline.54:
  %v51 = icmp eq i32 %v1, 0
  br i1 %v51, label %inline.55, label %inline.58
inline.55:
  %v60 = call i32 @write(i32 7)
  br label %inline.58
inline.58:
  %v30 = phi i32 [ 30, %inline.54 ], [ 40, %inline.55 ], [ 40, %while.end.7 ]
  %v31 = call i32 @write(i32 %v30)
  br i1 %v50, label %logic.end.12, label %logic.rhs.11
logic.rhs.11:
  br i1 %v5, label %logic.rhs.13, label %logic.end.14
logic.rhs.13:
  %v59 = call i32 @write(i32 66)
  br label %logic.end.14
logic.end.14:
  %v38 = phi i1 [ false, %logic.rhs.11 ], [ 1, %logic.rhs.13 ]
  br label %logic.end.12
logic.end.12:
  %v39 = phi i1 [ true, %inline.58 ], [ %v38, %logic.end.14 ]
  %v40 = zext i1 %v39 to i32
  %v41 = call i32 @write(i32 %v40)
  %v43 = icmp ne i32 %v1, 0
  %v44 = icmp eq i1 %v43, 0
  %v45 = zext i1 %v44 to i32
  %v46 = call i32 @write(i32 %v45)
  ret i32 0

}

define i32 @spl.fn.trace.const.0(i32 %arg0) {
entry:
  %v2 = call i32 @write(i32 7)
  ret i32 7

}

define i32 @spl.fn.trace.const.1(i32 %arg0) {
entry:
  %v2 = call i32 @write(i32 11)
  ret i32 11

}

define i32 @spl.fn.trace.const.2(i32 %arg0) {
entry:
  %v2 = call i32 @write(i32 22)
  ret i32 22

}

define i32 @spl.fn.trace.const.3(i32 %arg0) {
entry:
  %v2 = call i32 @write(i32 55)
  ret i32 55

}

define i32 @spl.fn.trace.const.4(i32 %arg0) {
entry:
  %v2 = call i32 @write(i32 66)
  ret i32 66

}
