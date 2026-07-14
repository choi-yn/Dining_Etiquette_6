@echo off
cd /d "%~dp0"

echo.
echo  ==============================
echo   식사예절 OX 퀴즈 열기
echo  ==============================
echo.

python -c "import urllib.request; urllib.request.urlopen('http://localhost:8080/index.html', timeout=2)" >nul 2>&1
if errorlevel 1 (
    echo  서버를 시작합니다...
    start "QuizServer" /min cmd /c "cd /d %~dp0 && python -m http.server 8080"
    timeout /t 3 /nobreak >nul
) else (
    echo  서버가 실행 중입니다.
)

echo  브라우저를 엽니다...
start http://localhost:8080/index.html

echo.
echo  완료! 브라우저를 확인하세요.
echo  5초 후 이 창이 자동으로 닫힙니다.
timeout /t 5 >nul
