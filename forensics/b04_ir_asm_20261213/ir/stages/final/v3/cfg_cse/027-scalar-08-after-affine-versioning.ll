entry:
  icmp sgt i32 %arg1, 0
  br i1 %v3, label %if.then.0, label %if.end.1
if.then.0:
  mul i32 %arg0, %arg0
  add i32 %v6, 1
  ret i32 %v7
if.end.1:
  mul i32 %arg0, %arg0
  add i32 %v10, 2
  ret i32 %v11
