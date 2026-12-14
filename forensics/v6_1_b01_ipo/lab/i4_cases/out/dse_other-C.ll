declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

@spl.global.g = global i32 zeroinitializer
@spl.global.h = global i32 zeroinitializer




define i32 @spl.fn.read_h(i32 %arg0) {
entry:
  %v5 = icmp slt i32 0, %arg0
  %v7 = load i32, ptr @spl.global.h
  br i1 %v5, label %while.body.0, label %while.end.1
while.body.0:
  %merge1 = phi i32 [ 0, %entry ], [ %v10, %while.body.0 ]
  %merge0 = phi i32 [ 0, %entry ], [ %v8, %while.body.0 ]
  %v8 = add i32 %merge0, %v7
  %v10 = add i32 %merge1, 1
  %v13 = icmp slt i32 %v10, %arg0
  br i1 %v13, label %while.body.0, label %while.end.1
while.end.1:
  %merge3 = phi i32 [ 0, %entry ], [ %v8, %while.body.0 ]
  ret i32 %merge3

}

define i32 @main0() {
entry:
  %v1 = call i32 @read()
  store i32 4, ptr @spl.global.h
  store i32 1, ptr @spl.global.g
  %v4 = call i32 @spl.fn.read_h(i32 %v1)
  store i32 2, ptr @spl.global.g
  %v8 = call i32 @write(i32 %v4)
  %v10 = call i32 @write(i32 2)
  ret i32 0
}
