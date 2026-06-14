-- =========================================================
-- Professional Football Club Management System
-- =========================================================

DROP VIEW IF EXISTS vw_ticket_sales_report;
DROP VIEW IF EXISTS vw_training_attendance_report;
DROP VIEW IF EXISTS vw_active_injuries;
DROP VIEW IF EXISTS vw_match_details;
DROP VIEW IF EXISTS vw_player_team;


-- PLAYER - TEAM VIEW
-- Shows each player with personal and team information.
CREATE VIEW vw_player_team AS
SELECT
    p.player_id,
    pe.first_name,
    pe.last_name,
    pe.nationality,
    t.team_name,
    p.position,
    p.jersey_number,
    p.market_value,
    p.status
FROM player p
JOIN person pe ON p.person_id = pe.person_id
LEFT JOIN team t ON p.team_id = t.team_id;


-- MATCH DETAILS VIEW
-- Shows match information with home team and stadium details.
CREATE VIEW vw_match_details AS
SELECT
    m.match_id,
    t.team_name AS home_team,
    m.away_team_name,
    s.stadium_name,
    s.city,
    m.match_date,
    m.competition,
    m.home_score,
    m.away_score,
    m.match_status
FROM match m
JOIN team t ON m.home_team_id = t.team_id
JOIN stadium s ON m.stadium_id = s.stadium_id;


-- ACTIVE INJURIES VIEW
-- Shows players who currently have active injuries.
CREATE VIEW vw_active_injuries AS
SELECT
    ir.injury_id,
    p.player_id,
    pe.first_name,
    pe.last_name,
    t.team_name,
    ir.injury_type,
    ir.start_date,
    ir.expected_return_date,
    ir.actual_return_date,
    ir.severity,
    ir.status
FROM injury_record ir
JOIN player p ON ir.player_id = p.player_id
JOIN person pe ON p.person_id = pe.person_id
LEFT JOIN team t ON p.team_id = t.team_id
WHERE ir.status = 'Active';


-- TRAINING ATTENDANCE REPORT VIEW
-- Shows attendance records with player, team, coach, and session details.
CREATE VIEW vw_training_attendance_report AS
SELECT
    ta.attendance_id,
    ts.session_id,
    ts.session_date,
    ts.location,
    ts.focus_area,
    team.team_name,
    player_person.first_name AS player_first_name,
    player_person.last_name AS player_last_name,
    coach_person.first_name AS coach_first_name,
    coach_person.last_name AS coach_last_name,
    ta.attendance_status,
    ta.notes
FROM training_attendance ta
JOIN training_session ts ON ta.session_id = ts.session_id
JOIN team ON ts.team_id = team.team_id
JOIN player ON ta.player_id = player.player_id
JOIN person player_person ON player.person_id = player_person.person_id
LEFT JOIN coach ON ts.coach_id = coach.coach_id
LEFT JOIN person coach_person ON coach.person_id = coach_person.person_id;


-- TICKET SALES REPORT VIEW
-- Shows ticket sales and revenue by match and ticket type.
CREATE VIEW vw_ticket_sales_report AS
SELECT
    m.match_id,
    home_team.team_name AS home_team,
    m.away_team_name,
    m.match_date,
    tk.ticket_type,
    tk.price,
    tk.total_quantity,
    tk.sold_quantity,
    COALESCE(SUM(ts.quantity), 0) AS quantity_in_sales_records,
    COALESCE(SUM(ts.sale_price), 0) AS total_revenue_from_sales,
    COALESCE(tk.total_quantity - tk.sold_quantity, 0) AS remaining_tickets
FROM ticket tk
JOIN match m ON tk.match_id = m.match_id
JOIN team home_team ON m.home_team_id = home_team.team_id
LEFT JOIN ticket_sale ts ON tk.ticket_id = ts.ticket_id
GROUP BY
    m.match_id,
    home_team.team_name,
    m.away_team_name,
    m.match_date,
    tk.ticket_id,
    tk.ticket_type,
    tk.price,
    tk.total_quantity,
    tk.sold_quantity;