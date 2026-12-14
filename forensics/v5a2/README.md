从本目录执行。已保留各目录的源码、Makefile、hash 和 target。JDK 21 --release 17，ANTLR 4.13.2 放 /tmp/antlr.jar，SHA 见 environment。R 取提交 ZIP，A 应用 A.patch，B 在 A 上应用历史 B.patch。A2 的最终实现以 A2/src 为准，edit.py、outer.py、harden 为历史中间编辑记录。E 只取 E.patch 的 IRGenerator 段。S/T/IPO 为 ipo.py 从 E 创建的快照。Off 以 R 为准，只关闭 eligibleFunctions。各快照默认参数，不另外传 -D。可在隔离副本中重跑以下命令。原始计时会被同名运行覆盖，复测请更换标签。

```bash
bash build R A B A2 E S T IPO
bash public A2 E S T IPO
python3 edge.py
python3 proxy.py init
python3 proxy.py verify A A2 E S T IPO
python3 bench.py repeat R A A2 E S T IPO >repeat.txt
python3 summary.py repeat:R,A,A2,E,S,T,IPO
python3 audit.py
python3 proxy.py time repeat01 B01 E S T IPO
python3 proxy.py time repeat05 B05 A2 E IPO
bash focused E S T IPO
python3 measure.py
```

base、outer、E-gate、singles、combined 对应报告阶段，trial 是 first，final 是 inner（旧的分流位置实验）。raw 每行依次为输入名、轮次、版本、CPU 微秒，-1 为预热。audit 列依次为程序、配置、快路径和全函数指针 PHI、快路径全段 GEP、load、汇编全文件 Spill、Reload 和行数。proxy.py 依赖原 v5_experiments 目录。R/Off 的全套验证会在原始失败处汇总后报断言，原始 CSV 保留。已确认 B01 选择集全通过再运行 time orig B01 Off R。测试栈 128 MiB，B04 使用默认栈。
