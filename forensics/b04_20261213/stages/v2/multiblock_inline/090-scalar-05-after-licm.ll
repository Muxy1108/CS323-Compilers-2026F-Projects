entry:
  lshr i32 %arg0, 31
  add i32 %arg0, %v2
  and i32 %v3, -2
  sub i32 %arg0, %v4
  icmp eq i32 %v5, 0
  br i1 %v6, label %if.then.0, label %if.end.1
if.then.0:
  add i32 %arg0, 3
  ret i32 %v8
if.end.1:
  sub i32 %arg0, 3
  ret i32 %v10
