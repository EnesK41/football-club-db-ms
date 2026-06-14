-- =========================================================
-- Professional Football Club Management System
-- 06_roles_privileges.sql
-- =========================================================

-- =========================================================
-- CLEANUP
-- These DROP commands make the file re-runnable.
-- =========================================================

REVOKE CONNECT ON DATABASE football_club_db FROM club_admin, coach_user, medical_user, ticket_user, report_user;
REVOKE USAGE ON SCHEMA public FROM club_admin, coach_user, medical_user, ticket_user, report_user;

DROP OWNED BY club_admin;
DROP OWNED BY coach_user;
DROP OWNED BY medical_user;
DROP OWNED BY ticket_user;
DROP OWNED BY report_user;

DROP ROLE IF EXISTS club_admin;
DROP ROLE IF EXISTS coach_user;
DROP ROLE IF EXISTS medical_user;
DROP ROLE IF EXISTS ticket_user;
DROP ROLE IF EXISTS report_user;


-- =========================================================
-- CREATE ROLES
-- =========================================================

CREATE ROLE club_admin;
CREATE ROLE coach_user;
CREATE ROLE medical_user;
CREATE ROLE ticket_user;
CREATE ROLE report_user;


-- =========================================================
-- GENERAL DATABASE ACCESS
-- Allow roles to connect to the database and use the public schema.
-- =========================================================

GRANT CONNECT ON DATABASE football_club_db TO club_admin;
GRANT CONNECT ON DATABASE football_club_db TO coach_user;
GRANT CONNECT ON DATABASE football_club_db TO medical_user;
GRANT CONNECT ON DATABASE football_club_db TO ticket_user;
GRANT CONNECT ON DATABASE football_club_db TO report_user;

GRANT USAGE ON SCHEMA public TO club_admin;
GRANT USAGE ON SCHEMA public TO coach_user;
GRANT USAGE ON SCHEMA public TO medical_user;
GRANT USAGE ON SCHEMA public TO ticket_user;
GRANT USAGE ON SCHEMA public TO report_user;


-- =========================================================
-- CLUB ADMIN
-- Full access to all tables, views, and sequences.
-- =========================================================

GRANT SELECT, INSERT, UPDATE, DELETE
ON ALL TABLES IN SCHEMA public
TO club_admin;

GRANT USAGE, SELECT
ON ALL SEQUENCES IN SCHEMA public
TO club_admin;


-- =========================================================
-- COACH USER
-- Coaches can view players, teams, matches, and manage training records.
-- =========================================================

GRANT SELECT
ON person, player, team, coach, match, stadium
TO coach_user;

GRANT SELECT, INSERT, UPDATE
ON training_session, training_attendance
TO coach_user;

GRANT USAGE, SELECT
ON SEQUENCE training_session_session_id_seq,
            training_attendance_attendance_id_seq
TO coach_user;


-- =========================================================
-- MEDICAL USER
-- Medical staff can view players and manage injury records.
-- =========================================================

GRANT SELECT
ON person, player, team
TO medical_user;

GRANT SELECT, INSERT, UPDATE
ON injury_record
TO medical_user;

GRANT USAGE, SELECT
ON SEQUENCE injury_record_injury_id_seq
TO medical_user;


-- =========================================================
-- TICKET USER
-- Ticket staff can manage tickets and ticket sales.
-- =========================================================

GRANT SELECT
ON match, team, stadium
TO ticket_user;

GRANT SELECT, INSERT, UPDATE
ON ticket, ticket_sale
TO ticket_user;

GRANT USAGE, SELECT
ON SEQUENCE ticket_ticket_id_seq,
            ticket_sale_sale_id_seq
TO ticket_user;


-- =========================================================
-- REPORT USER
-- Report users can only read views.
-- =========================================================

GRANT SELECT
ON vw_player_team,
   vw_match_details,
   vw_active_injuries,
   vw_training_attendance_report,
   vw_ticket_sales_report
TO report_user;