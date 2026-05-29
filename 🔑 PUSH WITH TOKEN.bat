@echo off
chcp 65001 > nul
title TBKK - Push with Token (One-Shot)
color 0E
cd /d "%~dp0"

echo.
echo ╔═══════════════════════════════════════════════════════════╗
echo ║  🔑 PUSH ขึ้น GITHUB ด้วย TOKEN                            ║
echo ║                                                            ║
echo ║  วิธีที่ง่ายที่สุด — ใส่ Token ครั้งเดียว                       ║
echo ╚═══════════════════════════════════════════════════════════╝
echo.
echo ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
echo  📌 ถ้ายังไม่มี Token → สร้างก่อน:
echo.
echo     https://github.com/settings/tokens
echo     → Generate new token (classic)
echo     → ติ๊ก repo → Generate
echo     → Copy ตัวที่ขึ้นต้น ghp_...
echo ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
echo.

set /p TOKEN="🔑 วาง Token (ghp_...) ที่นี่: "

if "%TOKEN%"=="" (
  echo ❌ ต้องใส่ Token
  pause
  exit /b 1
)

echo.
echo ⏳ กำลังตั้งค่าและ Push...

REM แก้ remote URL ฝัง token
git remote set-url origin "https://titlezaboom22-pixel:%TOKEN%@github.com/titlezaboom22-pixel/TBKK-VEHICLE-SYSTEM.git"

REM Push
git push -u origin main

if errorlevel 1 (
  echo.
  echo ❌ Push ไม่สำเร็จ
  echo    ตรวจ Token ถูกต้องหรือไม่
  echo.
  REM ล้าง token ออกจาก URL (เพื่อ Security)
  git remote set-url origin "https://github.com/titlezaboom22-pixel/TBKK-VEHICLE-SYSTEM.git"
  pause
  exit /b 1
)

REM ✅ สำเร็จ — ล้าง token ออกจาก URL (เพื่อ Security)
git remote set-url origin "https://github.com/titlezaboom22-pixel/TBKK-VEHICLE-SYSTEM.git"

echo.
echo ╔═══════════════════════════════════════════════════════════╗
echo ║                  ✅ อัปโหลดสำเร็จ!                          ║
echo ╚═══════════════════════════════════════════════════════════╝
echo.
echo 🌐 ดูได้ที่:
echo    https://github.com/titlezaboom22-pixel/TBKK-VEHICLE-SYSTEM
echo.

REM เปิดเบราว์เซอร์
start https://github.com/titlezaboom22-pixel/TBKK-VEHICLE-SYSTEM

pause
