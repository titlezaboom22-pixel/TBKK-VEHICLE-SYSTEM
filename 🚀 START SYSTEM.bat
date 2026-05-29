@echo off
chcp 65001 > nul
title TBKK Vehicle System - Server
color 0A
echo.
echo ╔═══════════════════════════════════════════════════════════╗
echo ║  🚗 TBKK VEHICLE SYSTEM + OFF-SITE REQUEST                ║
echo ║  ระบบจัดการคำขอเดินทางออกนอกสถานที่                          ║
echo ║                                                            ║
echo ║  สหกิจศึกษา · ม.ศรีปทุม · TBKK (Thailand) Co., Ltd.        ║
echo ╚═══════════════════════════════════════════════════════════╝
echo.
echo 📡 กำลังเปิด API Server (port 8080)...
echo 🌐 จะเปิดเบราว์เซอร์อัตโนมัติใน 3 วินาที
echo.
echo ⚠️  อย่าปิดหน้าต่างนี้ระหว่างการนำเสนอ
echo.

REM เปิด Server
start "TBKK API Server" powershell.exe -ExecutionPolicy Bypass -File "%~dp0serve_api.ps1"

REM รอ 3 วินาที
timeout /t 3 /nobreak > nul

REM เปิดเบราว์เซอร์
start http://localhost:8080/index.html

echo.
echo ✅ ระบบทำงานแล้ว!
echo 🌐 URL: http://localhost:8080/index.html
echo.
echo 🔐 บัญชีทดสอบ:
echo    Super Admin: 01905 / 1905
echo    หัวหน้า:     00100 / 0100
echo    พนักงาน:     00309 / 0309
echo    รปภ.:        SEC001 / 1001
echo.
echo กด Ctrl+C เพื่อปิดระบบ
echo.
pause
