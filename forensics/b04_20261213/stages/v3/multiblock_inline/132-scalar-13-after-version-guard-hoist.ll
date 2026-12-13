entry:
  load i32, ptr @spl.global.hits
  add i32 %v1, 1
  store i32 %v2, ptr @spl.global.hits
  icmp sgt i32 %arg0, 0
  br i1 %v4, label %if.then.0, label %if.end.1
if.then.0:
  add i32 %arg0, 7
  ret i32 %v6
if.end.1:
  sub i32 %arg0, 7
  ret i32 %v8
