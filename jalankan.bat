@echo off
cd /d "%~dp0"
echo.
echo  Buka di laptop ini : http://localhost:8000
echo  Buka di HP (wifi yang sama), pakai salah satu alamat ini:
for /f "tokens=2 delims=:" %%a in ('ipconfig ^| findstr /c:"IPv4"') do echo     http:/%%a:8000
echo.
echo  Tutup jendela ini untuk mematikan web.
echo.
start "" http://localhost:8000
where py >/dev/null 2>/dev/null && (py -m http.server 8000) || (python -m http.server 8000)
