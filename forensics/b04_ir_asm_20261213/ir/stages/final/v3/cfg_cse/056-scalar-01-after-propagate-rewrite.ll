entry:
  mul i32 %arg0, %arg0
  icmp sgt i32 1, 0
  br label %if.then.0
if.then.0:
  call i32 @write(i32 1)
  br label %if.end.1
if.end.1:
  add i32 %v5, %v5
  ret i32 %v15
