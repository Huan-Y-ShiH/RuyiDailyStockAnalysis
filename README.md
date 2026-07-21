# 如意金股 RuyiDailyStockAnalysis

> 基于 AI 大模型的 A股/港股/美股智能分析系统，每日自动生成决策报告

![如意金股暗色主题预览](docs/assets/暗色主题.png)

## 功能特性

| 能力 | 说明 |
|------|------|
| AI 决策报告 | 核心结论、评分、趋势、买卖点位、风险警报、催化因素 |
| 多市场覆盖 | A股、港股、美股，支持行情/K线/技术指标/新闻/基本面 |
| Web 工作台 | 手动分析、任务进度、历史报告、回测、持仓、配置管理 |
| Agent 策略问股 | 15 种内置策略，多轮追问 |
| 宽屏自适应 | 全视口布局，报告区 `minmax(0,1fr) + 18rem` |
| 黑白水墨主题 | 浅色/深色双模式，中国龙背景 |

## 技术栈

| 层级 | 技术 |
|------|------|
| 后端 | Python 3.11 + FastAPI + LiteLLM Router |
| 前端 | React + TypeScript + Vite |
| 桌面端 | Electron |
| 大模型 | SiliconFlow / DeepSeek-V3.2 |
| 数据源 | efinance > akshare > tushare > yfinance（多级 fallback） |

## 快速开始

```bash
# 安装依赖
python -m venv .venv
.venv\Scripts\pip install -r requirements.txt
cd apps/dsa-web && npm install && npm run build && cd ../..

# 配置 .env（复制 .env.example 并填入 API Key）
# LLM_CHANNELS=siliconflow
# LLM_SILICONFLOW_API_KEY=sk-xxx
# LITELLM_MODEL=openai/deepseek-ai/DeepSeek-V3.2

# 启动服务
python main.py --serve-only --host 127.0.0.1 --port 8000
```

## 项目结构

```
├── main.py              # 分析任务主入口
├── server.py            # FastAPI 服务入口
├── src/                 # 后端核心（分析/配置/通知/服务）
├── data_provider/       # 多数据源适配与 fallback
├── api/                 # RESTful API
├── apps/dsa-web/        # React 前端
├── apps/dsa-desktop/    # Electron 桌面端
├── docs/                # 文档
└── scripts/             # 工具脚本
```

## 作者

陈翔宇 · [GitHub](https://github.com/Huan-Y-ShiH/RuyiDailyStockAnalysis)

## License

MIT
