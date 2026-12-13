entry:
  %v5 = mul i32 %arg0, %arg0
  %v10 = call i32 @write(i32 0)
  %v15 = add i32 %v5, %v5
  ret i32 %v15
