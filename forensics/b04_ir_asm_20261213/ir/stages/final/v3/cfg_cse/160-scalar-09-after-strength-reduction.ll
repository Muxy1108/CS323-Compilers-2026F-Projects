entry:
  call i32 @read()
  mul i32 %v1, %v1
  call i32 @write(i32 1)
  add i32 %v14, %v14
  call i32 @write(i32 %v16)
  mul i32 %v1, %v1
  call i32 @write(i32 0)
  add i32 %v17, %v17
  call i32 @write(i32 %v19)
  mul i32 %v1, %v1
  add i32 %v20, 1
  call i32 @write(i32 %v21)
  mul i32 %v1, %v1
  add i32 %v22, 2
  call i32 @write(i32 %v23)
  ret i32 0
