@echo off
powershell -Command "try { Invoke-WebRequest -UseBasicParsing http://127.0.0.1:8000/v1/models -TimeoutSec 2 | Out-Null; exit 0 } catch { exit 1 }"
if not errorlevel 1 goto open
powershell -Command "Start-Process -FilePath '%~dp0edge0\edge0-strata\.venv\Scripts\python.exe' -ArgumentList 'serve\server.py --engine strata --config edge0-145b-hip.json --port 8000' -WorkingDirectory '%~dp0edge0\edge0-strata' -WindowStyle Hidden"
:wait
timeout /t 5 /nobreak >nul
powershell -Command "try { Invoke-WebRequest -UseBasicParsing http://127.0.0.1:8000/v1/models -TimeoutSec 2 | Out-Null; exit 0 } catch { exit 1 }"
if errorlevel 1 goto wait
:open
start msedge --app=http://127.0.0.1:8000/
