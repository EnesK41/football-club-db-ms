-- =========================================================
-- Professional Football Club Management System
-- 01_schema.sql
-- 12-table clean version
-- =========================================================

-- Drop old and current tables in reverse dependency order.
-- Extra dropped tables are included in case the older 15-table version exists.
DROP TABLE IF EXISTS ticket_sale CASCADE;
DROP TABLE IF EXISTS ticket CASCADE;
DROP TABLE IF EXISTS sponsor CASCADE;
DROP TABLE IF EXISTS transfer_contract CASCADE;
DROP TABLE IF EXISTS medical_treatment CASCADE;
DROP TABLE IF EXISTS injury_record CASCADE;
DROP TABLE IF EXISTS training_attendance CASCADE;
DROP TABLE IF EXISTS training_session CASCADE;
DROP TABLE IF EXISTS match CASCADE;
DROP TABLE IF EXISTS stadium CASCADE;
DROP TABLE IF EXISTS staff CASCADE;
DROP TABLE IF EXISTS coach CASCADE;
DROP TABLE IF EXISTS player CASCADE;
DROP TABLE IF EXISTS team CASCADE;
DROP TABLE IF EXISTS person CASCADE;

-- =========================================================
-- 1. PERSON
-- Parent table for inheritance-like structure:
-- person -> player / coach / staff
-- =========================================================
CREATE TABLE person (
    person_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(20),
    birth_date DATE,
    nationality VARCHAR(50)
);

-- =========================================================
-- 2. TEAM
-- =========================================================
CREATE TABLE team (
    team_id SERIAL PRIMARY KEY,
    team_name VARCHAR(100) NOT NULL UNIQUE,
    age_group VARCHAR(30) NOT NULL,
    league_name VARCHAR(100),
    founded_year INT CHECK (founded_year >= 1800)
);

-- =========================================================
-- 3. STADIUM
-- =========================================================
CREATE TABLE stadium (
    stadium_id SERIAL PRIMARY KEY,
    stadium_name VARCHAR(100) NOT NULL UNIQUE,
    city VARCHAR(50) NOT NULL,
    capacity INT NOT NULL CHECK (capacity > 0)
);

-- =========================================================
-- 4. PLAYER
-- Subtype of person
-- =========================================================
CREATE TABLE player (
    player_id SERIAL PRIMARY KEY,
    person_id INT NOT NULL UNIQUE REFERENCES person(person_id) ON DELETE CASCADE,
    team_id INT REFERENCES team(team_id) ON DELETE SET NULL,
    position VARCHAR(30) NOT NULL,
    jersey_number INT CHECK (jersey_number BETWEEN 1 AND 99),
    market_value NUMERIC(12,2) CHECK (market_value >= 0),
    status VARCHAR(30) NOT NULL DEFAULT 'Active',

    CONSTRAINT chk_player_status
        CHECK (status IN ('Active', 'Injured', 'Suspended', 'Transferred'))
);

-- =========================================================
-- 5. COACH
-- Subtype of person
-- =========================================================
CREATE TABLE coach (
    coach_id SERIAL PRIMARY KEY,
    person_id INT NOT NULL UNIQUE REFERENCES person(person_id) ON DELETE CASCADE,
    team_id INT REFERENCES team(team_id) ON DELETE SET NULL,
    role VARCHAR(50) NOT NULL,
    license_level VARCHAR(50)
);

-- =========================================================
-- 6. STAFF
-- Subtype of person
-- =========================================================
CREATE TABLE staff (
    staff_id SERIAL PRIMARY KEY,
    person_id INT NOT NULL UNIQUE REFERENCES person(person_id) ON DELETE CASCADE,
    department VARCHAR(50) NOT NULL,
    job_title VARCHAR(50) NOT NULL
);

-- =========================================================
-- 7. MATCH
-- =========================================================
CREATE TABLE match (
    match_id SERIAL PRIMARY KEY,
    home_team_id INT NOT NULL REFERENCES team(team_id),
    away_team_name VARCHAR(100) NOT NULL,
    stadium_id INT NOT NULL REFERENCES stadium(stadium_id),
    match_date TIMESTAMP NOT NULL,
    competition VARCHAR(100) NOT NULL,
    home_score INT CHECK (home_score >= 0),
    away_score INT CHECK (away_score >= 0),
    match_status VARCHAR(30) NOT NULL DEFAULT 'Scheduled',

    CONSTRAINT chk_match_status
        CHECK (match_status IN ('Scheduled', 'Played', 'Cancelled'))
);

-- =========================================================
-- 8. TRAINING SESSION
-- =========================================================
CREATE TABLE training_session (
    session_id SERIAL PRIMARY KEY,
    team_id INT NOT NULL REFERENCES team(team_id) ON DELETE CASCADE,
    coach_id INT REFERENCES coach(coach_id) ON DELETE SET NULL,
    session_date TIMESTAMP NOT NULL,
    location VARCHAR(100),
    focus_area VARCHAR(100),
    duration_minutes INT CHECK (duration_minutes > 0)
);

-- =========================================================
-- 9. TRAINING ATTENDANCE
-- Many-to-many bridge between player and training_session
-- =========================================================
CREATE TABLE training_attendance (
    attendance_id SERIAL PRIMARY KEY,
    session_id INT NOT NULL REFERENCES training_session(session_id) ON DELETE CASCADE,
    player_id INT NOT NULL REFERENCES player(player_id) ON DELETE CASCADE,
    attendance_status VARCHAR(30) NOT NULL,
    notes TEXT,

    CONSTRAINT uq_training_attendance UNIQUE (session_id, player_id),
    CONSTRAINT chk_attendance_status
        CHECK (attendance_status IN ('Present', 'Absent', 'Excused', 'Injured'))
);

-- =========================================================
-- 10. INJURY RECORD
-- =========================================================
CREATE TABLE injury_record (
    injury_id SERIAL PRIMARY KEY,
    player_id INT NOT NULL REFERENCES player(player_id) ON DELETE CASCADE,
    injury_type VARCHAR(100) NOT NULL,
    start_date DATE NOT NULL,
    expected_return_date DATE,
    actual_return_date DATE,
    severity VARCHAR(30) NOT NULL,
    status VARCHAR(30) NOT NULL DEFAULT 'Active',

    CONSTRAINT chk_injury_severity
        CHECK (severity IN ('Minor', 'Moderate', 'Severe')),
    CONSTRAINT chk_injury_status
        CHECK (status IN ('Active', 'Recovered')),
    CONSTRAINT chk_injury_dates
        CHECK (
            expected_return_date IS NULL
            OR expected_return_date >= start_date
        ),
    CONSTRAINT chk_actual_return_date
        CHECK (
            actual_return_date IS NULL
            OR actual_return_date >= start_date
        )
);

-- =========================================================
-- 11. TICKET
-- Ticket category/type for a match
-- =========================================================
CREATE TABLE ticket (
    ticket_id SERIAL PRIMARY KEY,
    match_id INT NOT NULL REFERENCES match(match_id) ON DELETE CASCADE,
    ticket_type VARCHAR(50) NOT NULL,
    price NUMERIC(10,2) NOT NULL CHECK (price >= 0),
    total_quantity INT NOT NULL CHECK (total_quantity >= 0),
    sold_quantity INT NOT NULL DEFAULT 0 CHECK (sold_quantity >= 0),

    CONSTRAINT uq_ticket_type_per_match UNIQUE (match_id, ticket_type),
    CONSTRAINT chk_ticket_quantity CHECK (sold_quantity <= total_quantity)
);

-- =========================================================
-- 12. TICKET SALE
-- =========================================================
CREATE TABLE ticket_sale (
    sale_id SERIAL PRIMARY KEY,
    ticket_id INT NOT NULL REFERENCES ticket(ticket_id) ON DELETE CASCADE,
    buyer_name VARCHAR(100) NOT NULL,
    buyer_email VARCHAR(100),
    sale_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    quantity INT NOT NULL CHECK (quantity > 0),
    sale_price NUMERIC(10,2) NOT NULL CHECK (sale_price >= 0),
    payment_status VARCHAR(30) NOT NULL DEFAULT 'Paid',

    CONSTRAINT chk_payment_status
        CHECK (payment_status IN ('Paid', 'Pending', 'Refunded'))
);