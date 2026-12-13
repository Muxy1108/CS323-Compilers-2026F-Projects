entry:
  %v5 = mul i32 %arg0, %arg0
  %v9 = call i32 @write(i32 1)
  %v15 = add i32 %v5, %v5
  ret i32 %v15
