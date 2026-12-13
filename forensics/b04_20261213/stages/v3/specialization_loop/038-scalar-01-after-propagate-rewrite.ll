entry:
  icmp eq i32 1, 0
  br label %if.end.1
if.end.1:
  icmp eq i32 1, 1
  br label %if.then.2
if.then.2:
  add i32 %arg0, 1
  ret i32 %v9
