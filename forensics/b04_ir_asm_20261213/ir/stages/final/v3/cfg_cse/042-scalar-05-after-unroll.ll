entry:
  call i32 @read()
  call i32 @spl.fn.compute(i32 %v1, i32 1)
  call i32 @write(i32 %v3)
  call i32 @spl.fn.compute(i32 %v1, i32 0)
  call i32 @write(i32 %v6)
  call i32 @spl.fn.siblings(i32 %v1, i32 1)
  call i32 @write(i32 %v9)
  call i32 @spl.fn.siblings(i32 %v1, i32 0)
  call i32 @write(i32 %v12)
  ret i32 0
