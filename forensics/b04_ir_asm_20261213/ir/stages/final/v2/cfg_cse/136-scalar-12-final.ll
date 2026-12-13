entry:
  %v1 = call i32 @read()
  %v14 = mul i32 %v1, %v1
  %v15 = call i32 @write(i32 1)
  %v16 = add i32 %v14, %v14
  %v4 = call i32 @write(i32 %v16)
  %v18 = call i32 @write(i32 0)
  %v7 = call i32 @write(i32 %v16)
  %v21 = add i32 %v14, 1
  %v10 = call i32 @write(i32 %v21)
  %v23 = add i32 %v14, 2
  %v13 = call i32 @write(i32 %v23)
  ret i32 0
