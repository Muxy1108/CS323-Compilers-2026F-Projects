entry:
  icmp sgt i32 0, 0
  br label %if.end.1
if.end.1:
  mul i32 %arg0, %arg0
  add i32 %v10, 2
  ret i32 %v11
