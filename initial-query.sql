--SELECT * FROM pragma_version();

-- ============================================================================
-- Install and load some extensions for DuckDB
-- ============================================================================

INSTALL spatial;
LOAD spatial;
--SELECT * FROM ST_Drivers();

INSTALL eeagrid FROM community;
LOAD eeagrid;
--SELECT EEA_GridNum2CoordX(23090257455218688) AS X, EEA_GridNum2CoordY(23090257455218688) AS Y;

INSTALL eurostat FROM community;
LOAD eurostat;
--SELECT * FROM EUROSTAT_Endpoints();
--SELECT * FROM EUROSTAT_Dataflows();
--SELECT * FROM EUROSTAT_DataStructure('ESTAT', 'DEMO_R_D2JAN');
--SELECT * FROM EUROSTAT_Read('ESTAT', 'DEMO_R_D2JAN') WHERE geo = 'ES';

FORCE INSTALL azure FROM 'https://ahuarte47.github.io/duckdb-wasm-testapp/extensions';
--FORCE INSTALL azure FROM 'http://localhost:8000/duckdb-exts/duckdb-azure/build/wasm_eh/repository';
LOAD azure;
--SELECT * FROM read_parquet('abfss://mydata@mystorage.blob.core.windows.net/test/taxi/taxi_2019_05.parquet')
--SELECT * FROM read_parquet('abfss://mydata@mystorage.blob.core.windows.net/test/taxi/taxi_*.parquet')

SELECT * FROM duckdb_extensions();

-- ============================================================================
-- Queries for testing data sources and extensions
-- ============================================================================

/*
SELECT
    *
FROM
    read_parquet('https://blobs.duckdb.org/data/taxi_2019_04.parquet')
LIMIT 10000
;
*/

/*
SELECT
	*,
    ST_Point(geo_lng, geo_lat) AS geometry
FROM
    read_csv('https://blobs.duckdb.org/nl-railway/stations-2023-09.csv')
;
*/

