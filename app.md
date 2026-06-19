# SIMANTAB

**Sistem Informasi Manajemen Inventaris dan ATK/Barang**  
Fakultas Hukum Universitas 17 Agustus 1945 Semarang

---

## Tech Stack

| Layer | Teknologi |
|-------|-----------|
| Framework | Laravel 13 (PHP ^8.3) |
| Template | Blade + AdminLTE 4 |
| CSS | Bootstrap 5.3 + TailwindCSS 3.1 |
| JS | Alpine.js 3.4, Chart.js 4.5, jQuery (DataTables) |
| Build | Vite 8 |
| Database | MySQL/MariaDB |
| Auth | Laravel Breeze 2.4 |
| Export | DomPDF, Maatwebsite Excel, PHPWord |
| Notifikasi | Notiflix 3.2 |
| HTTP Client | Axios 1.18 |

---

## Struktur Database

### users
| Kolom | Tipe | Keterangan |
|-------|------|------------|
| id | BIGINT PK | Auto increment |
| name | VARCHAR(255) | |
| email | VARCHAR(255) UNIQUE | |
| email_verified_at | TIMESTAMP NULL | |
| password | VARCHAR(255) | |
| role | ENUM('admin','operator') | Default: operator |
| remember_token | VARCHAR(100) | |
| created_at / updated_at | TIMESTAMP | |

### rooms
| Kolom | Tipe | Keterangan |
|-------|------|------------|
| id | UUID PK | |
| code | VARCHAR(50) UNIQUE | Kode ruangan |
| name | VARCHAR(255) | Nama ruangan |
| description | TEXT NULL | |
| timestamps + softDeletes | | |

### inventories
| Kolom | Tipe | Keterangan |
|-------|------|------------|
| id | UUID PK | |
| room_id | UUID FK → rooms | |
| code | VARCHAR(255) UNIQUE | Kode inventaris |
| name | VARCHAR(255) | Nama inventaris |
| quantity | INT DEFAULT 0 | Jumlah |
| description | TEXT NULL | |
| timestamps + softDeletes | | |

### items
| Kolom | Tipe | Keterangan |
|-------|------|------------|
| id | UUID PK | |
| name | VARCHAR(255) | Nama barang/ATK |
| unit | VARCHAR(255) | Satuan |
| price | DECIMAL(15,2) DEFAULT 0 | Harga |
| stock | INT DEFAULT 0 | Stok saat ini |
| minimum_stock | INT DEFAULT 0 | Stok minimum |
| description | TEXT NULL | |
| timestamps + softDeletes | | |

### item_transactions
| Kolom | Tipe | Keterangan |
|-------|------|------------|
| id | UUID PK | |
| item_id | UUID FK → items | |
| transaction_date | DATE | Tanggal transaksi |
| description | VARCHAR(255) NULL | |
| type | ENUM('masuk','keluar') | Jenis transaksi |
| quantity_in | INT DEFAULT 0 | |
| quantity_out | INT DEFAULT 0 | |
| stock_before | INT DEFAULT 0 | Stok sebelum |
| stock_after | INT DEFAULT 0 | Stok setelah |
| created_by | UUID NULL | |
| timestamps + softDeletes | | |

---

## Model & Relasi

| Model | Relasi |
|-------|--------|
| **User** | `isAdmin()`, `isOperator()` |
| **Room** | `hasMany(Inventory)` |
| **Inventory** | `belongsTo(Room)` |
| **Item** | `hasMany(ItemTransaction)` |
| **ItemTransaction** | `belongsTo(Item)` (dengan `withTrashed`) |

---

## Controller & Endpoint

Semua route dalam grup `auth` + `verified` middleware.

### Dashboard
| Method | URI | Keterangan |
|--------|-----|------------|
| GET | `/dashboard` | Dashboard dengan statistik + chart bulanan |

### Rooms (`/rooms`)
| Method | URI | Keterangan |
|--------|-----|------------|
| GET | `/rooms` | Halaman data ruangan |
| GET | `/rooms/data` | JSON DataTables |
| POST | `/rooms` | Tambah ruangan |
| GET | `/rooms/{room}` | JSON detail |
| PUT | `/rooms/{room}` | Edit ruangan |
| DELETE | `/rooms/{room}` | Hapus (admin only) |

### Inventories (`/inventories`)
| Method | URI | Keterangan |
|--------|-----|------------|
| GET | `/inventories` | Halaman data inventaris |
| GET | `/inventories/data` | JSON DataTables (filter room_id) |
| POST | `/inventories` | Tambah inventaris |
| GET | `/inventories/{inventory}` | JSON detail |
| PUT | `/inventories/{inventory}` | Edit inventaris |
| DELETE | `/inventories/{inventory}` | Hapus (admin only) |
| GET | `/inventories/export/pdf` | Download PDF |
| GET | `/inventories/export/excel` | Download Excel |
| GET | `/inventories/export/word` | Download Word |
| POST | `/inventories/import` | Import Excel |

### Items (`/items`)
| Method | URI | Keterangan |
|--------|-----|------------|
| GET | `/items` | Halaman data barang/ATK |
| GET | `/items/data` | JSON DataTables |
| POST | `/items` | Tambah barang |
| GET | `/items/{item}` | JSON detail |
| PUT | `/items/{item}` | Edit barang |
| DELETE | `/items/{item}` | Hapus (admin only) |
| GET | `/items/export/pdf` | Download PDF |
| GET | `/items/export/excel` | Download Excel |
| GET | `/items/export/word` | Download Word |
| POST | `/items/import` | Import Excel |

### Item Transactions (`/item-transactions`)
| Method | URI | Keterangan |
|--------|-----|------------|
| GET | `/item-transactions` | Halaman transaksi barang |
| GET | `/item-transactions/data` | JSON DataTables (filter: type, date, item_id) |
| POST | `/item-transactions` | Tambah transaksi (masuk/keluar) |
| GET | `/item-transactions/{transaction}` | JSON detail |
| DELETE | `/item-transactions/{transaction}` | Hapus + balikkan stok (admin only) |
| GET | `/item-transactions/export/pdf` | Download PDF |
| GET | `/item-transactions/export/excel` | Download Excel |
| GET | `/item-transactions/export/word` | Download Word |
| GET | `/item-transactions/berita-acara/{transaction}` | Berita Acara Pengambilan Barang (Word) |

### Reports (`/reports`)
| Method | URI | Keterangan |
|--------|-----|------------|
| GET | `/reports/inventories` | Laporan inventaris (filterable) |
| GET | `/reports/inventories/pdf` | PDF |
| GET | `/reports/inventories/excel` | Excel |
| GET | `/reports/inventories/word` | Word |
| GET | `/reports/items` | Laporan barang |
| GET | `/reports/items/pdf` | PDF |
| GET | `/reports/items/excel` | Excel |
| GET | `/reports/items/word` | Word |
| GET | `/reports/transactions` | Laporan transaksi |
| GET | `/reports/transactions/pdf` | PDF |
| GET | `/reports/transactions/excel` | Excel |
| GET | `/reports/transactions/word` | Word |

### Recycle Bin (`/recycle-bin`)
| Method | URI | Keterangan |
|--------|-----|------------|
| GET | `/recycle-bin` | Halaman recycle bin (admin only di sidebar) |
| GET | `/recycle-bin/data` | JSON data semua tipe soft-deleted |
| POST | `/recycle-bin/restore/{type}/{id}` | Restore data |
| DELETE | `/recycle-bin/force-delete/{type}/{id}` | Hapus permanen |

### Profile & Auth
| Method | URI | Keterangan |
|--------|-----|------------|
| GET | `/profile` | Edit profil |
| PATCH | `/profile` | Update profil |
| DELETE | `/profile` | Hapus akun |
| GET/POST | `/lockscreen` | Kunci/buka layar |

---

## Arsitektur

```
Controller → FormRequest (validasi) → DTO → Service → Model
                                                   ↕
                                               Response JSON
```

### Layer
- **Controllers** — Handle HTTP request/response
- **Form Requests** — Validasi input + custom error message (Bahasa Indonesia)
- **DTOs** — Data transfer object (typed data)
- **Services** — Business logic + transaksi database
- **Models** — Eloquent ORM

---

## Aturan Bisnis

1. **Stok bertambah** saat transaksi `masuk`, **berkurang** saat `keluar`
2. **Validasi stok**: Tidak bisa keluarkan barang melebihi stok tersedia
3. **Atomic transaction**: `DB::transaction()` + `lockForUpdate()` untuk mencegah race condition
4. **Riwayat stok**: Setiap transaksi mencatat `stock_before` dan `stock_after`
5. **Hapus transaksi**: Membalikkan perubahan stok secara otomatis
6. **Cascade protection**: Barang dengan transaksi tidak bisa dihapus; Ruangan dengan inventaris tidak bisa dihapus
7. **Soft delete**: Semua model bisnis (Room, Inventory, Item, ItemTransaction) menggunakan SoftDeletes
8. **Recycle bin**: Admin bisa lihat/restore/hapus permanen data yang di-soft-delete
9. **Role-based**: Hanya admin yang bisa hapus data; admin & operator bisa CRUD biasa
10. **Import Excel**: Validasi tipe file (xlsx/xls/csv), max 2MB

---

## User Seed

| Role | Email | Password |
|------|-------|----------|
| Admin | admin@simantab.ac.id | password |
| Operator | operator@simantab.ac.id | password |

---

## Struktur Direktori

```
app/
├── DTOs/                  # Data Transfer Objects
├── Exports/               # Maatwebsite Excel Export
├── Http/
│   ├── Controllers/       # 7 controller utama + auth
│   ├── Middleware/        # RoleMiddleware
│   └── Requests/          # Form Request validators
├── Models/                # 5 Eloquent models
├── Services/              # 5 service classes
└── View/Components/       # Blade components

database/
├── factories/             # UserFactory
├── migrations/            # 12 migration files
└── seeders/               # DatabaseSeeder

resources/
├── views/
│   ├── auth/              # Halaman autentikasi + lockscreen
│   ├── components/        # 13 Blade UI components
│   ├── exports/           # Template PDF (3 file)
│   ├── layouts/           # AdminLTE layout + partials
│   ├── pages/             # 7 modul halaman
│   └── profile/           # Profil user
├── js/pages/              # 6 file JS per modul
└── css/                   # Custom CSS

routes/
├── auth.php               # Rute autentikasi Breeze
└── web.php                # Rute utama aplikasi
```
