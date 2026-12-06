<div align="center">

# 🏛️ Eksplorasi Lingkungan Terbuka Data Lakehouse

**Praktikum Pertemuan 10 — Arsitektur Open Data Lakehouse dengan DuckLake, Apache Parquet & SeaweedFS S3**

> **Dedy Saputra (267110001)** · Mata Kuliah: **Data Lakehouse (MTI – UTDI)** · Dosen: **Dr. Bambang Purnomosidi D. P.**

[![Python](https://img.shields.io/badge/Python-3776AB?style=for-the-badge&logo=python&logoColor=white)](https://www.python.org/)
[![DuckDB](https://img.shields.io/badge/DuckDB-DuckLake-FFF000?style=for-the-badge&logo=duckdb&logoColor=black)](https://duckdb.org/)
[![Apache Parquet](https://img.shields.io/badge/Apache_Parquet-50ABF1?style=for-the-badge&logo=apacheparquet&logoColor=white)](https://parquet.apache.org/)
[![PyArrow](https://img.shields.io/badge/PyArrow-25.0-0A66C2?style=for-the-badge)](https://arrow.apache.org/docs/python/)
[![SeaweedFS S3](https://img.shields.io/badge/SeaweedFS-S3_Compatible-2E8B57?style=for-the-badge)](https://github.com/seaweedfs/seaweedfs)

</div>

---

## Ringkasan

Repositori ini mendokumentasikan implementasi tiga komponen fundamental pada ekosistem **Open Data Lakehouse**:

1. **Lakehouse Metadata & Time Travel (`01-ducklake`)** — Manajemen tabel transaksi, *snapshot*, dan *time travel* menggunakan ekstensi **DuckLake** di atas **DuckDB**.
2. **Columnar Storage Format (`02-parquet-python`)** — Penulisan dan pembacaan file **Apache Parquet** menggunakan **PyArrow** dan **Pandas** di Python.
3. **S3-Compatible Object Storage (`03-seaweedfs-s3`)** — Penyimpanan objek terdistribusi lokal menggunakan **SeaweedFS (`weed mini`)** serta otomasi unggah dan *listing* objek via **`boto3`**.

---

## Arsitektur & Alur Pipeline

```mermaid
flowchart LR
    subgraph M1["01-ducklake · Table Format & Time Travel"]
        CSV["nl_stations.csv\n(blobs.duckdb.org)"] --> DUCK["DuckDB + Ekstensi DuckLake\n(ducklake_demo.sql)"]
        DUCK --> SNAP["Snapshots & Time Travel\n(ducklake_output.txt)"]
    end

    subgraph M2["02-parquet-python · Columnar Storage"]
        PYW["write.py\n(PyArrow + Pandas)"] --> PQ[("data-01.parquet\ndata-02.parquet")]
        PQ --> PYR["read.py\n(DataFrame Reader)"]
    end

    subgraph M3["03-seaweedfs-s3 · Object Storage (S3)"]
        RES["resources/\n(CSV, JSON, ORC, Parquet)"] --> UP["upload-sample-data.py\n(boto3)"]
        UP --> SW[("SeaweedFS S3\nhttp://localhost:8333\nBucket: my-bucket")]
        SW --> LS["list-in-bucket.py\n(list_objects_v2 Paginator)"]
    end
```

---

## Struktur Proyek

```text
data-lakehouse-pertemuan-10/
├── 01-ducklake/
│   ├── ducklake_demo.sql         # Skrip SQL DuckDB/DuckLake (attach, load CSV, update, snapshots, time travel)
│   └── ducklake_output.txt       # Log output eksekusi pada DuckDB CLI
├── 02-parquet-python/
│   ├── data-01.parquet           # Sampel file Parquet hasil write.py
│   ├── data-02.parquet           # Sampel file Parquet tambahan
│   ├── parquet_output.txt        # Log hasil pengujian di terminal
│   ├── read.py                   # Pembacaan file .parquet kembali menjadi Pandas DataFrame
│   ├── requirements.txt          # Dependensi Python (pyarrow, pandas, numpy, dll.)
│   └── write.py                  # Pembuatan file .parquet dengan PyArrow & Pandas
├── 03-seaweedfs-s3/
│   ├── resources/                # Sampel dataset (employees.json, nl_stations.csv, people.json, users.orc, users.parquet)
│   ├── list-in-bucket.py         # Skrip boto3 untuk listing bucket dan objek di my-bucket
│   ├── requirements.txt          # Dependensi Python (boto3, dll.)
│   ├── seaweedfs_output.txt      # Log output terminal setelah upload dan listing bucket
│   └── upload-sample-data.py     # Skrip boto3 untuk membuat bucket my-bucket & upload seluruh resources/
├── .gitignore
└── README.md
```

---

## Prasyarat & Cara Menjalankan

### Prasyarat Umum
- **DuckDB CLI** (dengan dukungan ekstensi `ducklake`)
- **Python 3.10+** dan package manager **`uv`**
- **SeaweedFS** (`weed` binary) untuk modul S3 Object Storage lokal

### 1. Modul DuckLake (`01-ducklake/`)

> **Catatan Dataset:** URL asal pada modul (`nl_train_stations.csv`) menghasilkan *404 Not Found* saat pengujian, sehingga diganti menggunakan `https://blobs.duckdb.org/nl_stations.csv` dengan isi data yang sama.

```bash
cd 01-ducklake
duckdb -echo < ducklake_demo.sql
```

### 2. Modul Apache Parquet dengan Python (`02-parquet-python/`)

```bash
cd 02-parquet-python
uv venv
uv pip install -r requirements.txt
# Aktifkan virtual environment (.venv), lalu jalankan:
python write.py data-01.parquet
python read.py data-01.parquet
```

### 3. Modul SeaweedFS S3 Object Storage (`03-seaweedfs-s3/`)

#### Langkah A — Jalankan Server SeaweedFS S3 Lokal
```bash
cd 03-seaweedfs-s3
mkdir data
AWS_ACCESS_KEY_ID=admin AWS_SECRET_ACCESS_KEY=secret S3_BUCKET=my-bucket weed mini -dir=./data
```

#### Langkah B — Unggah & Daftar Objek via `boto3` (Terminal Terpisah)
```bash
cd 03-seaweedfs-s3
uv venv
uv pip install -r requirements.txt
# Aktifkan virtual environment (.venv), lalu jalankan:
python upload-sample-data.py
python list-in-bucket.py
```

#### Konfigurasi & Variabel Lingkungan S3 (`03-seaweedfs-s3`)

| Variabel / Konstanta | Nilai di Skrip / CLI | Keterangan |
| :--- | :--- | :--- |
| `AWS_ACCESS_KEY_ID` / `ACCESS_KEY` | `admin` | Access key default untuk `weed mini` dan klien `boto3` |
| `AWS_SECRET_ACCESS_KEY` / `SECRET_KEY` | `secret` | Secret key default untuk `weed mini` dan klien `boto3` |
| `S3_BUCKET` / `bucket_name` | `my-bucket` | Nama bucket S3 target untuk `upload-sample-data.py` & `list-in-bucket.py` |
| `ENDPOINT_URL` | `http://localhost:8333` | Port endpoint S3 lokal default dari SeaweedFS |
