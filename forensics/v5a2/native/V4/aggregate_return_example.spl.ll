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
  %v23 = add i32 %v1, 1
  %v24 = insertvalue %struct.Pair undef, i32 %v23, 0
  %v25 = mul i32 %v1, %v1
  %v26 = insertvalue %struct.Pair %v24, i32 %v25, 1
  %v4 = extractvalue %struct.Pair %v26, 0
  %v5 = call i32 @write(i32 %v4)
  %v27 = load i32, ptr @spl.global.calls
  %v28 = add i32 %v27, 1
  store i32 %v28, ptr @spl.global.calls
  %v8 = extractvalue %struct.Pair %v26, 1
  %v9 = call i32 @write(i32 %v8)
  %v33 = load i32, ptr @spl.global.calls
  %v34 = add i32 %v33, 1
  %v35 = sub i32 %v1, 1
  %v36 = insertvalue %struct.Outer undef, i32 %v35, 0, 0
  %v37 = add i32 %v1, 2
  %v38 = insertvalue %struct.Outer %v36, i32 %v37, 1
  %v12 = extractvalue %struct.Outer %v38, 0
  %v13 = extractvalue %struct.Inner %v12, 0
  %v40 = add i32 %v34, 1
  store i32 %v40, ptr @spl.global.calls
  %v16 = extractvalue %struct.Outer %v38, 1
  %v17 = add i32 %v13, %v16
  %v18 = call i32 @write(i32 %v17)
  %v19 = load i32, ptr @spl.global.calls
  %v20 = call i32 @write(i32 %v19)
  ret i32 0

}
