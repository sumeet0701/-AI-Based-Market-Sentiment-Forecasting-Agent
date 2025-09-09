#!/bin/bash

# Root path where the project should be created
ROOT_PATH="/home/sumeetmaheshwari/Desktop/myfolder/personal_projects/AI-Based-Market-Sentiment-Forecasting-Agent"

# Create root directory if it doesn't exist
mkdir -p "$ROOT_PATH"

# Navigate to root path
cd "$ROOT_PATH" || exit

# Create primary Python package directory
mkdir -p finagent

# Inside finagent/
mkdir -p finagent/agents
mkdir -p finagent/chains
mkdir -p finagent/config
mkdir -p finagent/core
mkdir -p finagent/data/input_docs
mkdir -p finagent/data/outputs
mkdir -p finagent/data/temp
mkdir -p finagent/utils
mkdir -p finagent/prompts

# Create other top-level folders
mkdir -p notebooks
mkdir -p scripts
mkdir -p tests

# Create placeholder files
touch .gitignore
touch LICENSE
touch README.md
touch requirements.txt
touch .env

# __init__.py files for Python modules
touch finagent/__init__.py
touch finagent/agents/__init__.py
touch finagent/chains/__init__.py
touch finagent/config/__init__.py
touch finagent/core/__init__.py
touch finagent/utils/__init__.py

# Script placeholders
touch scripts/run_pipeline.py
touch scripts/generate_report.py
touch scripts/ingest_documents.py

# Test placeholders
touch tests/test_agents.py
touch tests/test_vectorstore.py
touch tests/test_pipeline.py

# Prompt examples
touch finagent/prompts/document_analysis.txt
touch finagent/prompts/research_summary.txt
touch finagent/prompts/strategy_recommendation.txt
touch finagent/prompts/report_generation.txt

# Optional: Print result
echo "✅ Project structure created at: $ROOT_PATH"
