# 如意金股 RuyiDailyStockAnalysis

> 基于 AI 大模型的 A 股/港股/美股智能分析系统

![预览](docs/assets/preview.png)

![如意金股暗色主题预览](docs/assets/暗色主题.png)

## 快速开始

```bash
# 安装依赖
python -m venv .venv
.venv\Scripts\python.exe -m pip install -r requirements.txt

# 构建前端
cd apps/dsa-web
npm install && npm run build
cd ../..

# 配置 .env（复制 .env.example 并填入 API Key）
copy .env.example .env

# 启动服务
.venv\Scripts\python.exe main.py --serve-only --host 127.0.0.1 --port 8000
```

## 技术栈

| 层级 | 技术 |
|------|------|
| 后端 | Python 3.11 + FastAPI + LiteLLM |
| 前端 | React + TypeScript + Vite |
| 桌面端 | Electron |
| LLM | SiliconFlow / DeepSeek / OpenAI 兼容 |
| 数据源 | efinance > akshare > tushare > yfinance |

## 品牌

- 英文名：**RuyiDailyStockAnalysis**
- 中文名：**如意金股**
- 作者：**陈翔宇**
