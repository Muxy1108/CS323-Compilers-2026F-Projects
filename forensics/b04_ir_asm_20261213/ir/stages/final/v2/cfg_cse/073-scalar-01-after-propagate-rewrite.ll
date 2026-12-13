entry:
  icmp sgt i32 1, 0
  br label %if.then.0
if.then.0:
  mul i32 %arg0, %arg0
  add i32 %v6, 1
  ret i32 %v7
