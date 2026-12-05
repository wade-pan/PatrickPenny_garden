#!/bin/bash
# ----------------------------------------------------
# 停止 潘翼芃 潘一柠任务小分队系统后台进程 (Port: 5088)
# ----------------------------------------------------
PORT=5088
PID=$(lsof -ti:$PORT 2>/dev/null)

if [ -n "$PID" ]; then
    echo "🛑 正在停止占用端口 $PORT 的后台服务 (PID: $PID)..."
    kill -9 $PID 2>/dev/null
    sleep 1
    echo "✅ 服务已成功停止。"
else
    echo "ℹ️ 端口 $PORT 当前没有运行中的服务。"
fi
