entry:
  %v1 = call i32 @read()
  %v3 = call i32 @spl.fn.compute(i32 %v1, i32 1)
  %v4 = call i32 @write(i32 %v3)
  %v6 = call i32 @spl.fn.compute(i32 %v1, i32 0)
  %v7 = call i32 @write(i32 %v6)
  %v9 = call i32 @spl.fn.siblings(i32 %v1, i32 1)
  %v10 = call i32 @write(i32 %v9)
  %v12 = call i32 @spl.fn.siblings(i32 %v1, i32 0)
  %v13 = call i32 @write(i32 %v12)
  ret i32 0
