SET LINESIZE 150
SET TAB OFF

COLUMN name       FORMAT A30
COLUMN total_gb   FORMAT 999999999990.000
COLUMN free_gb    FORMAT 999999999990.000
COLUMN redundancy FORMAT A10

SELECT dg.name,
       dg.total_mb / 1024 AS total_gb,
       dg.free_mb / 1024 AS free_gb,
       d.redundancy
FROM   v$asm_diskgroup dg
JOIN   v$asm_disk d
       ON dg.group_number = d.group_number;
