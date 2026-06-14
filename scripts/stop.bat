REM =========================================================
REM STOP POSTGRESQL SERVICE
REM Stops the local PostgreSQL cluster used by this project.
REM =========================================================

@echo off
cd /d "C:\Program Files\PostgreSQL\17\bin"
pg_ctl stop -D "C:\PostgreSQL\data"
pause