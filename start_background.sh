#!/bin/bash
# ----------------------------------------------------
# 后台常驻启动 潘翼芃 潘一柠任务小分队系统 (Port: 5088)
# ----------------------------------------------------
DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
cd "$DIR"

PORT=5088
LOG_FILE="$DIR/app.log"

echo "=================================================="
echo "🚀 正在为 潘翼芃 潘一柠系统 启动后台常驻进程..."
echo "📂 项目目录: $DIR"
echo "=================================================="

# 1. 检查并清理旧的 5088 端口占用
OLD_PID=$(lsof -ti:$PORT 2>/dev/null)
if [ -n "$OLD_PID" ]; then
    echo "⚠️ 发现端口 $PORT 已被进程 $OLD_PID 占用，正在停止旧进程..."
    kill -9 $OLD_PID 2>/dev/null
    sleep 1
fi

# 2. 选择可用的 Python 命令
PYTHON_CMD="python3"
if command -v python3 &>/dev/null; then
    PYTHON_CMD="python3"
elif command -v py3 &>/dev/null; then
    PYTHON_CMD="py3"
elif command -v python &>/dev/null; then
    PYTHON_CMD="python"
fi

# 3. 使用 nohup 在后台常驻运行
nohup $PYTHON_CMD -u app.py > "$LOG_FILE" 2>&1 &
NEW_PID=$!

sleep 2

# 4. 验证是否启动成功
if ps -p $NEW_PID > /dev/null; then
    echo "✅ 服务已成功在后台常驻运行！"
    echo "🆔 进程 PID: $NEW_PID"
    echo "📄 实时日志文件: $LOG_FILE"
    echo "📍 本机访问入口: http://localhost:$PORT"
    echo "📍 局域网访问入口: http://192.168.31.13:$PORT"
    echo "=================================================="
    echo "💡 提示: 查看实时日志可运行: tail -f app.log"
    echo "💡 停止后台服务可运行: ./stop_background.sh"
else
    echo "❌ 启动失败，请检查日志: cat $LOG_FILE"
    exit 1
fi
