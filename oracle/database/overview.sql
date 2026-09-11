set echo off
set feedback off
set verify off
set pages 100
set lines 120

column name format a8
column flashb format a6
column db_role format a18
column created format a14
column RESETLOGS_TIME format a14
column open_mode format a12
column lmode format a6
column force_logging format a13
column NLS_CHARACTERSET format a16
column NLS_NCHAR_CHARACTERSET format a22
column local_undo format a10
column Block_change_tracking format a21
column host_name format a28
column "in" format 99
column iname format a10
column STARTUP_TIME format a15
column instance format a8
column tid format 99
column enabled format a10
column groups format 99
column comp_name format a43
column modified format a20
column PATCH_ID format 99999999
column PATCH_UID format 99999999
column DESCRIPTION format a80
column applied format a9
column bundle format a5
column zeit format a14
column ACTION format a10
column NAMESPACE format a10
column comments format a50
column zeitpunkt format a20
column CPU_COUNT format 999
column Cores format 99
column Sockets format 99
column DB_NAME format a9
column "Id" format 99
column start_time format a17
column filename format a25
col "RSL scheme 1" format 9,999,999,999,999,999
col "current value" format 9,999,999,999,999,999

select dbid,name,to_char(created, 'dd.mm.yy HH24:mi') created,to_char(RESETLOGS_TIME, 'dd.mm.yy HH24:mi') RESETLOGS_TIME,OPEN_MODE,DATABASE_ROLE db_role,log_mode,FLASHBACK_ON flashb from v$database;

select vd.force_logging
  ,nls1.value NLS_CHARACTERSET
  ,nls2.value NLS_NCHAR_CHARACTERSET
  ,nvl(lu.property_value, 'unknown') local_undo
from v$database vd
join nls_database_parameters nls1 on nls1.parameter = 'NLS_CHARACTERSET'
join nls_database_parameters nls2 on nls2.parameter = 'NLS_NCHAR_CHARACTERSET'
left outer join database_properties lu on lu.property_name = 'LOCAL_UNDO_ENABLED';

select status Block_change_tracking from V$BLOCK_CHANGE_TRACKING;

column status format a13
column NAME format a40
column DBID format 999999999999

select NAME
  ,DBID
  ,OPEN_MODE
  ,restricted
  ,RECOVERY_STATUS RECOVERY
  ,sum(total_size)/1024/1024 ts_MB
from v$pdbs
group by grouping sets((name, dbid, open_mode, restricted, RECOVERY_STATUS)
  ,()
  )
order by 1;

set lines 150
column status format a8

select INSTANCE_NUMBER "in",INSTANCE_NAME iname,HOST_NAME,VERSION,to_char(STARTUP_TIME, 'dd.mm.yy HH24:mi') STARTUP_TIME,STATUS,LOGINS from gv$instance;

set lines 120

set lines 125
column status format a10

SELECT INSTANCE,THREAD# tid,STATUS,ENABLED,GROUPS,to_char(OPEN_TIME, 'dd.mm.yy hh24:mi:ss') OPEN_TIME,to_char(CHECKPOINT_TIME, 'dd.mm.yy hh24:mi:ss') CHECKPOINT_TIME,to_char(LAST_REDO_TIME, 'dd.mm.yy hh24:mi:ss') LAST_REDO_TIME FROM GV$THREAD order by 1,2,3;

set lines 120
column status format a7
column version format a14

select comp_name,version,status,modified from DBA_REGISTRY order by comp_name;

set lines 145
column status format a8
column VERSION format a9
column ACTION format a8

PROMPT
PROMPT sqlpatch information (Short Summary)

select PATCH_ID,PATCH_UID,ACTION,STATUS,substr(ACTION_TIME,1,9) applied,DESCRIPTION from dba_registry_sqlpatch order by action_time;

set lines 120
column ACTION format a10
column VERSION format a22

select to_char(ACTION_TIME, 'dd.mm.yy HH24:MI') zeit,ACTION,VERSION,comments from DBA_REGISTRY_HISTORY order by action_time;

prompt
PROMPT CPU-Statistik

set lines 80
column dbid format 9999999999
column VERSION format a17

select dbid
  ,to_char(TIMESTAMP, 'dd.mm.yy HH24:mi:ss') zeitpunkt
--      ,VERSION
  ,CPU_COUNT
  ,CPU_CORE_COUNT Cores
  ,CPU_SOCKET_COUNT Sockets
from DBA_CPU_USAGE_STATISTICS
order by TIMESTAMP;

set lines 120
column HOST_NAME format a25
column VERSION format a12
column INAME format a9

select DB_NAME
  ,INSTANCE_NAME iname
  ,HOST_NAME
  ,to_char(STARTUP_TIME, 'dd.mm.yy HH24:mi:ss') start_time
  ,VERSION
  ,DBID
  ,INSTANCE_NUMBER "Id"
from (
  select *
  from DBA_HIST_DATABASE_INSTANCE
  order by STARTUP_TIME desc
)
where rownum < 11
order by STARTUP_TIME;

set feedback on

select current_scn "SCN current value",
  ((((to_number(to_char(sysdate,'YYYY'))-1988)*12*31*24*60*60) +
  ((to_number(to_char(sysdate,'MM'))-1)*31*24*60*60) +
  (((to_number(to_char(sysdate,'DD'))-1))*24*60*60) +
  (to_number(to_char(sysdate,'HH24'))*60*60) +
  (to_number(to_char(sysdate,'MI'))*60) +
  (to_number(to_char(sysdate,'SS')))) * (16*1024)) "RSL scheme 1",
  round(current_scn /((((to_number(to_char(sysdate,'YYYY'))-1988)*12*31*24*60*60) +
  ((to_number(to_char(sysdate,'MM'))-1)*31*24*60*60) +
  (((to_number(to_char(sysdate,'DD'))-1))*24*60*60) +
  (to_number(to_char(sysdate,'HH24'))*60*60) +
  (to_number(to_char(sysdate,'MI'))*60) +
  (to_number(to_char(sysdate,'SS')))) * (16*1024))*100,5) "% to RSL scheme 1"
from v$database;

column version format 999

select filename "TIMEZONE File", version from V$TIMEZONE_FILE;
