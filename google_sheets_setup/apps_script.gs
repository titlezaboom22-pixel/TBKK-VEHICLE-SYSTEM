/**
 * 🚀 TBKK Vehicle System — Google Sheets API
 *
 * Apps Script ที่ทำงานเป็น REST API ครอบ Google Sheets
 *
 * วิธีติดตั้ง:
 * 1. เปิด Google Sheets ที่มี 11 Tabs (employees, vehicles, ...)
 * 2. Extensions → Apps Script
 * 3. ลบโค้ดเดิม → วาง Code นี้
 * 4. Deploy → New deployment → Web app
 *    - Execute as: Me
 *    - Who has access: Anyone
 * 5. Copy URL → เอาไปใส่ใน db.js (window.API_BASE)
 */

// ============= Configuration =============
const SHEET_ID = SpreadsheetApp.getActiveSpreadsheet().getId();

const TABLES = {
  'employees':        { idField: 'id' },
  'vehicles':         { idField: 'code' },
  'drivers':          { idField: 'id' },
  'departments':      { idField: 'code' },
  'security-guards':  { idField: 'id' },
  'vehicle-types':    { idField: 'code' },
  'trip-types':       { idField: 'code' },
  'provinces':        { idField: 'code' },
  'offsite-requests': { idField: 'request_id' },
  'vehicle-requests': { idField: 'request_id' },
  'audit-logs':       { idField: 'log_id' }
};

// ============= GET — List or Get Single =============
function doGet(e) {
  try {
    const path = (e.parameter.path || '').replace(/^\//, '');
    const [table, id] = path.split('/');

    if (!table || !TABLES[table]) {
      return jsonResponse({ error: 'Unknown table: ' + table }, 404);
    }

    const data = readTable(table);

    if (id) {
      // GET /api/table/{id}
      const config = TABLES[table];
      const item = data.find(row =>
        String(row[config.idField]) === String(id) ||
        String(row.id) === String(id) ||
        String(row.code) === String(id)
      );
      return jsonResponse(item || null, item ? 200 : 404);
    }

    // GET /api/table → all
    return jsonResponse(data);
  } catch (err) {
    return jsonResponse({ error: err.message }, 500);
  }
}

// ============= POST — Create / Update / Delete =============
function doPost(e) {
  try {
    const body = JSON.parse(e.postData.contents || '{}');
    const method = body._method || 'POST';
    const path = (body._path || e.parameter.path || '').replace(/^\//, '');
    const [table, id] = path.split('/');

    if (!table || !TABLES[table]) {
      return jsonResponse({ error: 'Unknown table' }, 404);
    }

    switch (method) {
      case 'POST':   return addRow(table, body);
      case 'PUT':    return updateRow(table, id, body);
      case 'DELETE': return deleteRow(table, id);
      default: return jsonResponse({ error: 'Unknown method' }, 405);
    }
  } catch (err) {
    return jsonResponse({ error: err.message }, 500);
  }
}

// ============= Read Table → Array of Objects =============
function readTable(tableName) {
  const sheet = SpreadsheetApp.openById(SHEET_ID).getSheetByName(tableName);
  if (!sheet) return [];

  const values = sheet.getDataRange().getValues();
  if (values.length < 2) return [];

  const headers = values[0];
  const rows = values.slice(1);

  return rows
    .filter(row => row.some(cell => cell !== ''))  // skip empty rows
    .map(row => {
      const obj = {};
      headers.forEach((h, i) => {
        let val = row[i];
        // แปลง JSON string → array/object (สำหรับ passengers, photos)
        if (typeof val === 'string' && (val.startsWith('[') || val.startsWith('{'))) {
          try { val = JSON.parse(val); } catch (e) {}
        }
        // Boolean
        if (val === 'TRUE' || val === true) val = true;
        if (val === 'FALSE' || val === false) val = false;
        obj[h] = val;
      });
      return obj;
    });
}

// ============= Add Row =============
function addRow(tableName, data) {
  const sheet = SpreadsheetApp.openById(SHEET_ID).getSheetByName(tableName);
  if (!sheet) return jsonResponse({ error: 'Table not found' }, 404);

  // Auto-generate ID
  if (!data.id && !data.code && !data.request_id) {
    if (tableName === 'audit-logs') data.log_id = Date.now();
    else if (tableName === 'offsite-requests') {
      data.request_id = 'OS-' + new Date().toISOString().slice(0,7).replace('-','') + '-' + String(Math.floor(Math.random()*9000)+1000);
    }
  }
  data.created_at = data.created_at || new Date().toISOString();

  // อ่าน headers
  const headers = sheet.getRange(1, 1, 1, sheet.getLastColumn()).getValues()[0];
  const row = headers.map(h => {
    let v = data[h];
    if (Array.isArray(v) || typeof v === 'object') v = JSON.stringify(v);
    return v ?? '';
  });
  sheet.appendRow(row);
  return jsonResponse(data, 201);
}

// ============= Update Row =============
function updateRow(tableName, id, data) {
  const sheet = SpreadsheetApp.openById(SHEET_ID).getSheetByName(tableName);
  const config = TABLES[tableName];
  const values = sheet.getDataRange().getValues();
  const headers = values[0];
  const idColIdx = headers.indexOf(config.idField);

  for (let i = 1; i < values.length; i++) {
    if (String(values[i][idColIdx]) === String(id)) {
      // Update ทั้งแถว
      const row = headers.map(h => {
        let v = data[h] !== undefined ? data[h] : values[i][headers.indexOf(h)];
        if (Array.isArray(v) || typeof v === 'object') v = JSON.stringify(v);
        return v ?? '';
      });
      sheet.getRange(i + 1, 1, 1, headers.length).setValues([row]);
      return jsonResponse(data);
    }
  }
  return jsonResponse({ error: 'Record not found: ' + id }, 404);
}

// ============= Delete Row =============
function deleteRow(tableName, id) {
  const sheet = SpreadsheetApp.openById(SHEET_ID).getSheetByName(tableName);
  const config = TABLES[tableName];
  const values = sheet.getDataRange().getValues();
  const headers = values[0];
  const idColIdx = headers.indexOf(config.idField);

  for (let i = 1; i < values.length; i++) {
    if (String(values[i][idColIdx]) === String(id)) {
      sheet.deleteRow(i + 1);
      return jsonResponse({ success: true, id });
    }
  }
  return jsonResponse({ error: 'Not found' }, 404);
}

// ============= Helper: JSON Response with CORS =============
function jsonResponse(data, status) {
  return ContentService
    .createTextOutput(JSON.stringify(data))
    .setMimeType(ContentService.MimeType.JSON);
}
