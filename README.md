# 🧠 AI-Based Market Sentiment Forecasting & Strategy Agent

> An intelligent multi-agent system for analyzing financial documents, performing market research, and generating trading strategies & investment recommendations.

---

## 🚀 Project Overview

This project is an **autonomous multi-agent AI system** designed to:

- Ingest and analyze **financial documents** (earnings reports, filings, investor PDFs)
- Perform **external research** on a company's recent market performance and sentiment
- Generate **short-term strategy recommendations** (10-day buy/sell/hold plans)
- Summarize insights into a comprehensive **2-3 page report**

The system uses **CrewAI/AutoGen** to coordinate autonomous LLM-based agents, with **LlamaIndex** and **Milvus** for enhanced document retrieval.

---

## 📊 Problem Statement

> Given a company's financial documents and current market trends, generate a complete investment summary report that includes:
- Growth analysis
- Sentiment and news aggregation
- A 10-day strategy recommendation
- A clear buy/hold/sell decision

---

## 🧱 Tech Stack

| Layer                      | Technology Used                              |
|---------------------------|----------------------------------------------|
| **Agentic Framework**     | [CrewAI](https://docs.crewai.com/) / [AutoGen](https://github.com/microsoft/autogen) |
| **LLM Framework**         | [LlamaIndex](https://llamaindex.ai/)         |
| **Retrieval Engine**      | [Milvus](https://milvus.io/) (Vector DB)     |
| **Retrieval Method**      | BM25 + Dense Embeddings + Re-ranking         |
| **Reranker**              | Weighted hybrid (e.g., relevance + recency)  |
| **LLMs (API / Local)**    | [Groq](https://groq.com/), [Ollama](https://ollama.com/) |
| **Data Sources**          | PDFs, earnings reports, web scraping, stock APIs |
| **Frontend (optional)**   | Streamlit or Flask (future scope)            |
| **Reporting**             | Python-docx / HTML to PDF (WeasyPrint)       |

---

## 🧠 Agents Overview

This system uses a **modular multi-agent setup** with distinct roles:

| Agent              | Responsibility |
|--------------------|----------------|
| **Document Agent** | Parses and interprets uploaded financial docs using RAG |
| **Research Agent** | Uses external tools to search latest news, tweets, sentiment |
| **Strategy Agent** | Analyzes financial + market data to build a 10-day strategy |
| **Report Agent**   | Generates final report including investment action |

Agents are orchestrated using either `CrewAI` workflows or `AutoGen` function-calling flows.

---

## 🔍 RAG + Retrieval Architecture

- **Document Parsing**: Extracted via PyMuPDF or PDFPlumber
- **LlamaIndex** is used to build custom retrieval pipelines
- **Milvus** stores both dense embeddings and sparse BM25 indexes
- **Hybrid Retrieval**:
  - 🔍 Initial candidate retrieval via **BM25**
  - 🧠 Dense reranking via **cosine similarity**
  - 🧮 Final score = `BM25_score * 0.4 + Embedding_score * 0.6`

---

## 📂 Project Structure

```
├── finagent/
│   ├── agents/
│   │   └── __init__.py
│   ├── chains/
│   │   └── __init__.py
│   ├── config/
│   │   └── __init__.py
│   ├── core/
│   │   └── __init__.py
│   ├── data/
│   │   ├── input_docs/
│   │   ├── outputs/
│   ├── prompts/
│   │   ├── document_analysis.txt
│   │   ├── report_generation.txt
│   │   ├── research_summary.txt
│   │   └── strategy_recommendation.txt
│   ├── utils/
│   │   └── __init__.py
│   └── __init__.py
├── notebooks/
├── scripts/
│   ├── generate_report.py
│   ├── ingest_documents.py
│   └── run_pipeline.py
├── tests/
│   ├── test_agents.py
│   ├── test_pipeline.py
│   └── test_vectorstore.py
├── .env 🚫 (auto-hidden)
├── .gitignore
├── LICENSE
├── README.md
├── init_project_structure.sh
└── requirements.txt
```


---

## 📈 Sample Output

**Final Report Includes:**

- 📄 Executive Summary
- 💼 Financial Highlights (Revenue, EPS, margins)
- 🌐 Market Sentiment & Competitor Analysis
- 📊 10-Day Strategy Plan
- 🧾 Action Recommendation (Buy / Hold / Sell)
- 📉 Charts and Tables from Parsed Data

---

## ✅ Getting Started

### 1. Clone the repo

```bash
git clone https://github.com/yourusername/AI-Based-Market-Sentiment-Forecasting-Agent.git
cd AI-Based-Market-Sentiment-Forecasting-Agent
```

### 2. Install Dependencies

```bash
python3 -m venv venv
source venv/bin/activate
pip install -r requirements.txt
```

### 3. Set environment variables
```
OPENAI_API_KEY=your-key
GROQ_API_KEY=your-key
MILVUS_HOST=localhost
MILVUS_PORT=19530
```

## 🛡️ Disclaimers

- This is an experimental tool and not financial advice
- Always consult certified analysts or advisors
- All retrieved web content is attributed and timestamped

## 🧩 Future Enhancements
- 🧠 Fine-tuned financial LLMs (BloombergGPT, FinBERT)
- 📊 Real-time Streamlit dashboard
- 🧾 Export to DOCX, PDF, JSON
- 🕵️‍♂️ Insider trading + social sentiment agent
- 💬 Voice command integration