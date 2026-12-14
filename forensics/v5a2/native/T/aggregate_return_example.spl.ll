declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

%struct.Pair = type { i32, i32 }
%struct.Inner = type { i32 }
%struct.Outer = type { %struct.Inner, i32 }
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

define %struct.Outer @spl.fn.makeOuter(i32 %arg0) {
entry:
  %v1 = load i32, ptr @spl.global.calls
  %v2 = add i32 %v1, 1
  store i32 %v2, ptr @spl.global.calls
  %v7 = sub i32 %arg0, 1
  %v12 = insertvalue %struct.Outer undef, i32 %v7, 0, 0
  %v10 = add i32 %arg0, 2
  %v13 = insertvalue %struct.Outer %v12, i32 %v10, 1
  ret %struct.Outer %v13

}

define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v21 = load i32, ptr @spl.global.calls
  %v22 = add i32 %v21, 1
  store i32 %v22, ptr @spl.global.calls
  %v25 = add i32 %v1, 1
  %v26 = insertvalue %struct.Pair undef, i32 %v25, 0
  %v28 = mul i32 %v1, %v1
  %v29 = insertvalue %struct.Pair %v26, i32 %v28, 1
  %v4 = extractvalue %struct.Pair %v29, 0
  %v5 = call i32 @write(i32 %v4)
  %v32 = load i32, ptr @spl.global.calls
  %v33 = add i32 %v32, 1
  store i32 %v33, ptr @spl.global.calls
  %v8 = extractvalue %struct.Pair %v29, 1
  %v9 = call i32 @write(i32 %v8)
  %v43 = load i32, ptr @spl.global.calls
  %v44 = add i32 %v43, 1
  store i32 %v44, ptr @spl.global.calls
  %v47 = sub i32 %v1, 1
  %v48 = insertvalue %struct.Outer undef, i32 %v47, 0, 0
  %v50 = add i32 %v1, 2
  %v51 = insertvalue %struct.Outer %v48, i32 %v50, 1
  %v12 = extractvalue %struct.Outer %v51, 0
  %v13 = extractvalue %struct.Inner %v12, 0
  %v54 = load i32, ptr @spl.global.calls
  %v55 = add i32 %v54, 1
  store i32 %v55, ptr @spl.global.calls
  %v16 = extractvalue %struct.Outer %v51, 1
  %v17 = add i32 %v13, %v16
  %v18 = call i32 @write(i32 %v17)
  %v19 = load i32, ptr @spl.global.calls
  %v20 = call i32 @write(i32 %v19)
  ret i32 0

}
