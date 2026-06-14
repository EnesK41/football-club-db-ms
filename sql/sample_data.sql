-- =========================================================
-- Professional Football Club Management System
-- 02_sample_data.sql
-- 12-table clean version
-- =========================================================

-- =========================================================
-- TEAMS
-- =========================================================
INSERT INTO team (team_name, age_group, league_name, founded_year)
VALUES
('FC Barcelona', 'Senior', 'La Liga', 1899),
('FC Barcelona U19', 'U19', 'Youth League', 2005),
('FC Barcelona U17', 'U17', 'Youth Development League', 2007);

-- =========================================================
-- STADIUMS
-- =========================================================
INSERT INTO stadium (stadium_name, city, capacity)
VALUES
('Camp Nou', 'Barcelona', 99354),
('Ciutat Esportiva Joan Gamper', 'Barcelona', 5000);

-- =========================================================
-- PERSONS
-- 1-12 players, 13-15 coaches, 16-18 staff
-- This script assumes it is run after 01_schema.sql.
-- =========================================================
INSERT INTO person (first_name, last_name, email, phone, birth_date, nationality)
VALUES
('Lamine', 'Yamal', 'lamine.yamal@fcbarcelona.com', '05010000001', '2007-07-13', 'Spain'),
('Pedri', 'Gonzalez', 'pedri.gonzalez@fcbarcelona.com', '05010000002', '2002-11-25', 'Spain'),
('Ronald', 'Araujo', 'ronald.araujo@fcbarcelona.com', '05010000003', '1999-03-07', 'Uruguay'),
('Jules', 'Kounde', 'jules.kounde@fcbarcelona.com', '05010000004', '1998-11-12', 'France'),
('Gavi', 'Paez', 'gavi.paez@fcbarcelona.com', '05010000005', '2004-08-05', 'Spain'),
('Frenkie', 'deJong', 'frenkie.dejong@fcbarcelona.com', '05010000006', '1997-05-12', 'Netherlands'),
('Robert', 'Lewandowski', 'robert.lewandowski@fcbarcelona.com', '05010000007', '1988-08-21', 'Poland'),
('Ansu', 'Fati', 'ansu.fati@fcbarcelona.com', '05010000008', '2002-10-31', 'Spain'),
('Ferran', 'Torres', 'ferran.torres@fcbarcelona.com', '05010000009', '2000-02-29', 'Spain'),
('Marc', 'Cucurella', 'marc.cucurella@fcbarcelona.com', '05010000010', '1998-07-22', 'Spain'),
('Andreas', 'Christensen', 'andreas.christensen@fcbarcelona.com', '05010000011', '1996-04-10', 'Denmark'),
('Raphinha', 'Alcantara', 'raphinha.alcantara@fcbarcelona.com', '05010000012', '1996-12-14', 'Brazil'),

('Xavi', 'Hernandez', 'xavi.hernandez@fcbarcelona.com', '05010000013', '1980-01-25', 'Spain'),
('Roger', 'Gual', 'roger.gual@fcbarcelona.com', '05010000014', '1975-04-04', 'Spain'),
('Óscar', 'Pujol', 'oscar.pujol@fcbarcelona.com', '05010000015', '1982-09-11', 'Spain'),

('Ricard', 'Pruna', 'ricard.pruna@fcbarcelona.com', '05010000016', '1970-06-06', 'Spain'),
('Andoni', 'Zubizarreta', 'andoni.zubizarreta@fcbarcelona.com', '05010000017', '1961-10-23', 'Spain'),
('Marta', 'Lopez', 'marta.lopez@fcbarcelona.com', '05010000018', '1985-02-17', 'Spain');

-- =========================================================
-- PLAYERS
-- =========================================================
INSERT INTO player (person_id, team_id, position, jersey_number, market_value, status)
VALUES
(1, 1, 'Winger', 24, 45000000.00, 'Active'),
(2, 1, 'Midfielder', 8, 60000000.00, 'Active'),
(3, 1, 'Defender', 4, 35000000.00, 'Active'),
(4, 1, 'Defender', 23, 30000000.00, 'Active'),
(5, 1, 'Midfielder', 30, 50000000.00, 'Active'),
(6, 1, 'Midfielder', 21, 55000000.00, 'Active'),
(7, 1, 'Forward', 9, 40000000.00, 'Active'),
(8, 2, 'Forward', 10, 12000000.00, 'Active'),
(9, 2, 'Winger', 11, 15000000.00, 'Active'),
(10, 2, 'Defender', 3, 18000000.00, 'Active'),
(11, 3, 'Defender', 15, 9000000.00, 'Active'),
(12, 3, 'Winger', 18, 14000000.00, 'Active');

-- =========================================================
-- COACHES
-- =========================================================
INSERT INTO coach (person_id, team_id, role, license_level)
VALUES
(13, 1, 'Head Coach', 'UEFA Pro'),
(14, 1, 'Assistant Coach', 'UEFA A'),
(15, 2, 'Youth Coach', 'UEFA B');

-- =========================================================
-- STAFF
-- =========================================================
INSERT INTO staff (person_id, department, job_title)
VALUES
(16, 'Medical', 'Head of Medical'),
(17, 'Management', 'Sporting Director'),
(18, 'Ticketing', 'Ticket Sales Manager');

-- =========================================================
-- MATCHES
-- =========================================================
INSERT INTO match (
    home_team_id,
    away_team_name,
    stadium_id,
    match_date,
    competition,
    home_score,
    away_score,
    match_status
)
VALUES
(1, 'Real Madrid', 1, '2026-06-10 20:00:00', 'La Liga', NULL, NULL, 'Scheduled'),
(1, 'Atlético Madrid', 1, '2026-05-12 19:00:00', 'La Liga', 2, 1, 'Played'),
(2, 'Sevilla FC', 2, '2026-05-20 16:00:00', 'Youth League', 1, 1, 'Played');

-- =========================================================
-- TRAINING SESSIONS
-- =========================================================
INSERT INTO training_session (
    team_id,
    coach_id,
    session_date,
    location,
    focus_area,
    duration_minutes
)
VALUES
(1, 1, '2026-05-28 10:00:00', 'Main Training Ground', 'Tactical Shape', 90),
(1, 2, '2026-05-29 11:00:00', 'Main Training Ground', 'Finishing Drills', 75),
(2, 3, '2026-05-28 15:00:00', 'Youth Training Ground', 'Defensive Organization', 80);

-- =========================================================
-- TRAINING ATTENDANCE
-- =========================================================
INSERT INTO training_attendance (session_id, player_id, attendance_status, notes)
VALUES
(1, 1, 'Present', 'Completed full session'),
(1, 2, 'Present', 'Completed full session'),
(1, 3, 'Present', 'Completed full session'),
(1, 4, 'Present', 'Completed full session'),
(1, 5, 'Absent', 'Personal reason'),
(1, 6, 'Present', 'Completed full session'),

(2, 1, 'Present', 'Goalkeeper specific work'),
(2, 4, 'Present', 'Good performance'),
(2, 5, 'Present', 'Completed full session'),
(2, 6, 'Present', 'Scored frequently in drills'),
(2, 7, 'Excused', 'Recovery session'),

(3, 8, 'Present', 'Youth team session'),
(3, 9, 'Present', 'Youth team session'),
(3, 10, 'Present', 'Youth team goalkeeper work');

-- =========================================================
-- INJURY RECORDS
-- =========================================================
INSERT INTO injury_record (
    player_id,
    injury_type,
    start_date,
    expected_return_date,
    actual_return_date,
    severity,
    status
)
VALUES
(7, 'Hamstring strain', '2026-05-15', '2026-06-05', NULL, 'Moderate', 'Active'),
(3, 'Ankle sprain', '2026-04-10', '2026-04-25', '2026-04-24', 'Minor', 'Recovered');

-- =========================================================
-- TICKETS
-- =========================================================
INSERT INTO ticket (
    match_id,
    ticket_type,
    price,
    total_quantity,
    sold_quantity
)
VALUES
(1,  'Standard', 120.00, 80000, 0),
(1,  'VIP', 400.00, 5000, 0),
(1,  'Student', 60.00, 15000, 0),
(2,  'Standard', 80.00, 18000, 5),
(2,  'VIP', 250.00, 800, 1);

-- =========================================================
-- TICKET SALES
-- sale_price is total sale amount for that row.
-- Later triggers will automate sold_quantity updates.
-- =========================================================
INSERT INTO ticket_sale (
    ticket_id,
    buyer_name,
    buyer_email,
    quantity,
    sale_price,
    payment_status
)
VALUES
(4, 'Pablo Garcia', 'pablo.garcia@example.com', 2, 240.00, 'Paid'),
(4, 'Maria Ruiz', 'maria.ruiz@example.com', 3, 360.00, 'Paid'),
(5, 'Jose Fernandez', 'jose.fernandez@example.com', 1, 250.00, 'Paid'),
(1, 'Laura Martinez', 'laura.martinez@example.com', 2, 240.00, 'Pending');