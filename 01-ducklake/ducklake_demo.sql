-- Catatan query praktikum DuckLake (Pertemuan 10)

INSTALL ducklake;

ATTACH 'ducklake:my_ducklake.ducklake' AS my_ducklake (AUTOMATIC_MIGRATION);
USE my_ducklake;

-- di modul pakai nl_train_stations.csv tapi saat dicoba 404, di blobs.duckdb.org adanya nl_stations.csv
CREATE TABLE nl_train_stations AS
    FROM 'https://blobs.duckdb.org/nl_stations.csv';

FROM glob('my_ducklake.ducklake.files/**/*');
FROM 'my_ducklake.ducklake.files/**/*.parquet' LIMIT 10;

UPDATE nl_train_stations
    SET name_long = 'Johan Cruijff ArenA'
    WHERE code = 'ASB';

SELECT name_long
    FROM nl_train_stations
    WHERE code = 'ASB';

FROM my_ducklake.snapshots();

-- cek time travel versi 1 dan 2
SELECT name_long
    FROM nl_train_stations AT (VERSION => 1)
    WHERE code = 'ASB';

SELECT name_long
    FROM nl_train_stations AT (VERSION => 2)
    WHERE code = 'ASB';

USE memory;
DETACH my_ducklake;
