#!/bin/bash

# 先杀掉之前的python3 main.py进程
ps -ef | grep 'python main' | awk '{print $2}' | xargs kill -s 9

# 等待进程完全结束
sleep 2

source ./myenv/bin/activate

# 启动新的进程
nohup python main.py > custom.log 2>&1 &

echo "已重启 main.py 进程"
echo "进程PID: $!"
echo "日志文件: log.txt"