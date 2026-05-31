#!/bin/bash

# 启动 Xinference（后台）
xinference-local --host 0.0.0.0 --port 9997 &

# 等待服务就绪
echo "Waiting for Xinference to start..."
until curl -s http://localhost:9997/v1/models > /dev/null 2>&1; do
    sleep 2
done
echo "Xinference is ready."

# 启动 embedding 模型
echo "Launching embedding model..."
curl -s -X POST http://localhost:9997/v1/models \
  -H "Content-Type: application/json" \
  -d '{
    "model_name": "bge-large-zh-v1.5",
    "model_type": "embedding",
    "model_path": "/models/bge-large-zh-v1.5"
  }'
echo ""
echo "Embedding model launched."

# 保持前台运行
wait
