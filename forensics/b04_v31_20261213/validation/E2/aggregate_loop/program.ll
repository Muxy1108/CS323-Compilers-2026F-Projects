declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

%struct.Pair = type { i32, i32 }
@spl.global.calls = global i32 zeroinitializer




define %struct.Pair @spl.fn.makePair(i32 %arg0) {
entry:
  %v1 = load i32, ptr @spl.global.calls
  %v2 = add i32 %v1, 1
  store i32 %v2, ptr @spl.global.calls
  %v6 = add i32 %arg0, 1
  %v12 = insertvalue %struct.Pair undef, i32 %v6, 0
  %v10 = mul i32 %arg0, %arg0
  %v13 = insertvalue %struct.Pair %v12, i32 %v10, 1
  ret %struct.Pair %v13

}

define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v6 = icmp slt i32 0, %v1
  br i1 %v6, label %while.body.0, label %while.end.1
while.body.0:
  %merge1 = phi i32 [ 0, %entry ], [ %v65, %partial.25 ]
  %merge0 = phi i32 [ 0, %entry ], [ %v40, %partial.25 ]
  %v42 = add i32 %merge1, 1
  %v43 = icmp slt i32 %v42, %v1
  br i1 %v43, label %partial.25, label %partial.26
while.end.1:
  %merge3 = phi i32 [ 0, %entry ], [ %merge0, %partial.26 ], [ %v50, %partial.27 ]
  %v22 = call i32 @write(i32 %merge3)
  %v23 = load i32, ptr @spl.global.calls
  %v24 = call i32 @write(i32 %v23)
  ret i32 0
partial.25:
  %v51 = load i32, ptr @spl.global.calls
  %v52 = add i32 %v51, 1
  %v54 = insertvalue %struct.Pair undef, i32 %v42, 0
  %v55 = mul i32 %merge1, %merge1
  %v56 = insertvalue %struct.Pair %v54, i32 %v55, 1
  %v29 = extractvalue %struct.Pair %v56, 0
  %v30 = add i32 %merge0, %v29
  %v58 = add i32 %v52, 1
  %v32 = extractvalue %struct.Pair %v56, 1
  %v33 = add i32 %v30, %v32
  %v64 = add i32 %v58, 1
  %v65 = add i32 %v42, 1
  %v66 = insertvalue %struct.Pair undef, i32 %v65, 0
  %v67 = mul i32 %v42, %v42
  %v68 = insertvalue %struct.Pair %v66, i32 %v67, 1
  %v36 = extractvalue %struct.Pair %v68, 0
  %v37 = add i32 %v33, %v36
  %v70 = add i32 %v64, 1
  store i32 %v70, ptr @spl.global.calls
  %v39 = extractvalue %struct.Pair %v68, 1
  %v40 = add i32 %v37, %v39
  br label %while.body.0
partial.26:
  %v44 = icmp slt i32 %merge1, %v1
  br i1 %v44, label %partial.27, label %while.end.1
partial.27:
  %v75 = load i32, ptr @spl.global.calls
  %v76 = add i32 %v75, 1
  %v78 = insertvalue %struct.Pair undef, i32 %v42, 0
  %v79 = mul i32 %merge1, %merge1
  %v80 = insertvalue %struct.Pair %v78, i32 %v79, 1
  %v46 = extractvalue %struct.Pair %v80, 0
  %v47 = add i32 %merge0, %v46
  %v82 = add i32 %v76, 1
  store i32 %v82, ptr @spl.global.calls
  %v49 = extractvalue %struct.Pair %v80, 1
  %v50 = add i32 %v47, %v49
  br label %while.end.1

}
