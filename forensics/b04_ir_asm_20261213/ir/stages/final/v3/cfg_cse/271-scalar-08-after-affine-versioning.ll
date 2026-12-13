entry:
  call i32 @read()
  mul i32 %v1, %v1
  call i32 @write(i32 1)
  add i32 %v14, %v14
  call i32 @write(i32 %v16)
  call i32 @write(i32 0)
  call i32 @write(i32 %v16)
  add i32 %v14, 1
  call i32 @write(i32 %v21)
  add i32 %v14, 2
  call i32 @write(i32 %v23)
  ret i32 0
