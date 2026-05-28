@echo off
cd /d "C:\Program Files\PostgreSQL\17\bin"
pg_ctl start -D "C:\PostgreSQL\data" -l "C:\PostgreSQL\postgresql.log"
pause