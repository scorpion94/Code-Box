/*
    overview.sql - Überblick über die verbundene Oracle-Datenbank

    Zeigt Datenbankstatus, Logging, Zeichensätze, Local Undo und
    Block Change Tracking. Listet außerdem installierte Komponenten,
    die SQL-Patchhistorie, die Zeitzonendatei, abweichende
    Initialisierungsparameter und die Oracle-Version auf.

    In SQL*Plus mit der Zieldatenbank verbinden und aus dem
    Repository-Hauptverzeichnis @oracle/database/overview.sql ausführen.
    Das Konto benötigt Lesezugriff auf die abgefragten Views.
*/

SET SQLPROMPT " "
SET SQLNUMBER OFF
SET ECHO OFF
SET TERMOUT ON
SET FEEDBACK OFF
SET HEADING ON
SET PAUSE OFF
SET SQLTERMINATOR ON
SET LINESIZE 170
SET PAGESIZE 1000
SET TAB OFF
SET TRIMOUT ON
SET TRIMSPOOL ON
SET WRAP ON
SET RECSEP OFF

PROMPT
PROMPT === Datenbankstatus ===

COLUMN dbid           FORMAT 9999999999
COLUMN db_name        FORMAT A9 HEADING 'NAME'
COLUMN created        FORMAT A16
COLUMN resetlogs_time FORMAT A16
COLUMN open_mode      FORMAT A20
COLUMN db_role        FORMAT A18
COLUMN log_mode       FORMAT A12
COLUMN flashback_on   FORMAT A18

SELECT dbid,
       name AS db_name,
       TO_CHAR(created, 'DD.MM.YYYY HH24:MI') AS created,
       TO_CHAR(resetlogs_time, 'DD.MM.YYYY HH24:MI') AS resetlogs_time,
       open_mode,
       database_role AS db_role,
       log_mode,
       flashback_on
FROM   v$database;

PROMPT
PROMPT === Force Logging, Zeichensaetze und Local Undo ===

COLUMN force_logging         FORMAT A39
COLUMN nls_characterset      FORMAT A20
COLUMN nls_nchar_characterset FORMAT A22
COLUMN local_undo            FORMAT A10

SELECT d.force_logging,
       cs.value AS nls_characterset,
       ncs.value AS nls_nchar_characterset,
       NVL(lu.property_value, 'unknown') AS local_undo
FROM   v$database d
JOIN   nls_database_parameters cs
       ON cs.parameter = 'NLS_CHARACTERSET'
JOIN   nls_database_parameters ncs
       ON ncs.parameter = 'NLS_NCHAR_CHARACTERSET'
LEFT JOIN database_properties lu
       ON lu.property_name = 'LOCAL_UNDO_ENABLED';

PROMPT
PROMPT === Block Change Tracking ===

COLUMN block_change_tracking FORMAT A21

SELECT status AS block_change_tracking
FROM   v$block_change_tracking;

PROMPT
PROMPT === Installierte Datenbankkomponenten ===

COLUMN comp_name FORMAT A60 WORD_WRAPPED
COLUMN version   FORMAT A30
COLUMN status    FORMAT A11
COLUMN modified  FORMAT A20

SELECT comp_name,
       version,
       status,
       modified
FROM   dba_registry
ORDER BY comp_name;

PROMPT
PROMPT === SQL-Patchhistorie ===

COLUMN patch_id    FORMAT 9999999999
COLUMN patch_uid   FORMAT 9999999999
COLUMN action      FORMAT A8
COLUMN patch_time  FORMAT A16
COLUMN description FORMAT A100 WORD_WRAPPED

SET FEEDBACK ON
SELECT p.patch_id,
       p.patch_uid,
       p.action,
       p.status,
       TO_CHAR(p.action_time, 'DD.MM.YYYY HH24:MI') AS patch_time,
       p.description
FROM   dba_registry_sqlpatch p
ORDER BY p.action_time;
SET FEEDBACK OFF

PROMPT
PROMPT === Zeitzonendatei ===

COLUMN filename   FORMAT A25 HEADING 'TIMEZONE FILE'
COLUMN tz_version FORMAT 999999 HEADING 'VERSION'

SELECT filename,
       version AS tz_version
FROM   v$timezone_file;

PROMPT
PROMPT === Initialisierungsparameter mit ISDEFAULT ungleich TRUE ===

COLUMN inst_id     FORMAT 9999 HEADING 'INST'
COLUMN param_name  FORMAT A60 HEADING 'NAME'
COLUMN param_value FORMAT A100 HEADING 'VALUE'

SELECT p.inst_id,
       p.name AS param_name,
       p.value AS param_value
FROM   gv$parameter p
WHERE  p.isdefault <> 'TRUE'
ORDER BY p.name, p.inst_id;

PROMPT
PROMPT === Oracle-Version ===

COLUMN banner_full FORMAT A100 WORD_WRAPPED

SELECT banner_full
FROM   v$version;

PROMPT
SET SQLNUMBER ON
SET SQLPROMPT "SQL> "
