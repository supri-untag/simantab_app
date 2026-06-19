# APP.md
# SIMANTAB
## Sistem Informasi Manajemen Inventaris dan ATK/Barang

---

## 1. Identitas Aplikasi

**Nama Aplikasi:** SIMANTAB
**Kepanjangan:** Sistem Informasi Manajemen Inventaris dan ATK/Barang
**Dibuat Oleh:** Fakultas Hukum Universitas 17 Agustus 1945 Semarang
**Platform:** Web Based Application
**Framework:** Laravel 13
**Template UI:** AdminLTE by ColorlibHQ
**Database:** MySQL / MariaDB

SIMANTAB adalah aplikasi berbasis web yang digunakan untuk mengelola inventaris ruangan, data barang/ATK, transaksi barang masuk, transaksi barang keluar, stok barang, serta laporan dalam bentuk PDF, Excel, dan Word.

---

## 2. Tujuan Aplikasi

Aplikasi SIMANTAB dibuat untuk:

1. Mencatat data inventaris barang berdasarkan ruangan.
2. Mengelola data master barang atau ATK.
3. Mencatat transaksi barang masuk.
4. Mencatat transaksi barang keluar.
5. Menghitung stok barang secara otomatis.
6. Mencatat unit atau orang yang mengambil barang.
7. Menyediakan laporan inventaris.
8. Menyediakan laporan stok barang.
9. Menyediakan laporan transaksi barang.
10. Mendukung cetak laporan dalam format PDF, Excel, dan Word.

---

## 3. Teknologi yang Digunakan

Aplikasi dibuat menggunakan:

- Laravel 13
- Blade Template
- MySQL / MariaDB
- AdminLTE
- Bootstrap 5
- Bootstrap Icons
- DataTables
- Axios
- Notiflix
- DomPDF
- Maatwebsite Excel
- PHPWord
- Vite

---

## 4. Template Tampilan AdminLTE

Aplikasi menggunakan template dashboard **AdminLTE** dari ColorlibHQ.

Repository AdminLTE:

```text
https://github.com/ColorlibHQ/AdminLTE
```

AdminLTE digunakan untuk:

1. Layout utama aplikasi
2. Sidebar menu
3. Navbar
4. Dashboard card
5. Form input
6. Modal tambah/edit
7. Table wrapper
8. Halaman laporan
9. Tampilan export/cetak

---

## 5. Dependency Frontend

Install dependency utama:

```bash
npm install admin-lte bootstrap @popperjs/core bootstrap-icons
```

Install dependency tambahan:

```bash
npm install axios notiflix datatables.net datatables.net-bs5
```

File utama asset:

```text
resources/js/app.js
resources/css/app.css
```

---

## 6. Dependency Backend

Install package PDF:

```bash
composer require barryvdh/laravel-dompdf
```

Install package Excel:

```bash
composer require maatwebsite/excel
```

Install package Word:

```bash
composer require phpoffice/phpword
```

---

## 7. Role Pengguna

Aplikasi minimal memiliki 2 role.

### 7.1 Admin

Admin memiliki akses penuh untuk:

- Mengelola user
- Mengelola inventaris
- Mengelola master barang/ATK
- Mengelola transaksi barang masuk
- Mengelola transaksi barang keluar
- Melihat dashboard
- Melihat laporan
- Export PDF, Excel, dan Word

### 7.2 Operator

Operator memiliki akses untuk:

- Input inventaris
- Input master barang/ATK
- Input transaksi barang masuk
- Input transaksi barang keluar
- Melihat laporan
- Export dokumen jika diberi izin

---

## 8. Modul Aplikasi

Aplikasi SIMANTAB terdiri dari modul:

1. Dashboard
2. Master Inventaris
3. Master Barang / ATK
4. Transaksi Barang
5. Laporan Inventaris
6. Laporan Stok Barang
7. Laporan Transaksi Barang
8. Export PDF
9. Export Excel
10. Export Word
11. Manajemen User

---

# 9. Modul Inventaris

## 9.1 Deskripsi

Modul inventaris digunakan untuk mencatat barang inventaris berdasarkan ruangan.

Contoh inventaris:

- Meja
- Kursi
- Lemari
- Komputer
- Printer
- AC
- Proyektor
- Peralatan ruangan lainnya

## 9.2 Field Inventaris

Tabel: `inventories`

| Label | Kolom Database | Tipe Data | Keterangan |
|---|---|---|---|
| Ruangan | room | string | Nama ruangan |
| Kode | code | string | Kode inventaris |
| Nama | name | string | Nama barang inventaris |
| Jumlah | quantity | integer | Jumlah barang |
| Keterangan | description | text nullable | Keterangan tambahan |

## 9.3 Validasi Inventaris

- `room` wajib diisi.
- `code` wajib diisi.
- `code` harus unik.
- `name` wajib diisi.
- `quantity` wajib angka.
- `quantity` minimal 0.
- `description` boleh kosong.

## 9.4 Fitur Inventaris

- Menampilkan data inventaris menggunakan DataTables.
- Tambah data inventaris.
- Edit data inventaris.
- Hapus data inventaris.
- Detail data inventaris.
- Filter berdasarkan ruangan.
- Pencarian berdasarkan kode, nama, dan ruangan.
- Export PDF.
- Export Excel.
- Export Word.

---

# 10. Modul Master Barang / ATK

## 10.1 Deskripsi

Modul barang digunakan untuk mencatat master barang atau ATK yang akan digunakan dalam transaksi barang masuk dan barang keluar.

Contoh barang/ATK:

- Kertas HVS
- Pulpen
- Spidol
- Tinta printer
- Map
- Amplop
- Buku agenda
- Staples
- Isi staples
- Lakban

## 10.2 Field Barang / ATK

Tabel: `items`

| Label | Kolom Database | Tipe Data | Keterangan |
|---|---|---|---|
| Nama Barang | name | string | Nama barang |
| Satuan | unit | string | Satuan barang |
| Harga | price | decimal | Harga satuan |
| Stok | stock | integer | Stok saat ini |
| Keterangan | description | text nullable | Keterangan tambahan |

## 10.3 Validasi Barang / ATK

- `name` wajib diisi.
- `unit` wajib diisi.
- `price` wajib angka.
- `price` minimal 0.
- `stock` default 0.
- `description` boleh kosong.

## 10.4 Contoh Satuan

- Pcs
- Box
- Rim
- Pak
- Unit
- Botol
- Roll
- Lembar
- Dus
- Lusin

## 10.5 Fitur Master Barang

- Menampilkan data barang menggunakan DataTables.
- Tambah barang.
- Edit barang.
- Hapus barang.
- Detail barang.
- Menampilkan stok saat ini.
- Menampilkan harga satuan.
- Export PDF.
- Export Excel.
- Export Word.

---

# 11. Modul Transaksi Barang

## 11.1 Deskripsi

Modul transaksi digunakan untuk mencatat keluar masuk barang/ATK.

Transaksi terdiri dari:

1. Barang masuk
2. Barang keluar

Barang masuk akan menambah stok.
Barang keluar akan mengurangi stok.

## 11.2 Field Transaksi Barang

Tabel: `item_transactions`

| Label | Kolom Database | Tipe Data | Keterangan |
|---|---|---|---|
| Nama Barang | item_id | uuid | Relasi ke tabel items |
| Tanggal | transaction_date | date | Tanggal transaksi |
| Keterangan | description | string nullable | Unit/orang yang mengambil atau keterangan transaksi |
| Jenis Transaksi | type | enum | masuk / keluar |
| Masuk | quantity_in | integer | Jumlah barang masuk |
| Keluar | quantity_out | integer | Jumlah barang keluar |
| Stok Sebelum | stock_before | integer | Stok sebelum transaksi |
| Stok Sesudah | stock_after | integer | Stok setelah transaksi |
| Dibuat Oleh | created_by | uuid nullable | User yang membuat transaksi |

## 11.3 Logika Barang Masuk

Jika transaksi adalah `masuk`:

```text
stock_after = stock_before + quantity_in
```

Kemudian stok pada tabel `items` diperbarui.

## 11.4 Logika Barang Keluar

Jika transaksi adalah `keluar`:

```text
stock_after = stock_before - quantity_out
```

Sistem wajib memvalidasi agar barang keluar tidak lebih besar dari stok tersedia.

## 11.5 Validasi Transaksi

- `item_id` wajib diisi.
- `transaction_date` wajib diisi.
- `type` wajib berisi `masuk` atau `keluar`.
- Jika `type = masuk`, maka `quantity_in` wajib lebih dari 0.
- Jika `type = keluar`, maka `quantity_out` wajib lebih dari 0.
- Jumlah barang keluar tidak boleh melebihi stok.
- `description` digunakan untuk mencatat unit/orang yang mengambil atau keterangan transaksi.

## 11.6 Fitur Transaksi Barang

- Menampilkan transaksi menggunakan DataTables.
- Tambah transaksi barang masuk.
- Tambah transaksi barang keluar.
- Detail transaksi.
- Hapus transaksi dengan penyesuaian stok.
- Filter berdasarkan tanggal.
- Filter berdasarkan nama barang.
- Filter berdasarkan jenis transaksi.
- Filter berdasarkan unit/orang yang mengambil.
- Export PDF.
- Export Excel.
- Export Word.

---

# 12. Dashboard

Dashboard SIMANTAB menampilkan:

1. Total inventaris
2. Total ruangan
3. Total jenis barang/ATK
4. Total stok barang
5. Total transaksi barang masuk bulan ini
6. Total transaksi barang keluar bulan ini
7. Jumlah barang dengan stok menipis
8. Grafik barang masuk dan barang keluar
9. Transaksi terbaru
10. Barang dengan stok paling sedikit

---

# 13. Laporan

## 13.1 Laporan Inventaris

Filter:

- Ruangan
- Kode barang
- Nama barang

Kolom laporan:

| No | Ruangan | Kode | Nama Barang | Jumlah | Keterangan |
|---|---|---|---|---|---|

## 13.2 Laporan Stok Barang

Filter:

- Nama barang
- Satuan
- Stok minimum

Kolom laporan:

| No | Nama Barang | Satuan | Harga | Stok | Keterangan |
|---|---|---|---|---|---|

## 13.3 Laporan Transaksi Barang

Filter:

- Tanggal awal
- Tanggal akhir
- Nama barang
- Jenis transaksi
- Unit/orang yang mengambil

Kolom laporan:

| No | Tanggal | Nama Barang | Satuan | Harga | Masuk | Keluar | Stok Akhir | Keterangan |
|---|---|---|---|---|---|---|---|---|

---

# 14. Export Dokumen

Aplikasi mendukung export dokumen:

1. PDF
2. Excel
3. Word

## 14.1 Export PDF

Digunakan untuk laporan resmi dan dokumen siap cetak.

Contoh dokumen PDF:

- Laporan inventaris
- Laporan stok barang
- Laporan transaksi barang
- Kartu stok barang
- Berita acara pengambilan barang

## 14.2 Export Excel

Digunakan untuk olah data lanjutan.

Contoh dokumen Excel:

- Data inventaris
- Data barang/ATK
- Data transaksi barang
- Rekap stok barang

## 14.3 Export Word

Digunakan untuk laporan formal.

Contoh dokumen Word:

- Laporan inventaris
- Laporan transaksi bulanan
- Berita acara barang keluar
- Form pengambilan barang

---

# 15. Struktur Database

## 15.1 Migration Inventories

```php
Schema::create('inventories', function (Blueprint $table) {
    $table->uuid('id')->primary();
    $table->string('room');
    $table->string('code')->unique();
    $table->string('name');
    $table->integer('quantity')->default(0);
    $table->text('description')->nullable();
    $table->timestamps();
});
```

## 15.2 Migration Items

```php
Schema::create('items', function (Blueprint $table) {
    $table->uuid('id')->primary();
    $table->string('name');
    $table->string('unit');
    $table->decimal('price', 15, 2)->default(0);
    $table->integer('stock')->default(0);
    $table->integer('minimum_stock')->default(0);
    $table->text('description')->nullable();
    $table->timestamps();
});
```

## 15.3 Migration Item Transactions

```php
Schema::create('item_transactions', function (Blueprint $table) {
    $table->uuid('id')->primary();
    $table->foreignUuid('item_id')->constrained('items')->cascadeOnDelete();
    $table->date('transaction_date');
    $table->string('description')->nullable();
    $table->enum('type', ['masuk', 'keluar']);
    $table->integer('quantity_in')->default(0);
    $table->integer('quantity_out')->default(0);
    $table->integer('stock_before')->default(0);
    $table->integer('stock_after')->default(0);
    $table->uuid('created_by')->nullable();
    $table->timestamps();
});
```

---

# 16. Struktur Model

## 16.1 Inventory Model

```php
<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Concerns\HasUuids;
use Illuminate\Database\Eloquent\Model;

class Inventory extends Model
{
    use HasUuids;

    protected $fillable = [
        'room',
        'code',
        'name',
        'quantity',
        'description',
    ];

    protected $casts = [
        'quantity' => 'integer',
    ];
}
```

## 16.2 Item Model

```php
<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Concerns\HasUuids;
use Illuminate\Database\Eloquent\Model;

class Item extends Model
{
    use HasUuids;

    protected $fillable = [
        'name',
        'unit',
        'price',
        'stock',
        'minimum_stock',
        'description',
    ];

    protected $casts = [
        'price' => 'decimal:2',
        'stock' => 'integer',
        'minimum_stock' => 'integer',
    ];

    public function transactions()
    {
        return $this->hasMany(ItemTransaction::class);
    }
}
```

## 16.3 ItemTransaction Model

```php
<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Concerns\HasUuids;
use Illuminate\Database\Eloquent\Model;

class ItemTransaction extends Model
{
    use HasUuids;

    protected $fillable = [
        'item_id',
        'transaction_date',
        'description',
        'type',
        'quantity_in',
        'quantity_out',
        'stock_before',
        'stock_after',
        'created_by',
    ];

    protected $casts = [
        'transaction_date' => 'date',
        'quantity_in' => 'integer',
        'quantity_out' => 'integer',
        'stock_before' => 'integer',
        'stock_after' => 'integer',
    ];

    public function item()
    {
        return $this->belongsTo(Item::class);
    }
}
```

---

# 17. Form Request Validation

## 17.1 InventoryRequest

```php
public function rules(): array
{
    $inventoryId = $this->route('inventory')?->id;

    return [
        'room' => ['required', 'string', 'max:255'],
        'code' => ['required', 'string', 'max:100', Rule::unique('inventories', 'code')->ignore($inventoryId)],
        'name' => ['required', 'string', 'max:255'],
        'quantity' => ['required', 'integer', 'min:0'],
        'description' => ['nullable', 'string'],
    ];
}
```

## 17.2 ItemRequest

```php
public function rules(): array
{
    return [
        'name' => ['required', 'string', 'max:255'],
        'unit' => ['required', 'string', 'max:50'],
        'price' => ['required', 'numeric', 'min:0'],
        'stock' => ['nullable', 'integer', 'min:0'],
        'minimum_stock' => ['nullable', 'integer', 'min:0'],
        'description' => ['nullable', 'string'],
    ];
}
```

## 17.3 ItemTransactionRequest

```php
public function rules(): array
{
    return [
        'item_id' => ['required', 'exists:items,id'],
        'transaction_date' => ['required', 'date'],
        'description' => ['nullable', 'string', 'max:255'],
        'type' => ['required', Rule::in(['masuk', 'keluar'])],
        'quantity_in' => ['nullable', 'integer', 'min:0'],
        'quantity_out' => ['nullable', 'integer', 'min:0'],
    ];
}
```

---

# 18. Route

Gunakan route group dengan middleware `auth`.

```php
use App\Http\Controllers\DashboardController;
use App\Http\Controllers\InventoryController;
use App\Http\Controllers\ItemController;
use App\Http\Controllers\ItemTransactionController;
use App\Http\Controllers\ReportController;

Route::middleware(['auth'])->group(function () {
    Route::get('/dashboard', [DashboardController::class, 'index'])->name('dashboard');

    Route::prefix('inventories')->name('inventories.')->group(function () {
        Route::get('/', [InventoryController::class, 'index'])->name('index');
        Route::get('/data', [InventoryController::class, 'data'])->name('data');
        Route::post('/', [InventoryController::class, 'store'])->name('store');
        Route::get('/{inventory}', [InventoryController::class, 'show'])->name('show');
        Route::put('/{inventory}', [InventoryController::class, 'update'])->name('update');
        Route::delete('/{inventory}', [InventoryController::class, 'destroy'])->name('destroy');
        Route::get('/export/pdf', [InventoryController::class, 'exportPdf'])->name('export.pdf');
        Route::get('/export/excel', [InventoryController::class, 'exportExcel'])->name('export.excel');
        Route::get('/export/word', [InventoryController::class, 'exportWord'])->name('export.word');
    });

    Route::prefix('items')->name('items.')->group(function () {
        Route::get('/', [ItemController::class, 'index'])->name('index');
        Route::get('/data', [ItemController::class, 'data'])->name('data');
        Route::post('/', [ItemController::class, 'store'])->name('store');
        Route::get('/{item}', [ItemController::class, 'show'])->name('show');
        Route::put('/{item}', [ItemController::class, 'update'])->name('update');
        Route::delete('/{item}', [ItemController::class, 'destroy'])->name('destroy');
        Route::get('/export/pdf', [ItemController::class, 'exportPdf'])->name('export.pdf');
        Route::get('/export/excel', [ItemController::class, 'exportExcel'])->name('export.excel');
        Route::get('/export/word', [ItemController::class, 'exportWord'])->name('export.word');
    });

    Route::prefix('item-transactions')->name('item-transactions.')->group(function () {
        Route::get('/', [ItemTransactionController::class, 'index'])->name('index');
        Route::get('/data', [ItemTransactionController::class, 'data'])->name('data');
        Route::post('/', [ItemTransactionController::class, 'store'])->name('store');
        Route::get('/{transaction}', [ItemTransactionController::class, 'show'])->name('show');
        Route::delete('/{transaction}', [ItemTransactionController::class, 'destroy'])->name('destroy');
        Route::get('/export/pdf', [ItemTransactionController::class, 'exportPdf'])->name('export.pdf');
        Route::get('/export/excel', [ItemTransactionController::class, 'exportExcel'])->name('export.excel');
        Route::get('/export/word', [ItemTransactionController::class, 'exportWord'])->name('export.word');
    });

    Route::prefix('reports')->name('reports.')->group(function () {
        Route::get('/inventories', [ReportController::class, 'inventories'])->name('inventories');
        Route::get('/items', [ReportController::class, 'items'])->name('items');
        Route::get('/transactions', [ReportController::class, 'transactions'])->name('transactions');
    });
});
```

---

# 19. Struktur Controller

## 19.1 Prinsip Controller

Controller harus dipisahkan menjadi:

1. Method render halaman.
2. Method data JSON untuk DataTables.
3. Method store/update/delete untuk Axios.
4. Method export dokumen.

## 19.2 Contoh InventoryController

Semua proses data wajib menggunakan alur:

```text
Form Request -> DTO -> Service -> Response JSON
```

Controller tidak boleh berisi logika bisnis utama. Controller hanya menerima request, mengubah request menjadi DTO, memanggil service, lalu mengembalikan response JSON.

```php
public function index()
{
    return view('pages.inventories.index');
}

public function data(Request $request)
{
    return response()->json(
        $this->inventoryService->datatable($request)
    );
}

public function store(InventoryRequest $request)
{
    $dto = InventoryDTO::fromRequest($request);

    $data = $this->inventoryService->create($dto);

    return response()->json([
        'message' => 'Data inventaris berhasil ditambahkan.',
        'data' => $data,
    ]);
}

public function show(Inventory $inventory)
{
    return response()->json([
        'data' => $inventory,
    ]);
}

public function update(InventoryRequest $request, Inventory $inventory)
{
    $dto = InventoryDTO::fromRequest($request);

    $data = $this->inventoryService->update($inventory, $dto);

    return response()->json([
        'message' => 'Data inventaris berhasil diperbarui.',
        'data' => $data,
    ]);
}

public function destroy(Inventory $inventory)
{
    $this->inventoryService->delete($inventory);

    return response()->json([
        'message' => 'Data inventaris berhasil dihapus.',
    ]);
}
```

---

# 20. Standar Arsitektur Form Request, DTO, dan Service

## 20.1 Prinsip Utama

Semua transaksi data pada aplikasi SIMANTAB wajib menggunakan pola:

```text
Form Request -> DTO -> Service -> Model/Database -> Response
```

Aturan ini berlaku untuk:

1. Inventaris
2. Barang / ATK
3. Transaksi barang masuk
4. Transaksi barang keluar
5. Laporan
6. Export PDF
7. Export Excel
8. Export Word
9. Manajemen user jika dikembangkan

## 20.2 Fungsi Setiap Layer

### Form Request

Form Request digunakan untuk:

- Validasi input
- Pesan error validasi
- Otorisasi request jika diperlukan
- Membersihkan format data dasar

Form Request tidak boleh berisi logika bisnis stok.

### DTO

DTO digunakan untuk:

- Menampung data request yang sudah valid
- Menyamakan format data sebelum masuk ke service
- Menghindari pengiriman array mentah ke service
- Membuat kode service lebih rapi dan aman

DTO tidak boleh melakukan query database.

### Service

Service digunakan untuk:

- Menjalankan logika bisnis
- Menyimpan data ke database
- Mengupdate stok
- Menghapus data
- Menjalankan database transaction
- Melakukan validasi bisnis lanjutan
- Mengatur proses export laporan

Controller tidak boleh langsung melakukan `Model::create()`, `Model::update()`, atau proses stok secara langsung.

---

# 21. Struktur DTO

Tambahkan folder DTO berikut:

```text
app/
├── DTOs/
│   ├── InventoryDTO.php
│   ├── ItemDTO.php
│   ├── ItemTransactionDTO.php
│   └── ReportFilterDTO.php
```

---

## 21.1 InventoryDTO

File:

```text
app/DTOs/InventoryDTO.php
```

```php
<?php

namespace App\DTOs;

use App\Http\Requests\InventoryRequest;

class InventoryDTO
{
    public function __construct(
        public readonly string $room,
        public readonly string $code,
        public readonly string $name,
        public readonly int $quantity,
        public readonly ?string $description = null,
    ) {
    }

    public static function fromRequest(InventoryRequest $request): self
    {
        $data = $request->validated();

        return new self(
            room: $data['room'],
            code: $data['code'],
            name: $data['name'],
            quantity: (int) $data['quantity'],
            description: $data['description'] ?? null,
        );
    }

    public function toArray(): array
    {
        return [
            'room' => $this->room,
            'code' => $this->code,
            'name' => $this->name,
            'quantity' => $this->quantity,
            'description' => $this->description,
        ];
    }
}
```

---

## 21.2 ItemDTO

File:

```text
app/DTOs/ItemDTO.php
```

```php
<?php

namespace App\DTOs;

use App\Http\Requests\ItemRequest;

class ItemDTO
{
    public function __construct(
        public readonly string $name,
        public readonly string $unit,
        public readonly float $price,
        public readonly int $stock = 0,
        public readonly int $minimumStock = 0,
        public readonly ?string $description = null,
    ) {
    }

    public static function fromRequest(ItemRequest $request): self
    {
        $data = $request->validated();

        return new self(
            name: $data['name'],
            unit: $data['unit'],
            price: (float) $data['price'],
            stock: (int) ($data['stock'] ?? 0),
            minimumStock: (int) ($data['minimum_stock'] ?? 0),
            description: $data['description'] ?? null,
        );
    }

    public function toArray(): array
    {
        return [
            'name' => $this->name,
            'unit' => $this->unit,
            'price' => $this->price,
            'stock' => $this->stock,
            'minimum_stock' => $this->minimumStock,
            'description' => $this->description,
        ];
    }
}
```

---

## 21.3 ItemTransactionDTO

File:

```text
app/DTOs/ItemTransactionDTO.php
```

```php
<?php

namespace App\DTOs;

use App\Http\Requests\ItemTransactionRequest;

class ItemTransactionDTO
{
    public function __construct(
        public readonly string $itemId,
        public readonly string $transactionDate,
        public readonly string $type,
        public readonly int $quantityIn = 0,
        public readonly int $quantityOut = 0,
        public readonly ?string $description = null,
        public readonly ?string $createdBy = null,
    ) {
    }

    public static function fromRequest(ItemTransactionRequest $request): self
    {
        $data = $request->validated();

        return new self(
            itemId: $data['item_id'],
            transactionDate: $data['transaction_date'],
            type: $data['type'],
            quantityIn: (int) ($data['quantity_in'] ?? 0),
            quantityOut: (int) ($data['quantity_out'] ?? 0),
            description: $data['description'] ?? null,
            createdBy: auth()->id(),
        );
    }
}
```

---

## 21.4 ReportFilterDTO

File:

```text
app/DTOs/ReportFilterDTO.php
```

```php
<?php

namespace App\DTOs;

use Illuminate\Http\Request;

class ReportFilterDTO
{
    public function __construct(
        public readonly ?string $dateStart = null,
        public readonly ?string $dateEnd = null,
        public readonly ?string $itemId = null,
        public readonly ?string $type = null,
        public readonly ?string $room = null,
        public readonly ?string $search = null,
    ) {
    }

    public static function fromRequest(Request $request): self
    {
        return new self(
            dateStart: $request->query('date_start'),
            dateEnd: $request->query('date_end'),
            itemId: $request->query('item_id'),
            type: $request->query('type'),
            room: $request->query('room'),
            search: $request->query('search'),
        );
    }
}
```

---

# 22. Contoh Controller Menggunakan DTO

## 22.1 ItemController

```php
public function store(ItemRequest $request)
{
    $dto = ItemDTO::fromRequest($request);

    $data = $this->itemService->create($dto);

    return response()->json([
        'message' => 'Data barang berhasil ditambahkan.',
        'data' => $data,
    ]);
}

public function update(ItemRequest $request, Item $item)
{
    $dto = ItemDTO::fromRequest($request);

    $data = $this->itemService->update($item, $dto);

    return response()->json([
        'message' => 'Data barang berhasil diperbarui.',
        'data' => $data,
    ]);
}
```

---

## 22.2 ItemTransactionController

```php
public function store(ItemTransactionRequest $request)
{
    $dto = ItemTransactionDTO::fromRequest($request);

    $data = $this->itemTransactionService->create($dto);

    return response()->json([
        'message' => 'Transaksi barang berhasil disimpan.',
        'data' => $data,
    ]);
}

public function destroy(ItemTransaction $transaction)
{
    $this->itemTransactionService->delete($transaction);

    return response()->json([
        'message' => 'Transaksi barang berhasil dihapus dan stok telah disesuaikan.',
    ]);
}
```

---

## 22.3 ReportController

```php
public function transactions(Request $request)
{
    $dto = ReportFilterDTO::fromRequest($request);

    $data = $this->reportService->transactions($dto);

    return view('pages.reports.transactions', [
        'data' => $data,
        'filter' => $dto,
    ]);
}
```

---

# 23. Service Layer Menggunakan DTO


# 23. Service Layer Menggunakan DTO

Gunakan service agar controller tetap rapi.

Setiap service yang menerima input dari form wajib menerima DTO, bukan array mentah dari request.

Contoh import yang dibutuhkan:

```php
use App\DTOs\InventoryDTO;
use App\DTOs\ItemDTO;
use App\DTOs\ItemTransactionDTO;
use Illuminate\Support\Facades\DB;
use Illuminate\Validation\ValidationException;
```

## 23.1 InventoryService

```php
class InventoryService
{
    public function datatable(Request $request): array
    {
        $query = Inventory::query();

        if ($request->filled('room')) {
            $query->where('room', $request->room);
        }

        if ($request->filled('search')) {
            $search = $request->search;

            $query->where(function ($q) use ($search) {
                $q->where('room', 'like', "%{$search}%")
                    ->orWhere('code', 'like', "%{$search}%")
                    ->orWhere('name', 'like', "%{$search}%");
            });
        }

        return [
            'data' => $query->latest()->get(),
        ];
    }

    public function create(InventoryDTO $dto): Inventory
    {
        return Inventory::create($dto->toArray());
    }

    public function update(Inventory $inventory, InventoryDTO $dto): Inventory
    {
        $inventory->update($dto->toArray());

        return $inventory;
    }

    public function delete(Inventory $inventory): void
    {
        $inventory->delete();
    }
}
```

## 23.2 ItemService

```php
class ItemService
{
    public function datatable(Request $request): array
    {
        $query = Item::query();

        if ($request->filled('search')) {
            $search = $request->search;

            $query->where(function ($q) use ($search) {
                $q->where('name', 'like', "%{$search}%")
                    ->orWhere('unit', 'like', "%{$search}%");
            });
        }

        return [
            'data' => $query->latest()->get(),
        ];
    }

    public function create(ItemDTO $dto): Item
    {
        return Item::create($dto->toArray());
    }

    public function update(Item $item, ItemDTO $dto): Item
    {
        $item->update($dto->toArray());

        return $item;
    }

    public function delete(Item $item): void
    {
        if ($item->transactions()->exists()) {
            throw ValidationException::withMessages([
                'item' => 'Barang tidak dapat dihapus karena sudah memiliki transaksi.',
            ]);
        }

        $item->delete();
    }
}
```

## 23.3 ItemTransactionService

```php
class ItemTransactionService
{
    public function datatable(Request $request): array
    {
        $query = ItemTransaction::query()
            ->with('item')
            ->latest('transaction_date');

        if ($request->filled('type')) {
            $query->where('type', $request->type);
        }

        if ($request->filled('date_start')) {
            $query->whereDate('transaction_date', '>=', $request->date_start);
        }

        if ($request->filled('date_end')) {
            $query->whereDate('transaction_date', '<=', $request->date_end);
        }

        if ($request->filled('item_id')) {
            $query->where('item_id', $request->item_id);
        }

        return [
            'data' => $query->get(),
        ];
    }

    public function create(ItemTransactionDTO $dto): ItemTransaction
    {
        return DB::transaction(function () use ($dto) {
            $item = Item::query()
                ->lockForUpdate()
                ->findOrFail($dto->itemId);

            $stockBefore = (int) $item->stock;

            if ($dto->type === 'masuk') {
                $quantityIn = $dto->quantityIn;
                $quantityOut = 0;

                if ($quantityIn <= 0) {
                    throw ValidationException::withMessages([
                        'quantity_in' => 'Jumlah barang masuk wajib lebih dari 0.',
                    ]);
                }

                $stockAfter = $stockBefore + $quantityIn;
            } else {
                $quantityIn = 0;
                $quantityOut = $dto->quantityOut;

                if ($quantityOut <= 0) {
                    throw ValidationException::withMessages([
                        'quantity_out' => 'Jumlah barang keluar wajib lebih dari 0.',
                    ]);
                }

                if ($quantityOut > $stockBefore) {
                    throw ValidationException::withMessages([
                        'quantity_out' => 'Jumlah barang keluar melebihi stok tersedia.',
                    ]);
                }

                $stockAfter = $stockBefore - $quantityOut;
            }

            $transaction = ItemTransaction::create([
                'item_id' => $item->id,
                'transaction_date' => $dto->transactionDate,
                'description' => $dto->description,
                'type' => $dto->type,
                'quantity_in' => $quantityIn,
                'quantity_out' => $quantityOut,
                'stock_before' => $stockBefore,
                'stock_after' => $stockAfter,
                'created_by' => $dto->createdBy,
            ]);

            $item->update([
                'stock' => $stockAfter,
            ]);

            return $transaction;
        });
    }

    public function delete(ItemTransaction $transaction): void
    {
        DB::transaction(function () use ($transaction) {
            $item = Item::query()
                ->lockForUpdate()
                ->findOrFail($transaction->item_id);

            if ($transaction->type === 'masuk') {
                $newStock = $item->stock - $transaction->quantity_in;

                if ($newStock < 0) {
                    throw ValidationException::withMessages([
                        'transaction' => 'Transaksi tidak dapat dihapus karena stok akan menjadi minus.',
                    ]);
                }
            } else {
                $newStock = $item->stock + $transaction->quantity_out;
            }

            $item->update([
                'stock' => $newStock,
            ]);

            $transaction->delete();
        });
    }
}
```

---

# 21. Struktur Layout AdminLTE

## 21.1 File Layout Utama

File:

```text
resources/views/layouts/adminlte.blade.php
```

Contoh:

```blade
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>@yield('title', 'SIMANTAB - Fakultas Hukum UNTAG Semarang')</title>

    @vite([
        'resources/css/app.css',
        'resources/js/app.js'
    ])

    @stack('styles')
</head>
<body class="layout-fixed sidebar-expand-lg bg-body-tertiary">
    <div class="app-wrapper">

        @include('layouts.partials.navbar')

        @include('layouts.partials.sidebar')

        <main class="app-main">
            <div class="app-content-header">
                <div class="container-fluid">
                    @yield('content_header')
                </div>
            </div>

            <div class="app-content">
                <div class="container-fluid">
                    @yield('content')
                </div>
            </div>
        </main>

        @include('layouts.partials.footer')

    </div>

    @stack('scripts')
</body>
</html>
```

## 21.2 Partial Layout

Gunakan partial berikut:

```text
resources/views/layouts/partials/navbar.blade.php
resources/views/layouts/partials/sidebar.blade.php
resources/views/layouts/partials/footer.blade.php
```

---

# 22. Navbar AdminLTE

File:

```text
resources/views/layouts/partials/navbar.blade.php
```

```blade
<nav class="app-header navbar navbar-expand bg-body">
    <div class="container-fluid">
        <ul class="navbar-nav">
            <li class="nav-item">
                <a class="nav-link" data-lte-toggle="sidebar" href="#" role="button">
                    <i class="bi bi-list"></i>
                </a>
            </li>

            <li class="nav-item d-none d-md-block">
                <a href="{{ route('dashboard') }}" class="nav-link">
                    SIMANTAB
                </a>
            </li>
        </ul>

        <ul class="navbar-nav ms-auto">
            <li class="nav-item">
                <span class="nav-link">
                    <i class="bi bi-person-circle"></i>
                    {{ auth()->user()->name ?? 'User' }}
                </span>
            </li>
        </ul>
    </div>
</nav>
```

---

# 23. Sidebar AdminLTE

File:

```text
resources/views/layouts/partials/sidebar.blade.php
```

```blade
<aside class="app-sidebar bg-body-secondary shadow" data-bs-theme="dark">
    <div class="sidebar-brand">
        <a href="{{ route('dashboard') }}" class="brand-link">
            <span class="brand-text fw-semibold">SIMANTAB</span>
        </a>
    </div>

    <div class="sidebar-wrapper">
        <nav class="mt-2">
            <ul class="nav sidebar-menu flex-column" data-lte-toggle="treeview" role="menu">

                <li class="nav-item">
                    <a href="{{ route('dashboard') }}"
                       class="nav-link {{ request()->routeIs('dashboard') ? 'active' : '' }}">
                        <i class="nav-icon bi bi-speedometer"></i>
                        <p>Dashboard</p>
                    </a>
                </li>

                <li class="nav-item">
                    <a href="{{ route('inventories.index') }}"
                       class="nav-link {{ request()->routeIs('inventories.*') ? 'active' : '' }}">
                        <i class="nav-icon bi bi-building"></i>
                        <p>Inventaris</p>
                    </a>
                </li>

                <li class="nav-item">
                    <a href="{{ route('items.index') }}"
                       class="nav-link {{ request()->routeIs('items.*') ? 'active' : '' }}">
                        <i class="nav-icon bi bi-box-seam"></i>
                        <p>Barang / ATK</p>
                    </a>
                </li>

                <li class="nav-item">
                    <a href="{{ route('item-transactions.index') }}"
                       class="nav-link {{ request()->routeIs('item-transactions.*') ? 'active' : '' }}">
                        <i class="nav-icon bi bi-arrow-left-right"></i>
                        <p>Transaksi Barang</p>
                    </a>
                </li>

                <li class="nav-item {{ request()->routeIs('reports.*') ? 'menu-open' : '' }}">
                    <a href="#" class="nav-link {{ request()->routeIs('reports.*') ? 'active' : '' }}">
                        <i class="nav-icon bi bi-file-earmark-text"></i>
                        <p>
                            Laporan
                            <i class="nav-arrow bi bi-chevron-right"></i>
                        </p>
                    </a>

                    <ul class="nav nav-treeview">
                        <li class="nav-item">
                            <a href="{{ route('reports.inventories') }}"
                               class="nav-link {{ request()->routeIs('reports.inventories') ? 'active' : '' }}">
                                <i class="nav-icon bi bi-circle"></i>
                                <p>Laporan Inventaris</p>
                            </a>
                        </li>

                        <li class="nav-item">
                            <a href="{{ route('reports.items') }}"
                               class="nav-link {{ request()->routeIs('reports.items') ? 'active' : '' }}">
                                <i class="nav-icon bi bi-circle"></i>
                                <p>Laporan Stok Barang</p>
                            </a>
                        </li>

                        <li class="nav-item">
                            <a href="{{ route('reports.transactions') }}"
                               class="nav-link {{ request()->routeIs('reports.transactions') ? 'active' : '' }}">
                                <i class="nav-icon bi bi-circle"></i>
                                <p>Laporan Transaksi</p>
                            </a>
                        </li>
                    </ul>
                </li>

            </ul>
        </nav>
    </div>
</aside>
```

---

# 24. Footer AdminLTE

File:

```text
resources/views/layouts/partials/footer.blade.php
```

```blade
<footer class="app-footer">
    <div class="float-end d-none d-sm-inline">
        Laravel 13
    </div>

    <strong>SIMANTAB</strong>
    - Sistem Informasi Manajemen Inventaris dan ATK/Barang
    <br>
    <small>Fakultas Hukum Universitas 17 Agustus 1945 Semarang</small>
</footer>
```

---

# 25. Contoh Halaman Inventaris

File:

```text
resources/views/pages/inventories/index.blade.php
```

```blade
@extends('layouts.adminlte')

@section('title', 'Data Inventaris - SIMANTAB')

@section('content_header')
    <div class="row">
        <div class="col-sm-6">
            <h3 class="mb-0">Data Inventaris</h3>
        </div>
        <div class="col-sm-6">
            <ol class="breadcrumb float-sm-end">
                <li class="breadcrumb-item">
                    <a href="{{ route('dashboard') }}">Dashboard</a>
                </li>
                <li class="breadcrumb-item active">Inventaris</li>
            </ol>
        </div>
    </div>
@endsection

@section('content')
    <div class="card">
        <div class="card-header">
            <h3 class="card-title">
                Daftar Inventaris Ruangan
            </h3>

            <div class="card-tools">
                <button type="button" class="btn btn-primary btn-sm" id="btnCreate">
                    <i class="bi bi-plus-circle"></i>
                    Tambah Inventaris
                </button>
            </div>
        </div>

        <div class="card-body">
            <table id="inventoryTable" class="table table-bordered table-striped w-100">
                <thead>
                    <tr>
                        <th>Ruangan</th>
                        <th>Kode</th>
                        <th>Nama</th>
                        <th>Jumlah</th>
                        <th>Keterangan</th>
                        <th width="140">Aksi</th>
                    </tr>
                </thead>
                <tbody></tbody>
            </table>
        </div>
    </div>
@endsection

@push('scripts')
    @vite('resources/js/pages/inventories.js')
@endpush
```

---

# 26. DataTables dan Axios

## 26.1 Prinsip

- Blade hanya untuk render halaman.
- Data dikirim dari backend menggunakan JSON.
- Axios digunakan untuk request data.
- DataTables digunakan untuk render tabel.
- Notiflix digunakan untuk loading, alert, confirm, dan notification.

## 26.2 Contoh JavaScript Inventaris

File:

```text
resources/js/pages/inventories.js
```

```javascript
import axios from 'axios';
import Notiflix from 'notiflix';
import DataTable from 'datatables.net-bs5';

let table;

document.addEventListener('DOMContentLoaded', function () {
    table = $('#inventoryTable').DataTable({
        processing: true,
        serverSide: false,
        ajax: async function (data, callback) {
            try {
                const response = await axios.get('/inventories/data');

                callback({
                    data: response.data.data
                });
            } catch (error) {
                Notiflix.Notify.failure('Gagal memuat data inventaris.');
                callback({ data: [] });
            }
        },
        columns: [
            { data: 'room' },
            { data: 'code' },
            { data: 'name' },
            { data: 'quantity' },
            { data: 'description' },
            {
                data: null,
                orderable: false,
                searchable: false,
                render: function (data) {
                    return `
                        <button class="btn btn-sm btn-warning btn-edit" data-id="${data.id}">
                            Edit
                        </button>
                        <button class="btn btn-sm btn-danger btn-delete" data-id="${data.id}">
                            Hapus
                        </button>
                    `;
                }
            }
        ]
    });
});
```

---

# 27. Notiflix

## 27.1 Loading

```javascript
Notiflix.Loading.standard('Memproses data...');
```

## 27.2 Success

```javascript
Notiflix.Notify.success('Data berhasil disimpan.');
```

## 27.3 Error

```javascript
Notiflix.Notify.failure('Terjadi kesalahan.');
```

## 27.4 Confirm Delete

```javascript
Notiflix.Confirm.show(
    'Konfirmasi Hapus',
    'Apakah Anda yakin ingin menghapus data ini?',
    'Ya, Hapus',
    'Batal',
    async function () {
        try {
            Notiflix.Loading.standard('Menghapus data...');

            await axios.delete(`/inventories/${id}`);

            Notiflix.Notify.success('Data berhasil dihapus.');
            table.ajax.reload();
        } catch (error) {
            Notiflix.Notify.failure('Gagal menghapus data.');
        } finally {
            Notiflix.Loading.remove();
        }
    }
);
```

---

# 28. Standar Response JSON

## 28.1 Response Berhasil

```json
{
    "message": "Data berhasil disimpan.",
    "data": {}
}
```

## 28.2 Response Validasi Gagal

```json
{
    "message": "Validasi gagal.",
    "errors": {
        "name": [
            "Nama barang wajib diisi."
        ]
    }
}
```

## 28.3 Response Error

```json
{
    "message": "Terjadi kesalahan pada server."
}
```

---

# 29. Struktur Folder

```text
app/
├── DTOs/
│   ├── InventoryDTO.php
│   ├── ItemDTO.php
│   ├── ItemTransactionDTO.php
│   └── ReportFilterDTO.php
├── Http/
│   ├── Controllers/
│   │   ├── DashboardController.php
│   │   ├── InventoryController.php
│   │   ├── ItemController.php
│   │   ├── ItemTransactionController.php
│   │   └── ReportController.php
│   ├── Requests/
│   │   ├── InventoryRequest.php
│   │   ├── ItemRequest.php
│   │   └── ItemTransactionRequest.php
├── Models/
│   ├── Inventory.php
│   ├── Item.php
│   └── ItemTransaction.php
├── Services/
│   ├── InventoryService.php
│   ├── ItemService.php
│   └── ItemTransactionService.php
├── Exports/
│   ├── InventoryExport.php
│   ├── ItemExport.php
│   └── ItemTransactionExport.php

resources/
├── views/
│   ├── layouts/
│   │   ├── adminlte.blade.php
│   │   └── partials/
│   │       ├── navbar.blade.php
│   │       ├── sidebar.blade.php
│   │       └── footer.blade.php
│   ├── pages/
│   │   ├── dashboard/
│   │   │   └── index.blade.php
│   │   ├── inventories/
│   │   │   └── index.blade.php
│   │   ├── items/
│   │   │   └── index.blade.php
│   │   ├── item-transactions/
│   │   │   └── index.blade.php
│   │   └── reports/
│   │       ├── inventories.blade.php
│   │       ├── items.blade.php
│   │       └── transactions.blade.php

resources/js/
├── app.js
├── pages/
│   ├── dashboard.js
│   ├── inventories.js
│   ├── items.js
│   ├── item-transactions.js
│   └── reports.js

resources/css/
├── app.css
```

---

# 30. Menu Sidebar

Menu sidebar aplikasi:

1. Dashboard
2. Inventaris
3. Barang / ATK
4. Transaksi Barang
5. Laporan
   - Laporan Inventaris
   - Laporan Stok Barang
   - Laporan Transaksi
6. User Management
7. Logout

---

# 31. Halaman Login

Judul halaman login:

```text
SIMANTAB
Sistem Informasi Manajemen Inventaris dan ATK/Barang
Fakultas Hukum UNTAG Semarang
```

Footer login:

```text
© Fakultas Hukum Universitas 17 Agustus 1945 Semarang
```

---

# 32. Aturan Bisnis

1. Barang keluar tidak boleh melebihi stok tersedia.
2. Barang masuk wajib menambah stok.
3. Barang keluar wajib mengurangi stok.
4. Setiap transaksi wajib menyimpan stok sebelum dan stok sesudah.
5. Transaksi tidak boleh dibuat tanpa memilih barang.
6. Transaksi tidak boleh dibuat tanpa tanggal.
7. Transaksi barang keluar wajib mencatat unit atau orang yang mengambil.
8. Barang yang sudah memiliki transaksi tidak boleh dihapus sembarangan.
9. Penghapusan transaksi wajib menyesuaikan stok kembali.
10. Laporan harus bisa difilter berdasarkan periode tanggal.
11. Semua proses simpan, edit, hapus menggunakan Axios.
12. Semua alert, confirm, loading, dan notifikasi menggunakan Notiflix.
13. Semua tabel menggunakan DataTables.
14. Semua halaman menggunakan layout AdminLTE.
15. Semua input data wajib divalidasi melalui Form Request.
16. Semua data request wajib dikirim ke Service melalui DTO.
17. Semua logika bisnis wajib berada di Service.
18. Controller tidak boleh langsung mengakses model untuk proses create/update transaksi utama.

---

# 33. Format Berita Acara Barang Keluar

Format Word/PDF untuk barang keluar:

```text
BERITA ACARA PENGAMBILAN BARANG

Pada hari ini, [hari], tanggal [tanggal], telah dilakukan pengambilan barang sebagai berikut:

Nama Barang : [nama_barang]
Satuan      : [satuan]
Jumlah      : [jumlah_keluar]
Harga       : [harga]
Tanggal     : [tanggal_transaksi]
Diambil Oleh/Unit : [description]

Barang tersebut dikeluarkan dari stok SIMANTAB Fakultas Hukum Universitas 17 Agustus 1945 Semarang.

Semarang, [tanggal]

Petugas,                         Pengambil,


(________________)               (________________)
```

---

# 34. Format Kartu Stok Barang

Kolom kartu stok:

| No | Tanggal | Keterangan | Masuk | Keluar | Saldo |
|---|---|---|---|---|---|

Kartu stok diambil dari tabel `item_transactions`.

---

# 35. Prioritas Pengerjaan

Urutan pengerjaan aplikasi:

1. Setup Laravel 13.
2. Setup authentication.
3. Install AdminLTE.
4. Install Bootstrap Icons.
5. Install Axios.
6. Install DataTables.
7. Install Notiflix.
8. Install DomPDF.
9. Install Maatwebsite Excel.
10. Install PHPWord.
11. Buat migration.
12. Buat model.
13. Buat Form Request validation.
14. Buat DTO.
15. Buat service.
16. Buat controller.
17. Buat route.
18. Buat layout AdminLTE.
19. Buat partial navbar.
20. Buat partial sidebar.
21. Buat partial footer.
22. Buat dashboard.
23. Buat halaman inventaris.
24. Buat halaman barang/ATK.
25. Buat halaman transaksi barang.
26. Integrasi DataTables.
27. Integrasi Axios.
28. Integrasi Notiflix.
29. Buat laporan inventaris.
30. Buat laporan stok barang.
31. Buat laporan transaksi.
32. Buat export PDF.
33. Buat export Excel.
34. Buat export Word.
35. Testing Form Request.
36. Testing DTO.
37. Testing service.
38. Testing validasi stok.
39. Testing transaksi masuk.
40. Testing transaksi keluar.
41. Testing laporan.
42. Testing export dokumen.

---

# 36. Output Akhir yang Diharapkan

Aplikasi akhir harus memiliki:

- Login pengguna
- Dashboard AdminLTE
- CRUD inventaris ruangan
- CRUD barang/ATK
- Transaksi barang masuk
- Transaksi barang keluar
- Stok otomatis
- Validasi stok tidak boleh minus
- Laporan inventaris
- Laporan stok barang
- Laporan transaksi barang
- Export PDF
- Export Excel
- Export Word
- DataTables
- Axios
- Notiflix
- AdminLTE layout
- Responsive UI
- Struktur kode rapi menggunakan Form Request, DTO, dan Service Layer
- Form Request untuk validasi
- DTO untuk transfer data antar layer
- Service untuk logika bisnis
- Database transaction untuk transaksi stok

---

# 37. Catatan Penamaan Database

Gunakan nama kolom bahasa Inggris agar kode lebih rapi.

| Label Tampilan | Nama Kolom Database |
|---|---|
| Ruangan | room |
| Kode | code |
| Nama | name |
| Jumlah | quantity |
| Keterangan | description |
| Nama Barang | name |
| Satuan | unit |
| Harga | price |
| Stok | stock |
| Stok Minimum | minimum_stock |
| Tanggal | transaction_date |
| Jenis Transaksi | type |
| Masuk | quantity_in |
| Keluar | quantity_out |
| Stok Sebelum | stock_before |
| Stok Sesudah | stock_after |
| Dibuat Oleh | created_by |

---

# 38. Kesimpulan

SIMANTAB adalah sistem informasi manajemen inventaris dan ATK/barang milik Fakultas Hukum Universitas 17 Agustus 1945 Semarang.

Aplikasi ini dirancang untuk mempermudah pencatatan inventaris ruangan, pengelolaan barang/ATK, transaksi barang masuk, transaksi barang keluar, monitoring stok, serta penyusunan laporan resmi dalam bentuk PDF, Excel, dan Word.

Aplikasi menggunakan Laravel 13, AdminLTE, DataTables, Axios, Notiflix, Form Request, DTO, dan Service Layer agar kode lebih rapi, aman, mudah dirawat, dan siap dikembangkan lebih lanjut.
