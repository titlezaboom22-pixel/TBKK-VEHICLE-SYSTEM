/**
 * 📡 DB Client — REST API Helper
 *
 * รองรับ 2 Backend:
 * 1. Local PowerShell Server (http://localhost:8080/api/...)
 * 2. Google Apps Script (https://script.google.com/.../exec)
 *
 * วิธีเปลี่ยน Backend:
 *    เปิด config.js หรือเพิ่ม:  window.API_BASE = 'YOUR_APPS_SCRIPT_URL';
 *    ก่อนโหลด db.js
 *
 * Usage:
 *   const employees = await DB.list('employees');
 *   const emp = await DB.get('employees', '01905');
 *   await DB.add('employees', { id: '00999', name: '...' });
 *   await DB.update('employees', '01905', { name: 'new name' });
 *   await DB.remove('employees', '01905');
 */

(function() {
  // 🔧 ตั้งค่า Backend
  // ถ้าเปลี่ยนไปใช้ Google Sheets → ตั้ง window.API_BASE = 'URL ของ Apps Script' ก่อนโหลด db.js
  const isGoogleScript = window.API_BASE && window.API_BASE.includes('script.google.com');
  const BASE = window.API_BASE || '/api';

  console.log('📡 DB Client loaded — Backend:', isGoogleScript ? 'Google Sheets' : 'Local API', '→', BASE);

  const DB = {
    isGoogle: isGoogleScript,
    baseUrl: BASE,

    async list(table) {
      const url = isGoogleScript ? `${BASE}?path=${table}` : `${BASE}/${table}`;
      const res = await fetch(url);
      if (!res.ok) throw new Error(`Failed to fetch ${table}: ${res.status}`);
      return res.json();
    },

    async get(table, id) {
      const url = isGoogleScript ? `${BASE}?path=${table}/${id}` : `${BASE}/${table}/${id}`;
      const res = await fetch(url);
      if (!res.ok) return null;
      return res.json();
    },

    async add(table, item) {
      if (isGoogleScript) {
        // Google Apps Script ใช้ POST อย่างเดียว — ใส่ method ใน body
        const res = await fetch(BASE, {
          method: 'POST',
          body: JSON.stringify({ _method: 'POST', _path: table, ...item })
        });
        if (!res.ok) throw new Error(`Failed to add ${table}: ${res.status}`);
        return res.json();
      }
      const res = await fetch(`${BASE}/${table}`, {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify(item)
      });
      if (!res.ok) throw new Error(`Failed to add ${table}: ${res.status}`);
      return res.json();
    },

    async update(table, id, item) {
      if (isGoogleScript) {
        const res = await fetch(BASE, {
          method: 'POST',
          body: JSON.stringify({ _method: 'PUT', _path: `${table}/${id}`, ...item })
        });
        if (!res.ok) throw new Error(`Failed to update ${table}/${id}: ${res.status}`);
        return res.json();
      }
      const res = await fetch(`${BASE}/${table}/${id}`, {
        method: 'PUT',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify(item)
      });
      if (!res.ok) throw new Error(`Failed to update ${table}/${id}: ${res.status}`);
      return res.json();
    },

    async remove(table, id) {
      if (isGoogleScript) {
        const res = await fetch(BASE, {
          method: 'POST',
          body: JSON.stringify({ _method: 'DELETE', _path: `${table}/${id}` })
        });
        if (!res.ok) throw new Error(`Failed to delete ${table}/${id}: ${res.status}`);
        return res.json();
      }
      const res = await fetch(`${BASE}/${table}/${id}`, { method: 'DELETE' });
      if (!res.ok) throw new Error(`Failed to delete ${table}/${id}: ${res.status}`);
      return res.json();
    },

    // ===== Login (client-side check using employees data) =====
    async login(empId, pwd) {
      const emp = await this.get('employees', empId);
      if (!emp) return { success: false, error: 'ไม่พบรหัสพนักงาน' };
      if (emp.pwd !== pwd) return { success: false, error: 'รหัสผ่านไม่ถูกต้อง' };
      await this.add('audit-logs', {
        timestamp: new Date().toISOString(),
        action: 'login_success',
        actor: empId,
        ip: 'client',
        ua: navigator.userAgent.slice(0, 50)
      }).catch(() => {});
      return { success: true, user: emp };
    }
  };

  window.DB = DB;
})();
