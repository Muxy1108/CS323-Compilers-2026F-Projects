declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

@spl.global.data = global [64 x i32] zeroinitializer
@spl.global.result = global [64 x i32] zeroinitializer


define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v3 = call i32 @read()
  %v8 = icmp slt i32 %v1, %v3
  br i1 %v8, label %while.body.0, label %while.end.1
while.body.0:
  %merge0 = phi i32 [ %v1, %entry ], [ %v13, %while.body.0 ]
  %v10 = getelementptr [64 x i32], ptr @spl.global.data, i32 0, i32 %merge0
  store i32 %merge0, ptr %v10
  %v13 = add i32 %merge0, 1
  %v16 = icmp slt i32 %v13, %v3
  br i1 %v16, label %while.body.0, label %while.end.1
while.end.1:
  br i1 %v8, label %while.body.2, label %while.end.3
while.body.2:
  %v65 = sub i32 %v3, %v1
  %v66 = icmp sge i32 %v65, 8
  br i1 %v66, label %simd.init.58, label %partial.60
while.end.3:
  %merge14 = phi i32 [ 0, %while.end.1 ], [ %v89, %partial.59 ], [ %v94, %partial.60 ]
  br i1 %v8, label %while.body.4, label %while.end.5
while.body.4:
  %v102 = sub i32 %v3, %v1
  %v103 = icmp sge i32 %v102, 16
  br i1 %v103, label %partial.97, label %simd.tail.99
while.end.5:
  %v50 = call i32 @write(i32 %merge14)
  %v51 = getelementptr [64 x i32], ptr @spl.global.result, i32 0, i32 1
  %v52 = load i32, ptr %v51
  %v53 = call i32 @write(i32 %v52)
  %v54 = getelementptr [64 x i32], ptr @spl.global.result, i32 0, i32 16
  %v55 = load i32, ptr %v54
  %v56 = call i32 @write(i32 %v55)
  ret i32 0
simd.init.58:
  br label %partial.57
partial.57:
  %v62 = phi i32 [ %v1, %simd.init.58 ], [ %v64, %partial.57 ]
  %v61 = phi <8 x i32> [ <i32 0, i32 0, i32 0, i32 0, i32 0, i32 0, i32 0, i32 0>, %simd.init.58 ], [ %v63, %partial.57 ]
  %v67 = getelementptr [64 x i32], ptr @spl.global.data, i32 0, i32 %v62
  %v68 = load <8 x i32>, ptr %v67, align 4
  %v69 = mul <8 x i32> %v68, <i32 3, i32 3, i32 3, i32 3, i32 3, i32 3, i32 3, i32 3>
  %v63 = add <8 x i32> %v61, %v69
  %v64 = add i32 %v62, 8
  %v70 = sub i32 %v3, %v64
  %v71 = icmp sge i32 %v70, 8
  br i1 %v71, label %partial.57, label %partial.59
partial.59:
  %v74 = extractelement <8 x i32> %v63, i32 0
  %v75 = add i32 0, %v74
  %v76 = extractelement <8 x i32> %v63, i32 1
  %v77 = add i32 %v75, %v76
  %v78 = extractelement <8 x i32> %v63, i32 2
  %v79 = add i32 %v77, %v78
  %v80 = extractelement <8 x i32> %v63, i32 3
  %v81 = add i32 %v79, %v80
  %v82 = extractelement <8 x i32> %v63, i32 4
  %v83 = add i32 %v81, %v82
  %v84 = extractelement <8 x i32> %v63, i32 5
  %v85 = add i32 %v83, %v84
  %v86 = extractelement <8 x i32> %v63, i32 6
  %v87 = add i32 %v85, %v86
  %v88 = extractelement <8 x i32> %v63, i32 7
  %v89 = add i32 %v87, %v88
  %v90 = icmp slt i32 %v64, %v3
  br i1 %v90, label %partial.60, label %while.end.3
partial.60:
  %v72 = phi i32 [ 0, %while.body.2 ], [ %v89, %partial.59 ], [ %v94, %partial.60 ]
  %v73 = phi i32 [ %v1, %while.body.2 ], [ %v64, %partial.59 ], [ %v95, %partial.60 ]
  %v91 = getelementptr [64 x i32], ptr @spl.global.data, i32 0, i32 %v73
  %v92 = load i32, ptr %v91
  %v93 = mul i32 %v92, 3
  %v94 = add i32 %v72, %v93
  %v95 = add i32 %v73, 1
  %v96 = icmp slt i32 %v95, %v3
  br i1 %v96, label %partial.60, label %while.end.3
partial.97:
  %v100 = phi i32 [ %v1, %while.body.4 ], [ %v101, %partial.97 ]
  %v104 = getelementptr [64 x i32], ptr @spl.global.result, i32 0, i32 %v100
  %v105 = getelementptr [64 x i32], ptr @spl.global.data, i32 0, i32 %v100
  %v106 = load <8 x i32>, ptr %v105, align 4
  %v107 = mul <8 x i32> %v106, <i32 2, i32 2, i32 2, i32 2, i32 2, i32 2, i32 2, i32 2>
  %v108 = add <8 x i32> %v107, <i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1>
  store <8 x i32> %v108, ptr %v104, align 4
  %v101 = add i32 %v100, 8
  %v109 = sub i32 %v3, %v101
  %v110 = icmp sge i32 %v109, 8
  br i1 %v110, label %partial.97, label %simd.tail.98
simd.tail.98:
  %v111 = icmp slt i32 %v101, %v3
  br i1 %v111, label %simd.tail.99, label %while.end.5
simd.tail.99:
  %v112 = phi i32 [ %v1, %while.body.4 ], [ %v101, %simd.tail.98 ], [ %v118, %simd.tail.99 ]
  %v113 = getelementptr [64 x i32], ptr @spl.global.result, i32 0, i32 %v112
  %v114 = getelementptr [64 x i32], ptr @spl.global.data, i32 0, i32 %v112
  %v115 = load i32, ptr %v114
  %v116 = mul i32 %v115, 2
  %v117 = add i32 %v116, 1
  store i32 %v117, ptr %v113
  %v118 = add i32 %v112, 1
  %v119 = icmp slt i32 %v118, %v3
  br i1 %v119, label %simd.tail.99, label %while.end.5

}
