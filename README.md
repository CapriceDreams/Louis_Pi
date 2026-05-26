# Louis_Pi

> 基于 DeepSeek 的智能 AI 对话工作台 — Mac 风格三栏界面，支持文件解析与任务管理

## ✨ 功能特性

| 功能 | 说明 |
|------|------|
| 📁 **工作区** | 拖拽上传 PDF/Word/Excel/PPT/代码文件，浏览器端自动解析文本内容 |
| 💬 **智能对话** | 接入 DeepSeek API，支持 deepseek-chat / deepseek-reasoner / deepseek-v4-pro |
| ⚡ **任务面板** | 每次对话自动创建任务卡片，实时跟踪运行状态 |
| 🔗 **上下文贯通** | 工作区文件自动注入对话上下文，AI 可直接引用文件内容 |
| 🎨 **Mac 风格** | 磨砂玻璃面板、交通灯按钮、SF Pro 字体、浅色主题 |

## 🚀 快速开始

1. 浏览器打开 `index.html`
2. 点击右上角 ⚙️ 设置，填入 DeepSeek API Key
3. 左侧拖入文件，中间输入问题，即可开始对话

## 🛠 文件解析引擎

| 格式 | 解析库 |
|------|--------|
| PDF | PDF.js (Mozilla) |
| Word (.docx) | Mammoth.js |
| Excel (.xlsx/.xls) | SheetJS |
| PPT (.pptx) | JSZip 手动提取 |
| 代码/文本 | FileReader |

## 📂 项目结构

```
Louis_Pi/
├── index.html    # 主应用 (单文件)
└── README.md     # 项目说明
```

## 🔒 隐私说明

所有文件解析在浏览器本地完成，仅提取文本发送至 DeepSeek API。API Key 存储在浏览器 localStorage，不上传任何服务器。
