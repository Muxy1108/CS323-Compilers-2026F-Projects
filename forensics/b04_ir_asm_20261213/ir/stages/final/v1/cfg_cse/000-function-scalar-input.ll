entry:
  %v5 = mul i32 %arg0, %arg0
  %v7 = icmp sgt i32 %arg1, 0
  br i1 %v7, label %if.then.0, label %if.else.2
if.then.0:
  %v9 = call i32 @write(i32 %arg1)
  br label %if.end.1
if.else.2:
  %v10 = call i32 @write(i32 0)
  br label %if.end.1
if.end.1:
  %v14 = mul i32 %arg0, %arg0
  %v15 = add i32 %v5, %v14
  ret i32 %v15
