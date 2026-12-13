declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

%struct.Pair = type { i32, i32 }
@spl.global.pair = global %struct.Pair zeroinitializer
@spl.global.data = global [4 x i32] zeroinitializer

define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v4 = getelementptr %struct.Pair, ptr @spl.global.pair, i32 0, i32 0
  store i32 3, ptr %v4
  %v5 = getelementptr [4 x i32], ptr @spl.global.data, i32 0, i32 0
  store i32 5, ptr %v5
  %v8 = icmp slt i32 0, %v1
  %v40 = getelementptr %struct.Pair, ptr @spl.global.pair, i32 0, i32 1
  %v44 = getelementptr [4 x i32], ptr @spl.global.data, i32 0, i32 1
  br i1 %v8, label %while.body.0, label %while.end.1
while.body.0:
  %merge1 = phi i32 [ 0, %entry ], [ %v81, %partial.37 ]
  %merge0 = phi i32 [ 0, %entry ], [ %v80, %partial.37 ]
  %v82 = add i32 %merge1, 1
  %v83 = icmp slt i32 %v82, %v1
  br i1 %v83, label %partial.37, label %partial.38
while.end.1:
  %merge3 = phi i32 [ 0, %entry ], [ %merge0, %partial.38 ], [ %v104, %partial.39 ]
  %v36 = call i32 @write(i32 %merge3)
  ret i32 0
partial.37:
  %v42 = load i32, ptr %v40
  %v43 = add i32 %v42, 1
  store i32 %v43, ptr %v40
  %v46 = load i32, ptr %v44
  %v47 = add i32 %v46, 1
  store i32 %v47, ptr %v44
  %v50 = add i32 %merge0, 3
  %v53 = add i32 %v50, 5
  %v56 = add i32 %v53, %v43
  %v59 = add i32 %v56, %v47
  %v64 = add i32 %v43, 1
  store i32 %v64, ptr %v40
  %v68 = add i32 %v47, 1
  store i32 %v68, ptr %v44
  %v71 = add i32 %v59, 3
  %v74 = add i32 %v71, 5
  %v77 = add i32 %v74, %v64
  %v80 = add i32 %v77, %v68
  %v81 = add i32 %v82, 1
  br label %while.body.0
partial.38:
  %v84 = icmp slt i32 %merge1, %v1
  br i1 %v84, label %partial.39, label %while.end.1
partial.39:
  %v87 = load i32, ptr %v40
  %v88 = add i32 %v87, 1
  store i32 %v88, ptr %v40
  %v91 = load i32, ptr %v44
  %v92 = add i32 %v91, 1
  store i32 %v92, ptr %v44
  %v94 = load i32, ptr %v4
  %v95 = add i32 %merge0, %v94
  %v97 = load i32, ptr %v5
  %v98 = add i32 %v95, %v97
  %v101 = add i32 %v98, %v88
  %v104 = add i32 %v101, %v92
  br label %while.end.1
}
