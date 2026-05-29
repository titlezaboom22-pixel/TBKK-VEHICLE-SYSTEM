# 🚗 TBKK Vehicle System + Off-site Request System

> เว็บแอปพลิเคชันสำหรับขอใช้รถและเดินทางออกนอกสถานที่
>
> **สหกิจศึกษา** · ม.ศรีปทุม · TBKK (Thailand) Co., Ltd.

[![Demo](https://img.shields.io/badge/status-DEMO-yellow)]()
[![Stack](https://img.shields.io/badge/stack-HTML%20%2B%20JS%20%2B%20PowerShell-blue)]()
[![License](https://img.shields.io/badge/license-Academic-green)]()
[![ISO](https://img.shields.io/badge/ISO_27001-Audit_Ready-purple)]()

---

## 📋 ภาพรวมระบบ

ระบบจัดการคำขอเดินทางออกนอกสถานที่ของบริษัท ครอบคลุมตั้งแต่:

- 👤 **พนักงาน** ส่งคำขอเดินทาง
- 👔 **หัวหน้า** อนุมัติผ่าน Magic Link
- 🎯 **EEG/Admin** จัดสรร รถ + คนขับ
- 🛡️ **รปภ.** บันทึก Check-Out / Check-In
- 📊 **Dashboard** แสดง KPI + รายงาน
- 📜 **Audit Trail** บันทึกตามมาตรฐาน ISO 27001

## ✨ Features

| Feature | รายละเอียด |
|---------|------------|
| 🔐 Multi-role Authentication | 5 บทบาท (Admin, EEG, Supervisor, Employee, Security) |
| 📧 Magic Link Approval | หัวหน้าอนุมัติได้โดยไม่ต้อง Login |
| ⚡ FCFS Approval | หัวหน้า 1 ใน 2 คนอนุมัติได้ก่อน (First-Come First-Served) |
| 🔔 Real-time Notification | กระดิ่งสั่น + Badge แดง |
| 📷 Photo Upload | รปภ. ถ่ายรูปสิ่งของขาออก/ขาเข้า |
| 📊 Dashboard + Export | KPI Cards + Chart.js + Export CSV |
| 📜 Audit Trail | บันทึกทุกการกระทำ + ISO 27001 |
| 🗺️ Master Data | จัดการพนักงาน, รถ, คนขับ, แผนก ฯลฯ |

## 🏗️ สถาปัตยกรรม (3-Tier Architecture)

```
┌─────────────────────────────────────┐
│  🖥️ Frontend                        │
│  HTML + TailwindCSS + Vanilla JS    │
└────────────────┬────────────────────┘
                 │ REST API
                 ▼
┌─────────────────────────────────────┐
│  📡 API Layer                       │
│  PowerShell HttpListener (port 8080)│
└────────────────┬────────────────────┘
                 │ File I/O
                 ▼
┌─────────────────────────────────────┐
│  💾 Storage                         │
│  JSON Files (data/*.json)           │
└─────────────────────────────────────┘
```

## 🚀 วิธีติดตั้งและรัน

### 📋 ความต้องการของระบบ

- **Windows 10/11** (มี PowerShell ติดมาด้วย)
- **เบราว์เซอร์** (Chrome, Edge, Firefox, Safari)
- ไม่ต้องติดตั้ง Node.js / Python / Database

### ⚡ Quick Start (ทำได้ใน 30 วินาที)

```bash
# 1. Clone repository
git clone https://github.com/YOUR_USERNAME/tbkk-vehicle-system.git
cd tbkk-vehicle-system

# 2. ดับเบิลคลิกไฟล์
🚀 START SYSTEM.bat

# 3. เบราว์เซอร์จะเปิดอัตโนมัติที่
http://localhost:8080/index.html
```

### 🔐 บัญชีทดสอบ

| Role | รหัส | PIN | ชื่อ |
|------|------|-----|------|
| 👑 Super Admin | `01905` | `1905` | นางสาวกัญญา ดวงดี |
| 🚗 EEG Staff | `01906` | `1906` | นายชวิน สุทธิพงษ์ |
| 👔 หัวหน้า | `00100` | `0100` | นายปรีชา ก้องเกียรติ |
| 👤 พนักงาน | `00309` | `0309` | นางสาวพิมพ์ใจ เจริญสุข |
| 🛡️ รปภ. | `SEC001` | `1001` | นายบุญเลิศ รักษาดี |

> 💡 **PIN = 4 ตัวท้ายของรหัสพนักงาน**

## 📁 โครงสร้างโปรเจค

```
offsite_demo/
├── 🚀 START SYSTEM.bat        ← Quick Start Script
├── 📖 README.md                ← ไฟล์นี้
├── serve_api.ps1               ← REST API Server
├── db.js                       ← API Client (Frontend)
│
├── 🖥️ หน้าเว็บ (12 หน้า)
│   ├── index.html              ← Login
│   ├── employee.html           ← พนักงาน → ส่งคำขอ
│   ├── supervisor.html         ← หัวหน้า → อนุมัติ
│   ├── eeg.html                ← EEG → จัดสรร
│   ├── master.html             ← Admin → Master Data
│   ├── security.html           ← รปภ. → Check-In/Out
│   ├── dashboard.html          ← Dashboard + KPI
│   ├── logs.html               ← Audit Trail
│   ├── data-source.html        ← Data Architecture
│   ├── data-flow.html          ← Data Flow Diagram
│   ├── architecture.html       ← Dataverse Schema
│   └── powerapps.html          ← Power Apps Guide
│
└── 💾 data/ (JSON Database — 11 ตาราง)
    ├── employees.json          ← พนักงาน 25 คน
    ├── vehicles.json           ← รถ 10 คัน
    ├── drivers.json            ← คนขับ 5 คน
    ├── departments.json        ← แผนก 6 แผนก
    ├── security-guards.json    ← รปภ. 4 คน
    ├── offsite-requests.json   ← คำขอเดินทาง
    ├── vehicle-requests.json   ← คำขอใช้รถ
    ├── vehicle-types.json      ← ประเภทรถ
    ├── trip-types.json         ← ประเภทกิจ
    ├── provinces.json          ← จังหวัด 77 จังหวัด
    └── audit-logs.json         ← บันทึกประวัติ
```

## 🎯 Flow การใช้งาน

```
1. พนักงาน (00309) → ส่งคำขอ
      ↓
2. หัวหน้า (00100) → รับ Magic Link → อนุมัติ
      ↓
3. EEG (01905 หรือ 01906-09) → จัดสรร รถ + คนขับ
      ↓
4. รปภ. (SEC001) → Check-Out (เลขไมล์ + รูปถ่าย)
      ↓ (รถออกไป...)
5. รปภ. (SEC002) → Check-In + ปิดงาน
      ↓
6. ✅ ระบบบันทึก Audit Log ครบทุกขั้นตอน
```

## 💻 Tech Stack

| Layer | Technology |
|-------|------------|
| **Frontend** | HTML5 + TailwindCSS (CDN) + Vanilla JavaScript |
| **API** | PowerShell HttpListener (Native Windows) |
| **Database** | JSON Files (file-based, no SQL) |
| **Charts** | Chart.js |
| **Date Picker** | Flatpickr (Thai locale) |
| **Font** | Sarabun (Google Fonts) |

## 🔄 Migration to Power Platform

ระบบนี้ออกแบบให้พร้อม **Migrate ไป Microsoft Power Platform**:

```
JSON Files          →    Dataverse Tables
PowerShell API      →    Dataverse Web API
HTML Pages          →    Power Apps Canvas
Email (Mock)        →    Power Automate
Charts              →    Power BI
localStorage Auth   →    Azure AD
```

ดูรายละเอียดที่ [data-source.html](data-source.html) ในระบบ

## 📊 Database Schema (สรุป)

| ตาราง | ฟิลด์หลัก | จำนวน |
|-------|----------|------|
| `employees` | id, name, dept, type, role, pwd | 25 |
| `departments` | code, short, name_th, name_en | 6 |
| `vehicles` | code, plate, province, brand, seats, status | 10 |
| `drivers` | id, name, nickname, phone | 5 |
| `security_guards` | id, name, gate, shift, pwd | 4 |
| `offsite_requests` | request_id, requester, destination, status | Dynamic |
| `audit_logs` | timestamp, actor, action, entity_id | Dynamic |

ดู SQL Schema เต็มที่ [data-source.html](data-source.html#sql-schema)

## 🎨 Screenshots

<details>
<summary>📸 คลิกดูภาพหน้าจอ</summary>

### Login Page
> Multi-role authentication พร้อม PIN 4 หลัก

### Employee Form
> ฟอร์มส่งคำขอเดินทาง พร้อมเลือกผู้ร่วม + รถ

### Supervisor Approval
> หัวหน้าอนุมัติผ่าน Magic Link

### EEG Match Panel
> จัดสรร คนขับ + รถ พร้อมกัน

### Security Check-Out/In
> รปภ. ตรวจสภาพรถ + ถ่ายรูป

### Dashboard
> KPI + Charts + Export CSV

</details>

## 📜 License

โครงงานนี้พัฒนาขึ้นเพื่อการศึกษา (สหกิจศึกษา) — Academic Purpose Only

ข้อมูลในระบบทั้งหมดเป็น **ข้อมูลสมมุติ** เพื่อสาธิตเท่านั้น

## 👨‍🎓 ผู้พัฒนา

- **นักศึกษา:** [ใส่ชื่อนักศึกษา]
- **มหาวิทยาลัย:** มหาวิทยาลัยศรีปทุม
- **สถานประกอบการ:** TBKK (Thailand) Co., Ltd.
- **อาจารย์ที่ปรึกษา:** [ใส่ชื่ออาจารย์]
- **ปีการศึกษา:** 2569

## 🙏 Acknowledgments

- TBKK (Thailand) Co., Ltd. — สถานประกอบการที่ให้โอกาสฝึกงาน
- คณะอาจารย์ ม.ศรีปทุม — สำหรับคำแนะนำ
- TailwindCSS, Chart.js, Flatpickr — Open-source libraries

---

<p align="center">
  Made with ❤️ for สหกิจศึกษา · 2569
</p>
