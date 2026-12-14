declare i32 @write(i32)
declare i32 @opaque(ptr)

@spl.global.x = global [2 x i32] zeroinitializer

define i32 @spl.fn.alias(ptr %arg0, ptr %arg1) {
entry:
  store i32 11, ptr %arg0
  store i32 22, ptr %arg1
  %v0 = load i32, ptr %arg0
  ret i32 %v0
}

define i32 @spl.fn.overlap(ptr %arg0) {
entry:
  store i64 8589934593, ptr %arg0
  %v0 = getelementptr i32, ptr %arg0, i32 1
  store i32 33, ptr %v0
  %v1 = load i64, ptr %arg0
  %v2 = trunc i64 %v1 to i32
  %v3 = lshr i64 %v1, 32
  %v4 = trunc i64 %v3 to i32
  %v5 = add i32 %v2, %v4
  ret i32 %v5
}

define i32 @spl.fn.opaque(ptr %arg0) {
entry:
  store i32 9, ptr %arg0
  %v0 = call i32 @opaque(ptr %arg0)
  %v1 = load i32, ptr %arg0
  %v2 = add i32 %v0, %v1
  ret i32 %v2
}

define i32 @spl.fn.phi(ptr %arg0, ptr %arg1, i1 %arg2) {
entry:
  store i32 43, ptr %arg0
  br i1 %arg2, label %left, label %right
left:
  br label %join
right:
  br label %join
join:
  %v0 = phi ptr [ %arg0, %left ], [ %arg1, %right ]
  store i32 5, ptr %v0
  %v1 = load i32, ptr %arg0
  ret i32 %v1
}

define i32 @main0() {
entry:
  %v0 = alloca [2 x i32], align 8
  %v1 = getelementptr [2 x i32], ptr %v0, i32 0, i32 1
  %v2 = call i32 @spl.fn.alias(ptr %v0, ptr %v1)
  %v3 = call i32 @write(i32 %v2)
  %v4 = call i32 @spl.fn.alias(ptr %v0, ptr %v0)
  %v5 = call i32 @write(i32 %v4)
  %v6 = call i32 @spl.fn.overlap(ptr %v0)
  %v7 = call i32 @write(i32 %v6)
  %v8 = call i32 @spl.fn.opaque(ptr %v0)
  %v9 = call i32 @write(i32 %v8)
  %v10 = call i32 @spl.fn.phi(ptr %v0, ptr %v1, i1 true)
  %v11 = call i32 @write(i32 %v10)
  %v12 = call i32 @spl.fn.phi(ptr %v0, ptr %v1, i1 false)
  %v13 = call i32 @write(i32 %v12)
  ret i32 0
}
