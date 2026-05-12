# TechNova University - Backend API

Flask backend untuk sistem manajemen mahasiswa dengan implementasi OOP, algoritma pencarian/pengurutan, dan validasi input.

## 🚀 Fitur

- ✅ **Autentikasi Pengguna**: Login dan Signup dengan validasi
- ✅ **Manajemen Data Mahasiswa**: CRUD lengkap
- ✅ **Algoritma Pencarian**: Linear Search, Binary Search, Sequential Search
- ✅ **Algoritma Pengurutan**: Bubble Sort, Selection Sort, Insertion Sort, Merge Sort, Shell Sort
- ✅ **Validasi Input**: Regex-based validation untuk semua field
- ✅ **File I/O**: Penyimpanan data persisten dengan JSON
- ✅ **Analisis Kompleksitas**: Informasi time complexity untuk setiap algoritma
- ✅ **OOP Implementation**: Class, Inheritance, Polymorphism, Encapsulation

## 📋 Prasyarat

- Python 3.8 atau lebih tinggi
- pip (Python package manager)

## 🛠️ Instalasi

1. Clone repository:
```bash
cd backend
```

2. Buat virtual environment (opsional tapi disarankan):
```bash
python -m venv venv

# Windows
venv\Scripts\activate

# Linux/Mac
source venv/bin/activate
```

3. Install dependencies:
```bash
pip install -r requirements.txt
```

4. Jalankan server:
```bash
python run.py
```

Server akan berjalan di `http://localhost:5000`

## 📡 API Endpoints

### Autentikasi

#### Login
```http
POST /api/auth/login
Content-Type: application/json

{
  "username": "admin",
  "password": "admin123"
}
```

#### Signup
```http
POST /api/auth/signup
Content-Type: application/json

{
  "username": "newuser",
  "email": "user@example.com",
  "password": "password123"
}
```

### Mahasiswa

#### Get All Students
```http
GET /api/students/?status=Active&sort_by=nim&sort_algorithm=merge
```

Query Parameters:
- `status`: Filter by status (Active/Inactive) - optional
- `sort_by`: Sort field (nim/name/gpa) - default: nim
- `sort_algorithm`: Sort algorithm (merge/bubble/selection) - default: merge

#### Get Student by NIM
```http
GET /api/students/2023001001
```

#### Add Student
```http
POST /api/students/
Content-Type: application/json

{
  "nim": "2023001011",
  "name": "John Doe",
  "gpa": 3.75,
  "status": "Active",
  "semester": 4
}
```

#### Update Student
```http
PUT /api/students/2023001001
Content-Type: application/json

{
  "name": "Updated Name",
  "gpa": 3.85,
  "status": "Active",
  "semester": 5
}
```

#### Delete Student
```http
DELETE /api/students/2023001001
```

#### Search Students
```http
GET /api/students/search?q=Ahmad
```

#### Get Statistics
```http
GET /api/students/statistics
```

#### Export Students
```http
GET /api/students/export
```

#### Import Students
```http
POST /api/students/import
Content-Type: application/json

{
  "students": [
    {
      "nim": "2023001012",
      "name": "Jane Smith",
      "gpa": 3.90,
      "status": "Active",
      "semester": 6
    }
  ]
}
```

### Algoritma

#### Run Search Algorithms
```http
GET /api/algorithms/search?nim=2023001001
```

Response:
```json
{
  "results": [
    {
      "algorithm": "Linear Search",
      "time_taken": 0.0123,
      "found": true,
      "student": { ... }
    },
    {
      "algorithm": "Sequential Search",
      "time_taken": 0.0087,
      "found": true,
      "student": { ... }
    },
    {
      "algorithm": "Binary Search",
      "time_taken": 0.0012,
      "found": true,
      "student": { ... }
    }
  ]
}
```

#### Run Sort Algorithm
```http
POST /api/algorithms/sort
Content-Type: application/json

{
  "algorithm": "merge",
  "key": "gpa"
}
```

#### Get Complexity Info
```http
GET /api/algorithms/complexity
```

## 📊 Struktur Data

### Student Object
```json
{
  "nim": "2023001001",
  "name": "Ahmad Rizky",
  "gpa": 3.85,
  "status": "Active",
  "semester": 6
}
```

## 🔒 Validasi

### NIM
- Harus 10 digit angka
- Contoh valid: `2023001001`

### Nama
- Minimal 3 karakter
- Maksimal 100 karakter
- Hanya huruf, spasi, titik, tanda hubung, dan apostrof

### GPA
- Rentang: 0.00 - 4.00
- Maksimal 2 desimal

### Semester
- Rentang: 1 - 14
- Harus bilangan bulat

### Username
- 3-20 karakter
- Hanya huruf, angka, dan underscore

### Password
- Minimal 6 karakter
- Minimal 1 huruf dan 1 angka

## 📁 Struktur Proyek

```
backend/
├── app/
│   ├── __init__.py          # Flask app factory
│   ├── models/
│   │   └── student.py       # Student model (OOP)
│   ├── routes/
│   │   ├── auth.py          # Authentication routes
│   │   ├── students.py      # Student CRUD routes
│   │   └── algorithms.py    # Algorithm routes
│   └── utils/
│       ├── algorithms.py    # Search & sort algorithms
│       ├── storage.py       # File I/O operations
│       └── validation.py    # Input validation (Regex)
├── instance/
│   ├── data.json            # Student data storage
│   └── users.json           # User data storage
├── requirements.txt
├── run.py                  # Application entry point
└── README.md
```

## 🧪 Pengujian

### Menggunakan cURL

```bash
# Login
curl -X POST http://localhost:5000/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{"username":"admin","password":"admin123"}'

# Get all students
curl http://localhost:5000/api/students/

# Add student
curl -X POST http://localhost:5000/api/students/ \
  -H "Content-Type: application/json" \
  -d '{"nim":"2023001011","name":"Test User","gpa":3.5,"status":"Active","semester":2}'

# Search algorithms
curl "http://localhost:5000/api/algorithms/search?nim=2023001001"
```

## 📝 Catatan

- Data disimpan dalam format JSON di folder `instance/`
- Secara default, admin user dibuat dengan username `admin` dan password `admin123`
- 10 data mahasiswa sample dibuat secara otomatis saat first run
- CORS diaktifkan untuk memungkinkan akses dari frontend

## 🤝 Kontribusi

1. Fork repository
2. Buat branch fitur (`git checkout -b feature/AmazingFeature`)
3. Commit perubahan (`git commit -m 'Add some AmazingFeature'`)
4. Push ke branch (`git push origin feature/AmazingFeature`)
5. Buka Pull Request

## 📄 Lisensi

Hak cipta © 2024 TechNova University
