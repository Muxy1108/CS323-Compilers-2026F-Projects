entry:
  getelementptr [3 x i32], ptr @spl.global.data, i32 0, i32 0
  store i32 3, ptr %v1
  icmp ne i32 0, 0
  ret i32 3
