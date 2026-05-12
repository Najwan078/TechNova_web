# TechNova University - Student Management System

Sistem manajemen mahasiswa lengkap dengan implementasi **Python Flask Backend** dan **React TypeScript Frontend**. Mendemonstrasikan konsep OOP, algoritma pencarian/pengurutan, validasi input dengan Regex, dan File I/O.

## 🏗️ Arsitektur

```
technova-university/
├── backend/                 # Flask Python Backend
│   ├── app/
│   │   ├── models/         # OOP Models (Student, GraduateStudent)
│   │   ├── routes/         # API Routes (auth, students, algorithms)
│   │   └── utils/          # Utilities (algorithms, validation, storage)
│   ├── instance/           # Data storage (JSON files)
│   ├── requirements.txt
│   └── run.py
├── src/                    # React TypeScript Frontend
│   ├── components/         # React Components
│   ├── lib/               # Utilities (API client, StudentManager)
│   └── App.tsx
└── package.json
```

## ✨ Fitur

### Backend (Flask + Python)
- ✅ **OOP Implementation**: Class, Inheritance, Polymorphism, Encapsulation
- ✅ **Search Algorithms**: Linear Search O(n), Binary Search O(log n), Sequential Search O(n)
- ✅ **Sort Algorithms**: Bubble Sort O(n²), Selection Sort O(n²), Insertion Sort O(n²), Merge Sort O(n log n), Shell Sort O(n log n)
- ✅ **Regex Validation**: Validasi input untuk NIM, Nama, GPA, Semester, Username, Password, Email
- ✅ **File I/O**: Penyimpanan persisten dengan JSON
- ✅ **Try-Catch Exception**: Penanganan error yang proper
- ✅ **RESTful API**: API endpoints lengkap untuk semua operasi

### Frontend (React + TypeScript)
- ✅ **Cyberpunk UI/UX**: Desain futuristik dengan tema gelap dan neon
- ✅ **Login/Signup**: Autentikasi pengguna dengan validasi
- ✅ **CRUD Operations**: Tambah, Edit, Hapus, Tampilkan mahasiswa
- ✅ **Real-time Search**: Pencarian dengan perbandingan performa algoritma
- ✅ **Sorting**: Pengurutan data dengan berbagai algoritma
- ✅ **Data Export/Import**: Export dan import data JSON
- ✅ **Responsive Design**: Mendukung semua ukuran layar
- ✅ **Bahasa Indonesia**: Seluruh antarmuka dalam Bahasa Indonesia

## 🚀 Instalasi & Menjalankan

### Prasyarat
- Python 3.8+
- Node.js 18+
- npm atau yarn

### 1. Setup Backend

```bash
cd backend

# Buat virtual environment
python -m venv venv

# Aktifkan virtual environment
# Windows:
venv\Scripts\activate
# Linux/Mac:
source venv/bin/activate

# Install dependencies
pip install -r requirements.txt

# Jalankan server Flask
python run.py
```

Backend akan berjalan di `http://localhost:5000`

### 2. Setup Frontend

```bash
# Kembali ke root directory
cd ..

# Install dependencies
npm install

# Jalankan development server
npm run dev
```

Frontend akan berjalan di `http://localhost:5173`

### 3. Akses Aplikasi

Buka browser dan akses: `http://localhost:5173`

**Kredensial Demo:**
- Username: `admin`
- Password: `admin123`

## 📡 API Endpoints

### Autentikasi
- `POST /api/auth/login` - Login user
- `POST /api/auth/signup` - Register user baru

### Mahasiswa
- `GET /api/students/` - Get semua mahasiswa
- `GET /api/students/<nim>` - Get mahasiswa by NIM
- `POST /api/students/` - Tambah mahasiswa baru
- `PUT /api/students/<nim>` - Update mahasiswa
- `DELETE /api/students/<nim>` - Hapus mahasiswa
- `GET /api/students/search?q=<query>` - Cari mahasiswa
- `GET /api/students/statistics` - Get statistik
- `GET /api/students/export` - Export data
- `POST /api/students/import` - Import data

### Algoritma
- `GET /api/algorithms/search?nim=<nim>` - Jalankan semua search algorithms
- `POST /api/algorithms/sort` - Jalankan sort algorithm
- `GET /api/algorithms/complexity` - Get info kompleksitas waktu

## 📊 Konsep yang Diimplementasikan

### OOP (Object-Oriented Programming)

#### Python Backend:
```python
class Student:
    def __init__(self, nim, name, gpa, status, semester):
        self._nim = nim  # Encapsulation
        self._name = name
        # ...
    
    @property
    def nim(self):
        return self._nim  # Getter
    
    @nim.setter
    def nim(self, value):
        # Validation
        self._nim = value

class GraduateStudent(Student):  # Inheritance
    def __init__(self, ...):
        super().__init__(...)
        self._research_topic = topic
    
    def to_dict(self):  # Method overriding (Polymorphism)
        data = super().to_dict()
        data['type'] = 'Graduate'
        return data
```

### Algoritma Pencarian

#### Linear Search - O(n)
```python
def linear_search(students, key):
    for student in students:
        if student.nim == key or key in student.name:
            return student
    return None
```

#### Binary Search - O(log n)
```python
def binary_search(students, nim):
    left, right = 0, len(students) - 1
    while left <= right:
        mid = (left + right) // 2
        if students[mid].nim == nim:
            return students[mid]
        elif students[mid].nim < nim:
            left = mid + 1
        else:
            right = mid - 1
    return None
```

### Validasi Regex

```python
def validate_nim(nim):
    nim_regex = r'^\d{10}$'
    return bool(re.match(nim_regex, nim))

def validate_email(email):
    email_regex = r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$'
    return bool(re.match(email_regex, email))
```

### Penanganan Error (Try-Catch)

```python
try:
    student = Student(nim, name, gpa, status, semester)
    # Save to file
    write_students(data_file, students)
except ValueError as e:
    return {'success': False, 'message': str(e)}
except Exception as e:
    return {'success': False, 'message': f'Error: {str(e)}'}
```

## 📈 Time Complexity

| Algoritma | Best | Average | Worst | Space |
|-----------|------|---------|-------|-------|
| Linear Search | O(1) | O(n) | O(n) | O(1) |
| Binary Search | O(1) | O(log n) | O(log n) | O(1) |
| Sequential Search | O(1) | O(n) | O(n) | O(1) |
| Bubble Sort | O(n) | O(n²) | O(n²) | O(1) |
| Selection Sort | O(n²) | O(n²) | O(n²) | O(1) |
| Insertion Sort | O(n) | O(n²) | O(n²) | O(1) |
| Merge Sort | O(n log n) | O(n log n) | O(n log n) | O(n) |
| Shell Sort | O(n log n) | O(n^1.25) | O(n²) | O(1) |

## 🎨 Desain UI/UX

- **Tema**: Cyberpunk dengan warna neon (cyan, fuchsia, purple)
- **Font**: Orbitron (headings), Rajdhani (body), Share Tech Mono (code/data)
- **Efek**: Glowing borders, scanlines, floating animations, glassmorphism
- **Responsif**: Mendukung mobile, tablet, dan desktop

## 📝 Best Practices yang Diterapkan

1. **Kode Modular**: Pemisahan yang jelas antara models, routes, dan utils
2. **Validasi Input**: Regex-based validation di backend dan frontend
3. **Error Handling**: Try-catch blocks dengan pesan error yang jelas
4. **Type Safety**: TypeScript di frontend, type hints di Python
5. **RESTful API**: API design yang konsisten dan proper
6. **Documentation**: Komentar yang komprehensif di kode
7. **Security**: Password validation, CORS configuration
8. **Performance**: Efficient algorithms, lazy loading

## 🔧 Environment Variables

### Backend (.env)
```
SECRET_KEY=your-secret-key-here
FLASK_ENV=development
FLASK_DEBUG=1
```

### Frontend (.env)
```
VITE_API_URL=http://localhost:5000/api
```

## 📄 Lisensi

Hak cipta © 2024 TechNova University

## 👥 Kontak

Email: najwanpratomo07@gmail.com

---

**Dibuat dengan ❤️ menggunakan Python Flask, React, TypeScript, dan Tailwind CSS**
