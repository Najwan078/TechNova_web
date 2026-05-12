# Panduan Setup & Menjalankan Aplikasi

## 📋 Prasyarat

Pastikan Anda telah menginstall:
- **Python 3.8** atau lebih tinggi
- **Node.js 18** atau lebih tinggi
- **npm** (biasanya terinstall bersama Node.js)

## 🚀 Cara Menjalankan

### Opsi 1: Script Otomatis (Rekomendasi)

#### Linux/Mac:
```bash
./start.sh
```

#### Windows:
```bash
start.bat
```

### Opsi 2: Manual

#### 1. Install Dependencies Backend

```bash
cd backend

# (Opsional) Buat virtual environment
python -m venv venv

# Aktifkan virtual environment
# Windows:
venv\Scripts\activate
# Linux/Mac:
source venv/bin/activate

# Install dependencies
pip install -r requirements.txt
```

#### 2. Install Dependencies Frontend

```bash
# Kembali ke root directory
cd ..

# Install dependencies
npm install
```

#### 3. Jalankan Backend

**Terminal 1:**
```bash
cd backend
python run.py
```

Backend akan berjalan di: `http://localhost:5000`

#### 4. Jalankan Frontend

**Terminal 2:**
```bash
npm run dev
```

Frontend akan berjalan di: `http://localhost:5173`

#### 5. Buka Browser

Akses: `http://localhost:5173`

## 🔐 Kredensial Demo

Gunakan kredensial berikut untuk login:

- **Username:** `admin`
- **Password:** `admin123`

Atau buat akun baru melalui menu "DAFTAR".

## 📁 Struktur Data

Data disimpan di:
- **Backend:** `backend/instance/data.json` (data mahasiswa)
- **Backend:** `backend/instance/users.json` (data pengguna)

Secara default, aplikasi akan membuat:
- 1 user admin (`admin` / `admin123`)
- 10 data mahasiswa sample

## 🔧 Troubleshooting

### Backend tidak bisa start

**Error:** `ModuleNotFoundError: No module named 'flask'`

**Solusi:**
```bash
cd backend
pip install -r requirements.txt
```

### Frontend tidak bisa connect ke backend

**Error:** `ERR_CONNECTION_REFUSED`

**Solusi:**
1. Pastikan backend sudah berjalan
2. Cek file `.env` di root directory:
   ```
   VITE_API_URL=http://localhost:5000/api
   ```

### Port sudah digunakan

**Error:** `Address already in use`

**Solusi:**
- **Backend:** Ubah port di `backend/run.py` (line terakhir):
  ```python
  app.run(host='0.0.0.0', port=5001, debug=True)  # Ganti 5000 ke port lain
  ```
- **Frontend:** Vite akan otomatis mencari port yang tersedia

### CORS Error

**Error:** `Access to XMLHttpRequest at ... has been blocked by CORS policy`

**Solusi:**
Pastikan Flask-CORS sudah terinstall dan diimport di `backend/app/__init__.py`:
```python
from flask_cors import CORS
CORS(app)
```

## 📊 API Testing

Anda bisa test API menggunakan **cURL** atau **Postman**:

### Test Login
```bash
curl -X POST http://localhost:5000/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{"username":"admin","password":"admin123"}'
```

### Test Get All Students
```bash
curl http://localhost:5000/api/students/
```

### Test Add Student
```bash
curl -X POST http://localhost:5000/api/students/ \
  -H "Content-Type: application/json" \
  -d '{
    "nim": "2023001011",
    "name": "Test User",
    "gpa": 3.5,
    "status": "Active",
    "semester": 2
  }'
```

### Test Search Algorithms
```bash
curl "http://localhost:5000/api/algorithms/search?nim=2023001001"
```

## 🎯 Fitur untuk Dicoba

1. **Login** dengan kredensial demo
2. **Tambah Mahasiswa** baru dengan validasi
3. **Cari Mahasiswa** dan lihat perbandingan performa 3 algoritma
4. **Urutkan Data** dengan berbagai algoritma sorting
5. **Edit & Hapus** data mahasiswa
6. **Export Data** ke file JSON
7. **Import Data** dari file JSON
8. **Lihat Statistik** di menu pencarian
9. **Baca Tentang Sistem** di menu Beranda
10. **Hubungi Kami** di menu Tentang Kami

## 📚 Dokumentasi API Lengkap

Lihat `backend/README.md` untuk dokumentasi lengkap semua API endpoints.

## 🆘 Bantuan

Jika mengalami masalah:
1. Cek console browser untuk error frontend
2. Cek terminal backend untuk error server
3. Pastikan semua dependencies sudah terinstall
4. Restart kedua server

---

**Selamat menggunakan TechNova University! 🎓**
