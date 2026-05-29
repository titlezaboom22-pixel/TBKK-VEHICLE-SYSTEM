/**
 * 🔧 TBKK Vehicle System — Configuration
 *
 * เลือก Backend ที่ต้องการใช้:
 *
 * 1. Local PowerShell Server (default):
 *    ไม่ต้องตั้งอะไร — ระบบจะใช้ /api อัตโนมัติ
 *
 * 2. Google Apps Script (Sheets):
 *    คัดลอก URL ของ Apps Script Web App แล้ววางที่ด้านล่าง
 *    (URL หน้าตา: https://script.google.com/macros/s/AKfycb.../exec)
 */

// 👇 เปลี่ยน Backend → ลบ // ออก และวาง URL ของคุณ
// window.API_BASE = 'https://script.google.com/macros/s/YOUR_DEPLOYMENT_ID/exec';

// ไม่ต้องแก้บรรทัดล่างนี้
console.log('🔧 Config loaded — Backend:', window.API_BASE || 'localhost:8080/api (default)');
