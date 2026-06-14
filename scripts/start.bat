REM =========================================================
REM START POSTGRESQL SERVICE
REM Starts the local PostgreSQL cluster used by this project.
REM =========================================================

@echo off
cd /d "C:\Program Files\PostgreSQL\17\bin"
pg_ctl start -D "C:\PostgreSQL\data" -l "C:\PostgreSQL\postgresql.log"
pause