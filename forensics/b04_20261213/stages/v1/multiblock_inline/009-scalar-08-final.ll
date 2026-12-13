entry:
  %v2 = lshr i32 %arg0, 31
  %v3 = add i32 %arg0, %v2
  %v4 = and i32 %v3, -2
  %v5 = sub i32 %arg0, %v4
  %v6 = icmp eq i32 %v5, 0
  br i1 %v6, label %if.then.0, label %if.end.1
if.then.0:
  %v8 = add i32 %arg0, 3
  ret i32 %v8
if.end.1:
  %v10 = sub i32 %arg0, 3
  ret i32 %v10
