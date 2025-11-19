# 📚 API TOKO BUKU ONLINE
RESTful API berbasis **Node.js + Express + PostgreSQL** dengan autentikasi **JWT** dan keamanan password menggunakan **bcrypt**.  
Proyek ini dibuat untuk memenuhi tugas **UKT RPL – Pembuatan API CRUD + Login Role-based Authorization.**

---

## 🚀 Fitur Utama
✅ Login & Register (JWT Authentication)  
✅ Role-based Access (Admin & Kasir)  
✅ CRUD Pelanggan, Kategori, Produk  
✅ Transaksi otomatis (update stok & total harga)  
✅ Password terenkripsi dengan bcrypt  
✅ Validasi input menggunakan express-validator  
✅ Dokumentasi API interaktif dengan Swagger UI  

---

## ⚙️ Teknologi yang Digunakan
| Komponen | Teknologi |
|-----------|------------|
| Backend | Node.js, Express |
| Database | PostgreSQL |
| Auth | JWT (jsonwebtoken) |
| Enkripsi | bcrypt |
| Validasi | express-validator |
| Dokumentasi | Swagger UI |
| Server Reload | nodemon |
| API Test | Thunder Client / Swagger |

---

## 📂 Struktur Folder
toko_buku_api/
│
├── .env
├── README.md
├── package.json
├── toko_online.sql
└── src/
├── server.js
├── db/pool.js
├── middleware/auth.js
├── routes/
│ ├── auth.js
│ ├── categories.js
│ ├── customers.js
│ ├── products.js
│ └── transactions.js

---

## 🧰 Instalasi & Konfigurasi

### 1️⃣ Clone repository
```bash
git clone https://github.com/username/toko_buku_api.git
cd toko_buku_api
