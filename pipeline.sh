#!/bin/bash
set -e
cd "$(dirname "$0")"

echo "================================"
echo "       DEVOPS CI PIPELINE"
echo "================================"
echo "[1/4] Installing dependencies..."
python -m pip install -r requirements.txt
echo "[2/4] Running automated tests..."
python -m pytest -v
echo "[3/4] Checking Python syntax..."
python -m compileall -q app.py
echo "[4/4] Running application..."
python app.py
echo "================================"
echo "PIPELINE COMPLETED SUCCESSFULLY"
echo "================================"
