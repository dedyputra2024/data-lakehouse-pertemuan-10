# Tugas Pertemuan 10 - Lingkungan Terbuka pada Data Lakehouse

Nama: Dedy Saputra (267110001)  
Mata Kuliah: Data Lakehouse (MTI - UTDI)  
Dosen: Dr. Bambang Purnomosidi D. P.

Repo ini berisi hasil pengerjaan modul praktikum pertemuan 10 (DuckLake, Apache Parquet dengan Python, dan SeaweedFS S3).

## Isi Folder

- `01-ducklake/`
  - `ducklake_demo.sql`: kumpulan perintah DuckDB/DuckLake (install ekstensi, attach database, load CSV, cek file parquet, update data, cek snapshots, dan time travel).
  - `ducklake_output.txt`: hasil output eksekusi di DuckDB CLI.
  - Catatan: URL di modul (`nl_train_stations.csv`) saat dicoba ternyata 404 Not Found, jadi diganti ke `https://blobs.duckdb.org/nl_stations.csv` yang isi datanya sama.

- `02-parquet-python/`
  - `write.py` & `read.py`: script Python menggunakan `pyarrow` dan `pandas` (environment pakai `uv`) untuk bikin file `.parquet` (`data-01.parquet`, `data-02.parquet`) dan membacanya kembali sebagai DataFrame.
  - `requirements.txt`: daftar library di virtual environment.
  - `parquet_output.txt`: log hasil test di terminal.

- `03-seaweedfs-s3/`
  - `resources/`: sampel file untuk di-upload ke bucket (`employees.json`, `nl_stations.csv`, `people.json`, `users.orc`, `users.parquet`).
  - `upload-sample-data.py`: script bantu untuk upload isi folder `resources/` ke bucket `my-bucket` di SeaweedFS lokal (`http://localhost:8333`).
  - `list-in-bucket.py`: script `boto3` untuk list bucket dan isi object di `my-bucket`.
  - `seaweedfs_output.txt`: hasil terminal setelah upload dan listing bucket.

## Cara Menjalankan Singkat

### 1. DuckLake
```bash
cd 01-ducklake
duckdb -echo < ducklake_demo.sql
```

### 2. Parquet (Python)
```bash
cd 02-parquet-python
uv venv
uv pip install -r requirements.txt
# aktifkan .venv lalu jalankan:
python write.py data-01.parquet
python read.py data-01.parquet
```

### 3. SeaweedFS S3
Jalankan SeaweedFS lokal dulu:
```bash
cd 03-seaweedfs-s3
mkdir data
AWS_ACCESS_KEY_ID=admin AWS_SECRET_ACCESS_KEY=secret S3_BUCKET=my-bucket weed mini -dir=./data
```
Lalu di terminal lain jalankan script Python-nya:
```bash
cd 03-seaweedfs-s3
uv venv
uv pip install -r requirements.txt
python upload-sample-data.py
python list-in-bucket.py
```
