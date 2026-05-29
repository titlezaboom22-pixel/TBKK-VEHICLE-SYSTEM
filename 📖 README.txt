╔═══════════════════════════════════════════════════════════════╗
║   🚗 TBKK VEHICLE SYSTEM + OFF-SITE REQUEST SYSTEM            ║
║   ระบบจัดการคำขอเดินทางออกนอกสถานที่ — สหกิจศึกษา               ║
║                                                                ║
║   นักศึกษา:  [ชื่อนักศึกษา]                                      ║
║   มหาวิทยาลัย: ม.ศรีปทุม                                         ║
║   สถานประกอบการ: TBKK (Thailand) Co., Ltd.                     ║
║   อาจารย์ที่ปรึกษา: [ชื่ออาจารย์]                                  ║
╚═══════════════════════════════════════════════════════════════╝


📋 สิ่งที่อยู่ในโฟลเดอร์นี้:
═══════════════════════════════════════════════

🚀 START SYSTEM.bat       ← ดับเบิลคลิก เพื่อเปิดระบบ
📖 README.txt              ← คู่มือนี้
serve_api.ps1              ← API Server (PowerShell)
db.js                      ← REST API Client

📄 หน้าเว็บ (HTML):
  ├── index.html           — Login
  ├── employee.html        — พนักงานส่งคำขอ
  ├── supervisor.html      — หัวหน้าอนุมัติ
  ├── eeg.html             — EEG/Admin จัดสรรรถ
  ├── master.html          — Master Data (Admin)
  ├── security.html        — รปภ. Check-In/Out
  ├── dashboard.html       — Dashboard + KPI
  ├── logs.html            — Audit Trail
  ├── overview.html        — ภาพรวมระบบ
  ├── architecture.html    — Dataverse Schema
  ├── powerapps.html       — Power Apps Guide
  ├── powerbi.html         — Power BI Design
  ├── data-flow.html       — Data Flow Diagram
  └── data-source.html     — แหล่งข้อมูล (จุดเด่น!)

💾 ข้อมูล (data/):
  └── 11 ไฟล์ JSON (employees, vehicles, drivers, ...)


🚀 วิธีเปิดระบบ:
═══════════════════════════════════════════════

ขั้นที่ 1: ดับเบิลคลิก "🚀 START SYSTEM.bat"
ขั้นที่ 2: เบราว์เซอร์จะเปิดอัตโนมัติที่ http://localhost:8080
ขั้นที่ 3: Login ด้วยบัญชีทดสอบ (ดูข้างล่าง)


🔐 บัญชีทดสอบ:
═══════════════════════════════════════════════

👑 SUPER ADMIN (ดูแลระบบทั้งหมด)
  01905 / PIN: 1905    — นางสาวกัญญา ดวงดี

🚗 EEG STAFF (จัดสรรรถ)
  01906 / 1906        — นายชวิน สุทธิพงษ์
  01907 / 1907        — นางสาวพรไพลิน ธนะกุล
  01908 / 1908        — นายอนุชา ภูริชา
  01909 / 1909        — นางสาวศิรประภา จันทร์เพ็ญ (หัวหน้าทีมจัดรถ)

👔 หัวหน้า (อนุมัติคำขอ)
  00100 / 0100        — นายปรีชา ก้องเกียรติ (EEE)
  00200 / 0200        — นายอภิชาติ รัตนกุล (HR)
  00300 / 0300        — นายภาณุพงศ์ วิทยากร (IT)

👤 พนักงาน (ส่งคำขอ)
  00309 / 0309        — นางสาวพิมพ์ใจ เจริญสุข (EEE)
  00400 / 0400        — นายสุรชัย วงศ์ทอง (EEE)

🛡️ รปภ. (Check-Out / Check-In)
  SEC001 / 1001       — นายบุญเลิศ รักษาดี (ประตู 1, กะเช้า)
  SEC002 / 2002       — นายสมหมาย ใจสุข (ประตู 1, กะดึก)
  SEC003 / 3003       — นายชัยรัตน์ ป้องกัน (ประตู 2, กะเช้า)


🎯 ลำดับการนำเสนอที่แนะนำ (Demo Flow):
═══════════════════════════════════════════════

1. หน้า Login (index.html)
   → อธิบาย Multi-role + PIN 4 หลัก

2. พนักงานส่งคำขอ (Login: 00309 / 0309)
   → กรอกฟอร์ม → ส่งคำขอ → แสดง Magic Link + QR Code

3. หัวหน้าอนุมัติ (Login: 00100 / 0100 หรือเปิดจาก Magic Link)
   → ดูรายละเอียดผู้ร่วม → กดอนุมัติ → ส่งให้ EEG

4. EEG จัดสรรรถ (Login: 01905 / 1905 ที่ eeg.html)
   → เห็น Notification → คลิก → จัดรถ + คนขับ → ยืนยัน

5. รปภ. Check-Out (Login: SEC001 / 1001 ที่ security.html)
   → เห็นคิวงาน → คลิก → ตรวจทะเบียน → กรอกเลขไมล์ → ถ่ายรูป → บันทึก

6. รปภ. Check-In (พอรถกลับ → SEC002 / 2002 หรือคนเดิม)
   → เห็นรายการรอ Check-In → กรอกเลขไมล์กลับ → บันทึก + ปิดงาน

7. Dashboard (Login: 01905 → dashboard.html)
   → แสดง KPI + กราฟ + Filter วัน/เดือน/แผนก

8. Audit Trail (logs.html)
   → แสดงทุกการกระทำในระบบ + Export Excel

9. ข้อมูลทั้งหมด (data-source.html) ⭐
   → อธิบายสถาปัตยกรรม 3 ชั้น
   → ทดสอบ API จริง
   → แสดงตารางสไตล์ Power Apps
   → Migration Plan (JSON → SQL → Power Apps)


🏗️ สถาปัตยกรรมระบบ:
═══════════════════════════════════════════════

  Frontend (HTML)
       ↓
   REST API (PowerShell HttpListener) - port 8080
       ↓
  JSON Database (data/*.json)

→ ดูรายละเอียดที่ data-source.html (จุดเด่น!)


💡 จุดเด่นของระบบ:
═══════════════════════════════════════════════

✓ Role-Based Access Control (RBAC) — 5 บทบาท
✓ Magic Link Approval — หัวหน้าอนุมัติได้โดยไม่ต้อง Login
✓ FCFS (First-Come First-Served) — หัวหน้า 1 ใน 2 คนอนุมัติได้
✓ Real-time Notification — กระดิ่งสั่น + Badge แดง
✓ Audit Trail ISO 27001 — บันทึกทุกการกระทำ
✓ Photo Upload — รปภ. ถ่ายรูปสิ่งของก่อนออก
✓ Export Excel — Dashboard + Audit Log
✓ Multi-tier Architecture — Frontend + API + Database


📞 ช่องทางติดต่อ:
═══════════════════════════════════════════════

นักศึกษา:  [ชื่อ-เบอร์โทร-อีเมล]
มหาวิทยาลัย: ม.ศรีปทุม

═══════════════════════════════════════════════
              ขอบคุณครับ/ค่ะ
═══════════════════════════════════════════════
