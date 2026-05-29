@echo off
chcp 65001 > nul
title TBKK Vehicle System - Upload to GitHub
color 0B
cd /d "%~dp0"

echo.
echo ╔═══════════════════════════════════════════════════════════╗
echo ║  📤 UPLOAD TBKK VEHICLE SYSTEM TO GITHUB                  ║
echo ║                                                            ║
echo ║  จะอัปโหลดโปรเจคทั้งหมดขึ้น GitHub Repository                  ║
echo ╚═══════════════════════════════════════════════════════════╝
echo.

REM ============= STEP 1: ตรวจ Git =============
git --version > nul 2>&1
if errorlevel 1 (
  echo ❌ ไม่พบ Git ในเครื่อง
  echo    กรุณาติดตั้งก่อน: https://git-scm.com/download/win
  pause
  exit /b 1
)
echo ✓ Git พร้อมใช้งาน

REM ============= STEP 2: ขอ GitHub Username =============
echo.
echo ─────────────────────────────────────────────
echo 📝 กรอกข้อมูล GitHub
echo ─────────────────────────────────────────────
set /p GH_USER="🔹 GitHub Username (ของคุณ): "
if "%GH_USER%"=="" (
  echo ❌ ต้องกรอก Username
  pause
  exit /b 1
)

set /p REPO_NAME="🔹 ชื่อ Repository (Enter เพื่อใช้ tbkk-vehicle-system): "
if "%REPO_NAME%"=="" set REPO_NAME=tbkk-vehicle-system

echo.
echo ✓ GitHub: %GH_USER%
echo ✓ Repo:   %REPO_NAME%
echo.

REM ============= STEP 3: ยืนยัน =============
echo ─────────────────────────────────────────────
echo ⚠️  ก่อนกดต่อ ต้องสร้าง Repository ใน GitHub ก่อน!
echo ─────────────────────────────────────────────
echo.
echo 📌 ขั้นตอน:
echo    1. เปิด: https://github.com/new
echo    2. Repository name: %REPO_NAME%
echo    3. ❌ อย่าติ๊ก "Add README" / "Add .gitignore"
echo    4. กด "Create repository"
echo    5. กลับมาที่หน้านี้ แล้วกด Enter
echo.
pause

REM ============= STEP 4: เพิ่ม Remote =============
echo.
echo ─────────────────────────────────────────────
echo 📡 กำลังเชื่อมต่อกับ GitHub...
echo ─────────────────────────────────────────────

REM Remove existing origin (if any)
git remote remove origin 2>nul

REM Add new origin
git remote add origin "https://github.com/%GH_USER%/%REPO_NAME%.git"
if errorlevel 1 (
  echo ❌ ตั้ง remote ไม่สำเร็จ
  pause
  exit /b 1
)
echo ✓ เพิ่ม remote เรียบร้อย

REM ============= STEP 5: Push =============
echo.
echo ─────────────────────────────────────────────
echo 📤 กำลังอัปโหลด...
echo ─────────────────────────────────────────────
echo.
echo ⚠️  ถ้าถาม Username/Password:
echo    • Username = %GH_USER%
echo    • Password = ใช้ Personal Access Token (ไม่ใช่ password GitHub)
echo    • สร้าง Token ที่: https://github.com/settings/tokens
echo      ติ๊ก "repo" → Generate
echo.

git push -u origin main

if errorlevel 1 (
  echo.
  echo ❌ Push ไม่สำเร็จ — ตรวจดู:
  echo    1. สร้าง Repository ใน GitHub แล้วหรือไม่?
  echo    2. Username + Token ถูกต้องไหม?
  echo    3. ลองรันใหม่อีกครั้ง
  echo.
  pause
  exit /b 1
)

REM ============= SUCCESS =============
echo.
echo ╔═══════════════════════════════════════════════════════════╗
echo ║                  ✅ อัปโหลดสำเร็จ!                          ║
echo ╚═══════════════════════════════════════════════════════════╝
echo.
echo 🎉 โปรเจคของคุณอยู่ที่:
echo    https://github.com/%GH_USER%/%REPO_NAME%
echo.
echo 🌐 ส่งลิงค์นี้ให้อาจารย์ดูได้เลย!
echo.
echo 💡 ขั้นต่อไป (ถ้าต้องการ):
echo    • เปิด GitHub Pages: Settings → Pages → Source: main
echo    • ใส่ลิงค์ใน Resume / CV
echo.

REM เปิดเบราว์เซอร์ไปที่ Repo
start https://github.com/%GH_USER%/%REPO_NAME%

echo กด Enter เพื่อปิดหน้าต่างนี้
pause > nul
