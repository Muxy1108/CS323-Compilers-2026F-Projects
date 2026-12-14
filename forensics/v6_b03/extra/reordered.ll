declare i32 @write(i32)
@spl.global.x = global i32 0
@spl.global.y = global i32 0
define i32 @main0() {
entry:
  br label %first
second:
  store i32 %v1, ptr @spl.global.y
  %v2 = load i32, ptr @spl.global.y
  %v3 = call i32 @write(i32 %v2)
  ret i32 0
first:
  store i32 7, ptr @spl.global.x
  %v1 = load i32, ptr @spl.global.x
  br label %second
}
