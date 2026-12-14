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
  %v3 = call %struct.Pair @spl.fn.makePair(i32 %v1)
  %v4 = extractvalue %struct.Pair %v3, 0
  %v5 = call i32 @write(i32 %v4)
  %v7 = call %struct.Pair @spl.fn.makePair(i32 %v1)
  %v8 = extractvalue %struct.Pair %v7, 1
  %v9 = call i32 @write(i32 %v8)
  %v11 = call %struct.Outer @spl.fn.makeOuter(i32 %v1)
  %v12 = extractvalue %struct.Outer %v11, 0
  %v13 = extractvalue %struct.Inner %v12, 0
  %v15 = call %struct.Outer @spl.fn.makeOuter(i32 %v1)
  %v16 = extractvalue %struct.Outer %v15, 1
  %v17 = add i32 %v13, %v16
  %v18 = call i32 @write(i32 %v17)
  %v19 = load i32, ptr @spl.global.calls
  %v20 = call i32 @write(i32 %v19)
  ret i32 0

}
