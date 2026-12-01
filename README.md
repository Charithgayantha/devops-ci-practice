# Day 4 — DevOps Fundamentals Practical Project

A beginner-friendly local CI-style pipeline for Dialog Enterprise interview preparation.

## Run in Ubuntu / WSL
Extract the ZIP into your Linux home directory (or access the extracted folder under /mnt/c). Open a terminal in devops-practice, then run:

```bash
python3 -m venv .venv
source .venv/bin/activate
chmod +x pipeline.sh
./pipeline.sh
```

If venv is unavailable, install it with `sudo apt update && sudo apt install python3-venv`. Internet access is needed to install pytest.

## Run manually on Windows PowerShell

```powershell
py -m venv .venv
.\.venv\Scripts\python.exe -m pip install -r requirements.txt
.\.venv\Scripts\python.exe -m pytest -v
.\.venv\Scripts\python.exe -m compileall -q app.py
.\.venv\Scripts\python.exe app.py
```

## Simulate a failure
Change `return a + b` in `add()` to `return a - b`, then rerun `./pipeline.sh` in WSL with the virtual environment active. Expect one failed test and three passed; the pipeline stops before syntax checking and application execution. Restore `return a + b` and rerun to confirm all four tests pass.

## Interview takeaway
This is a local CI-style automation demonstration, not a GitHub Actions workflow or production deployment. The health check is a simple Python function, not a live service probe. Day 5 adds repository-triggered CI.
