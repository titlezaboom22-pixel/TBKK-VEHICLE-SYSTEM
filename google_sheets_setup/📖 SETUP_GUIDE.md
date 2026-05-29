# 🚀 ตั้งค่า Google Sheets เป็น Database

> เปลี่ยนจาก JSON Files (Local) → Google Sheets (Cloud)
> **ฟรี · ไม่ต้องรัน Server · ส่งให้อาจารย์ดูข้อมูลได้ง่าย**

---

## 📋 ภาพรวม

```
HTML Frontend
    ↓
Google Apps Script (Web App)  ← ฟรี, ไม่จำกัด
    ↓
Google Sheets (Database)       ← ฟรี, 11 Tabs
```

---

## 🎯 ขั้นตอนติดตั้ง (15 นาที)

### 📌 ขั้นที่ 1: สร้าง Google Sheets

1. ไปที่ **https://sheets.google.com** → คลิก **+ Blank**
2. ตั้งชื่อ Sheet: **`TBKK Vehicle System Database`**
3. ที่ด้านล่าง — มี Tab `Sheet1` → คลิกขวา → **Rename** → เปลี่ยนเป็น **`employees`**

### 📌 ขั้นที่ 2: สร้าง Tabs ครบ 11 ตาราง

ที่ด้านล่าง คลิก **+** (เพิ่ม Sheet) แล้วตั้งชื่อตามนี้ — **ชื่อต้องตรงเป๊ะ!**

```
1.  employees
2.  vehicles
3.  drivers
4.  departments
5.  security-guards
6.  vehicle-types
7.  trip-types
8.  provinces
9.  offsite-requests
10. vehicle-requests
11. audit-logs
```

### 📌 ขั้นที่ 3: Import CSV ทุกตาราง

สำหรับแต่ละ Tab:

1. คลิก Tab (เช่น `employees`)
2. **File** → **Import**
3. คลิก Tab **Upload** → ลากไฟล์ `employees.csv` (อยู่ในโฟลเดอร์นี้)
4. ตั้งค่า:
   - **Import location:** ✅ Replace current sheet
   - **Separator type:** Comma
   - **Convert text to numbers:** ✅ Yes
5. คลิก **Import data**

ทำซ้ำกับทุก Tab (11 ครั้ง)

### 📌 ขั้นที่ 4: เพิ่ม Apps Script

1. ใน Google Sheets → **Extensions** → **Apps Script**
2. หน้าใหม่จะเปิดมา → ลบโค้ดเดิม (`function myFunction() {}`)
3. เปิดไฟล์ **`apps_script.gs`** (อยู่ในโฟลเดอร์นี้) → Copy โค้ดทั้งหมด
4. วางในหน้า Apps Script
5. คลิก **💾 Save** (Ctrl+S)
6. ตั้งชื่อ Project: **`TBKK API`**

### 📌 ขั้นที่ 5: Deploy เป็น Web App

1. คลิก **Deploy** (ขวาบน) → **New deployment**
2. คลิกไอคอน ⚙️ ข้าง **Select type** → เลือก **Web app**
3. ตั้งค่า:
   - **Description:** `TBKK Vehicle System API v1`
   - **Execute as:** **Me** (`your-email@gmail.com`)
   - **Who has access:** **Anyone** (สำคัญ!)
4. คลิก **Deploy**
5. **Authorize access** → เลือก Account → **Allow**
6. **Copy Web app URL** → ขึ้นต้นด้วย:
   ```
   https://script.google.com/macros/s/AKfycb.../exec
   ```

### 📌 ขั้นที่ 6: เชื่อม Frontend กับ Google Sheets

1. เปิดไฟล์ **`config.js`** (อยู่ใน folder `offsite_demo/`)
2. แก้บรรทัด (ลบ `//` ออก):

   ```javascript
   // 👇 เปลี่ยน Backend → ลบ // ออก และวาง URL ของคุณ
   window.API_BASE = 'https://script.google.com/macros/s/AKfycb.../exec';
   ```

3. แทน URL ของคุณที่ copy มาในขั้นที่ 5
4. **Save** ไฟล์

### 📌 ขั้นที่ 7: ทดสอบ

1. เปิด `http://localhost:8080/index.html` (หรือเปิดไฟล์ HTML โดยตรง)
2. **F12** → Console จะเห็น:
   ```
   📡 DB Client loaded — Backend: Google Sheets → https://script.google.com/...
   ```
3. ลอง Login: `01905` / PIN `1905`
4. ✅ ระบบดึงข้อมูลจาก Google Sheets!

---

## 🎯 ข้อดี vs ข้อจำกัด

### ✅ ข้อดี
- **ฟรี 100%** — ใช้ Google Account ทั่วไป
- **Cloud-based** — เข้าถึงได้ทุกที่
- **แชร์ Sheet** ให้อาจารย์ดูข้อมูลได้
- **Edit ใน Sheets** ได้ตรงๆ
- **ไม่ต้องรัน PowerShell Server**
- **Backup อัตโนมัติ** โดย Google

### ⚠️ ข้อจำกัด
- ช้ากว่า Local (~500ms-1s ต่อ request)
- Google จำกัด ~20,000 requests/วัน
- Apps Script timeout 6 นาที
- ต้องเข้าถึง Internet

---

## 🔄 สลับ Backend ได้ตลอด

ใน `config.js`:

```javascript
// ใช้ Local API (PowerShell)
// window.API_BASE = '...';  ← Comment ทิ้ง

// ใช้ Google Sheets
window.API_BASE = 'https://script.google.com/.../exec';
```

---

## 🛡️ แชร์ Database ให้อาจารย์ดู (Optional)

1. กลับไปที่ Google Sheets
2. **Share** (ขวาบน)
3. ใส่ Email อาจารย์ → ✅ **Viewer**
4. ส่ง Link ให้อาจารย์
5. อาจารย์เปิดดูข้อมูลได้ทันที (อ่านอย่างเดียว)

---

## 🆘 Troubleshooting

### ปัญหา: "Authorization required"
→ Re-deploy → New deployment → ตอน Authorize ให้กด **Advanced** → **Go to TBKK API (unsafe)**

### ปัญหา: "CORS error"
→ ตอน Deploy ตั้ง **Who has access: Anyone** (ไม่ใช่ "Only myself")

### ปัญหา: ข้อมูลไม่ขึ้น
→ เช็ค Tab name ใน Google Sheets ตรงกับ `apps_script.gs` หรือไม่
→ ดู Console (F12) ว่ามี Error อะไร

### ปัญหา: ช้ามาก
→ ปกติของ Google Sheets API
→ ใช้ Local API จะเร็วกว่า

---

## 📂 ไฟล์ในโฟลเดอร์นี้

```
google_sheets_setup/
├── 📖 SETUP_GUIDE.md      ← ไฟล์นี้
├── apps_script.gs          ← โค้ด Google Apps Script
├── employees.csv           ← Import เข้า Tab 'employees'
├── vehicles.csv            ← Import เข้า Tab 'vehicles'
├── drivers.csv             ← Import เข้า Tab 'drivers'
├── departments.csv         ← Import เข้า Tab 'departments'
├── security-guards.csv     ← Import เข้า Tab 'security-guards'
├── vehicle-types.csv       ← Import เข้า Tab 'vehicle-types'
├── trip-types.csv          ← Import เข้า Tab 'trip-types'
├── provinces.csv           ← Import เข้า Tab 'provinces'
├── offsite-requests.csv    ← Import เข้า Tab 'offsite-requests'
└── audit-logs.csv          ← Import เข้า Tab 'audit-logs'
```

**Note:** `vehicle-requests` ว่าง — สร้าง Tab เปล่าๆ ก็พอ
