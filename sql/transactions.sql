-- =========================================================
-- TRANSACTION EXAMPLES
-- Demonstrates how the triggers behave inside atomic blocks.
-- =========================================================

-- TRANSACTION 1: TICKET SALE
-- Purpose:
-- Sell tickets atomically.
-- The trigger checks capacity and updates sold_quantity.
-- =========================================================

BEGIN;

INSERT INTO ticket_sale (
    ticket_id,
    buyer_name,
    buyer_email,
    quantity,
    sale_price,
    payment_status
) VALUES (
    1,
    'Transaction Test Buyer',
    'transactionbuyer@example.com',
    2,
    500.00,
    'Paid'
);

COMMIT;

-- TRANSACTION 2: INJURY RECOVERY
-- Purpose:
-- Mark an active injury as recovered atomically.
-- The trigger restores player status to Active if there is no other active injury.
-- =========================================================

BEGIN;

UPDATE injury_record
SET status = 'Recovered',
    actual_return_date = '2026-06-01'
    WHERE injury_id = 1;

COMMIT;

-- TRANSACTION 3: TRAINING ATTENDANCE INSERT
-- Purpose:
-- Add a training session and register player attendance atomically.
-- If attendance insert fails, the whole transaction should be rolled back.
-- =========================================================

BEGIN;

INSERT INTO training_session (
    team_id,
    coach_id,
    session_date,
    location,
    focus_area,
    duration_minutes
) VALUES (
    1,
    1,
    '2026-06-15 10:00:00',
    'Main Training Ground',
    'Passing and Pressing'
    ,90
);

INSERT INTO training_attendance (
    session_id,
    player_id,
    attendance_status,
    notes
) VALUES (
    currval('training_session_session_id_seq'),
    1,
    'Present',
    'Attended full session'
);

COMMIT;