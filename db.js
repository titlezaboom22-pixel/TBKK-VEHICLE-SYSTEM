/**
 * 📡 DB Client — REST API Helper
 * ใช้ดึง/บันทึก/แก้ไข/ลบ ข้อมูลจาก /api/{table}
 *
 * Usage:
 *   const employees = await DB.list('employees');
 *   const emp = await DB.get('employees', '01905');
 *   await DB.add('employees', { id: '00999', name: '...' });
 *   await DB.update('employees', '01905', { name: 'new name' });
 *   await DB.remove('employees', '01905');
 */
const DB = {
  baseUrl: '/api',

  async list(table) {
    const res = await fetch(`${this.baseUrl}/${table}`);
    if (!res.ok) throw new Error(`Failed to fetch ${table}: ${res.status}`);
    return res.json();
  },

  async get(table, id) {
    const res = await fetch(`${this.baseUrl}/${table}/${id}`);
    if (!res.ok) return null;
    return res.json();
  },

  async add(table, item) {
    const res = await fetch(`${this.baseUrl}/${table}`, {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify(item)
    });
    if (!res.ok) throw new Error(`Failed to add to ${table}: ${res.status}`);
    return res.json();
  },

  async update(table, id, item) {
    const res = await fetch(`${this.baseUrl}/${table}/${id}`, {
      method: 'PUT',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify(item)
    });
    if (!res.ok) throw new Error(`Failed to update ${table}/${id}: ${res.status}`);
    return res.json();
  },

  async remove(table, id) {
    const res = await fetch(`${this.baseUrl}/${table}/${id}`, { method: 'DELETE' });
    if (!res.ok) throw new Error(`Failed to delete ${table}/${id}: ${res.status}`);
    return res.json();
  },

  // ===== Login (client-side check using employees data) =====
  async login(empId, pwd) {
    const emp = await this.get('employees', empId);
    if (!emp) return { success: false, error: 'ไม่พบรหัสพนักงาน' };
    if (emp.pwd !== pwd) return { success: false, error: 'รหัสผ่านไม่ถูกต้อง' };
    // Write audit log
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

// Make it accessible globally
window.DB = DB;
console.log('✓ DB client loaded — ใช้ fetch จาก /api/{table}');
