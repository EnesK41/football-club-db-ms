-- =========================================================
-- REQUIRED QUERIES REPORTS
-- Each query below matches the current schema and report views.
-- =========================================================

-- List all players, including those without teams
SELECT
    p.player_id,
    pe.first_name,
    pe.last_name,
    p.position,
    p.jersey_number,
    t.team_name
FROM player p
JOIN person pe ON p.person_id = pe.person_id
LEFT OUTER JOIN team t ON p.team_id = t.team_id
ORDER BY p.player_id;


-- List all teams, including those without players
SELECT 
    t.team_id,
    t.team_name,
    p.player_id,
    pe.first_name,
    pe.last_name,
    p.position
FROM player p
JOIN person pe on p.person_id = pe.person_id
RIGHT OUTER JOIN team t on p.team_id = t.team_id
ORDER BY t.team_id, p.player_id;


-- Show all stadiums and their matches, including stadiums without matches and matches without stadiums
SELECT
    s.stadium_id,
    s.stadium_name,
    m.match_id,
    m.away_team_name,
    m.match_date,
    m.match_status
FROM stadium s
FULL OUTER JOIN match m ON s.stadium_id = m.stadium_id
ORDER BY s.stadium_id, m.match_id;


-- Use the player-team view, player-team report
SELECT *
FROM vw_player_team
ORDER BY team_name, jersey_number;


-- Use the match details view, match details report
SELECT *
FROM vw_match_details
ORDER BY match_date;


-- Use the active injured players view, active injured players report
SELECT *
FROM vw_active_injuries
ORDER BY expected_return_date;


-- Use the training attendance report view, training attendance report
SELECT *
FROM vw_training_attendance_report
ORDER BY session_date, player_last_name, player_first_name;


-- Use the ticket sales report view, ticket sales report
SELECT *
FROM vw_ticket_sales_report
ORDER BY match_date, ticket_type;


-- Aggregation query using GROUP BY
-- Shows total and average market value of players in each team
SELECT
    t.team_name,
    COUNT(p.player_id) AS player_count,
    SUM(p.market_value) AS total_market_value,
    AVG(p.market_value) AS average_market_value
FROM team t
LEFT JOIN player p ON t.team_id = p.team_id
GROUP BY t.team_id, t.team_name
ORDER BY total_market_value DESC;


-- Count attendance statues for each player
SELECT
    p.player_id,
    pe.first_name,
    pe.last_name,
    COUNT(ta.attendance_id) AS total_records,
    SUM(CASE WHEN ta.attendance_status = 'Present' THEN 1 ELSE 0 END) AS present_count,
    SUM(CASE WHEN ta.attendance_status = 'Absent' THEN 1 ELSE 0 END) AS absent_count,
    SUM(CASE WHEN ta.attendance_status = 'Excused' THEN 1 ELSE 0 END) AS excused_count,
    SUM(CASE WHEN ta.attendance_status = 'Injured' THEN 1 ELSE 0 END) AS injured_count
FROM player p
JOIN person pe ON p.person_id = pe.person_id
LEFT JOIN training_attendance ta ON p.player_id = ta.player_id
GROUP BY p.player_id, pe.first_name, pe.last_name
ORDER BY p.player_id;


SELECT
    m.match_id,
    ht.team_name AS home_team,
    m.away_team_name,
    m.match_date,
    tk.ticket_type,
    tk.total_quantity,
    tk.sold_quantity,
    (tk.total_quantity - tk.sold_quantity) AS remaining_tickets
FROM ticket tk
JOIN match m ON tk.match_id = m.match_id
JOIN team ht ON m.home_team_id = ht.team_id
ORDER BY m.match_date, tk.ticket_type;


SELECT
    p.player_id,
    pe.first_name,
    pe.last_name,
    t.team_name,
    ir.injury_type,
    ir.start_date,
    ir.expected_return_date,
    ir.severity,
    ir.status
FROM injury_record ir
JOIN player p ON ir.player_id = p.player_id
JOIN person pe ON p.person_id = pe.person_id
LEFT JOIN team t ON p.team_id = t.team_id
WHERE ir.status = 'Active'
ORDER BY ir.expected_return_date;


SELECT
    c.coach_id,
    pe.first_name,
    pe.last_name,
    c.role,
    COUNT(ts.session_id) AS session_count
FROM coach c
JOIN person pe ON c.person_id = pe.person_id
LEFT JOIN training_session ts ON c.coach_id = ts.coach_id
GROUP BY c.coach_id, pe.first_name, pe.last_name, c.role
ORDER BY session_count DESC;



SELECT
    m.match_id,
    t.team_name AS home_team,
    m.away_team_name,
    m.home_score,
    m.away_score,
    m.competition,
    m.match_date
FROM match m
JOIN team t ON m.home_team_id = t.team_id
WHERE m.match_status = 'Played'
ORDER BY m.match_date;



SELECT
    ts.sale_id,
    ts.buyer_name,
    ts.buyer_email,
    ts.quantity,
    ts.sale_price,
    ts.payment_status,
    tk.ticket_type,
    m.match_id,
    m.away_team_name
FROM ticket_sale ts
JOIN ticket tk ON ts.ticket_id = tk.ticket_id
JOIN match m ON tk.match_id = m.match_id
WHERE ts.payment_status <> 'Paid'
ORDER BY ts.sale_date;


