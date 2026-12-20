#!/usr/bin/env bash
# macOS / Linux equivalent of run_app.bat
cd "$(dirname "$0")"
[ -d .venv ] || { python3 -m venv .venv && . .venv/bin/activate && pip install -r requirements.txt && python scripts/init_db.py; }
. .venv/bin/activate
streamlit run app.py --server.address 127.0.0.1 --server.port 8501
