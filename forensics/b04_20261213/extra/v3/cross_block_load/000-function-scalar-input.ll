entry:
  %v1 = getelementptr [3 x i32], ptr @spl.global.data, i32 0, i32 0
  store i32 3, ptr %v1
  %v3 = icmp ne i32 %arg0, 0
  br i1 %v3, label %if.then.0, label %if.end.1
if.then.0:
  %v4 = getelementptr [3 x i32], ptr @spl.global.data, i32 0, i32 0
  store i32 9, ptr %v4
  br label %if.end.1
if.end.1:
  %v5 = getelementptr [3 x i32], ptr @spl.global.data, i32 0, i32 0
  %v6 = load i32, ptr %v5
  ret i32 %v6
