declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)



define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v3 = call i32 @read()
  %v8 = icmp slt i32 0, %v1
  br i1 %v8, label %while.body.0, label %while.end.1
while.body.0:
  %merge0 = phi i32 [ %v3, %entry ], [ %v50, %partial.33 ]
  %merge1 = phi i32 [ 0, %entry ], [ %v62, %partial.33 ]
  %merge2 = phi i32 [ 0, %entry ], [ %v63, %partial.33 ]
  %v64 = add i32 %merge2, 1
  %v65 = icmp slt i32 %v64, %v1
  br i1 %v65, label %partial.33, label %partial.34
while.end.1:
  %merge4 = phi i32 [ 0, %entry ], [ %merge1, %partial.34 ], [ %v79, %partial.35 ]
  %v32 = call i32 @write(i32 %merge4)
  ret i32 0
partial.33:
  %v36 = add i32 %merge0, 1
  %v37 = mul i32 %v36, %v36
  %v38 = mul i32 %v37, %v37
  %v39 = mul i32 %v38, %v38
  %v40 = mul i32 %v39, %v39
  %v41 = mul i32 %v40, %v40
  %v42 = add i32 %merge1, %v41
  %v47 = mul i32 %v40, %v36
  %v48 = add i32 %v42, %v47
  %v50 = add i32 %v36, 1
  %v51 = mul i32 %v50, %v50
  %v52 = mul i32 %v51, %v51
  %v53 = mul i32 %v52, %v52
  %v54 = mul i32 %v53, %v53
  %v55 = mul i32 %v54, %v54
  %v56 = add i32 %v48, %v55
  %v61 = mul i32 %v54, %v50
  %v62 = add i32 %v56, %v61
  %v63 = add i32 %v64, 1
  br label %while.body.0
partial.34:
  %v66 = icmp slt i32 %merge2, %v1
  br i1 %v66, label %partial.35, label %while.end.1
partial.35:
  %v67 = add i32 %merge0, 1
  %v68 = mul i32 %v67, %v67
  %v69 = mul i32 %v68, %v68
  %v70 = mul i32 %v69, %v69
  %v71 = mul i32 %v70, %v70
  %v72 = mul i32 %v71, %v71
  %v73 = add i32 %merge1, %v72
  %v78 = mul i32 %v71, %v67
  %v79 = add i32 %v73, %v78
  br label %while.end.1

}
