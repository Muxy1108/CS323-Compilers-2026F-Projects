entry:
  mul i32 %arg0, %arg0
  icmp sgt i32 0, 0
  br label %if.else.2
if.else.2:
  call i32 @write(i32 0)
  br label %if.end.1
if.end.1:
  add i32 %v5, %v5
  ret i32 %v15
