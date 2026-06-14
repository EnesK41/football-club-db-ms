-- =========================================================
-- Professional Football Club Management System
-- 04_triggers.sql
-- =========================================================

-- Re-runnable cleanup
DROP TRIGGER IF EXISTS trg_check_ticket_capacity ON ticket_sale;
DROP TRIGGER IF EXISTS trg_update_ticket_sold_quantity ON ticket_sale;
DROP TRIGGER IF EXISTS trg_set_player_injured_after_injury ON injury_record;
DROP TRIGGER IF EXISTS trg_restore_player_after_recovery ON injury_record;
DROP TRIGGER IF EXISTS trg_prevent_injured_player_present ON training_attendance;

DROP FUNCTION IF EXISTS fn_check_ticket_capacity();
DROP FUNCTION IF EXISTS fn_update_ticket_sold_quantity();
DROP FUNCTION IF EXISTS fn_set_player_injured_after_injury();
DROP FUNCTION IF EXISTS fn_restore_player_after_recovery();
DROP FUNCTION IF EXISTS fn_prevent_injured_player_present();


-- =========================================================
-- 1. CHECK TICKET CAPACITY BEFORE SALE
-- Prevents selling more tickets than the available ticket quantity.
-- Runs before a new ticket_sale row is inserted.
-- =========================================================
CREATE FUNCTION fn_check_ticket_capacity()
RETURNS TRIGGER AS $$
DECLARE
    current_sold INT;
    max_quantity INT;
BEGIN
    SELECT sold_quantity, total_quantity
    INTO current_sold, max_quantity
    FROM ticket
    WHERE ticket_id = NEW.ticket_id;

    IF current_sold + NEW.quantity > max_quantity THEN
        RAISE EXCEPTION
            'Ticket capacity exceeded. Only % tickets are available.',
            max_quantity - current_sold;
    END IF;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_check_ticket_capacity
BEFORE INSERT ON ticket_sale
FOR EACH ROW
EXECUTE FUNCTION fn_check_ticket_capacity();


-- =========================================================
-- 2. UPDATE SOLD QUANTITY AFTER TICKET SALE
-- Automatically increases ticket.sold_quantity after a sale.
-- Runs after a new ticket_sale row is inserted.
-- =========================================================
CREATE FUNCTION fn_update_ticket_sold_quantity()
RETURNS TRIGGER AS $$
BEGIN
    UPDATE ticket
    SET sold_quantity = sold_quantity + NEW.quantity
    WHERE ticket_id = NEW.ticket_id;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_update_ticket_sold_quantity
AFTER INSERT ON ticket_sale
FOR EACH ROW
EXECUTE FUNCTION fn_update_ticket_sold_quantity();


-- =========================================================
-- 3. SET PLAYER STATUS TO INJURED AFTER ACTIVE INJURY
-- If an active injury is inserted, player.status becomes 'Injured'.
-- =========================================================
CREATE FUNCTION fn_set_player_injured_after_injury()
RETURNS TRIGGER AS $$
BEGIN
    IF NEW.status = 'Active' THEN
        UPDATE player
        SET status = 'Injured'
        WHERE player_id = NEW.player_id;
    END IF;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_set_player_injured_after_injury
AFTER INSERT ON injury_record
FOR EACH ROW
EXECUTE FUNCTION fn_set_player_injured_after_injury();


-- =========================================================
-- 4. RESTORE PLAYER STATUS AFTER INJURY RECOVERY
-- If an injury is updated to 'Recovered', player.status becomes 'Active'
-- only if the player has no other active injury.
-- =========================================================
CREATE FUNCTION fn_restore_player_after_recovery()
RETURNS TRIGGER AS $$
DECLARE
    active_injury_count INT;
BEGIN
    IF NEW.status = 'Recovered' THEN
        SELECT COUNT(*)
        INTO active_injury_count
        FROM injury_record
        WHERE player_id = NEW.player_id
          AND status = 'Active';

        IF active_injury_count = 0 THEN
            UPDATE player
            SET status = 'Active'
            WHERE player_id = NEW.player_id;
        END IF;
    END IF;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_restore_player_after_recovery
AFTER UPDATE OF status ON injury_record
FOR EACH ROW
EXECUTE FUNCTION fn_restore_player_after_recovery();


-- =========================================================
-- 5. PREVENT INJURED PLAYER FROM BEING MARKED PRESENT
-- An injured player cannot be inserted or updated as 'Present'
-- in training_attendance.
-- =========================================================
CREATE FUNCTION fn_prevent_injured_player_present()
RETURNS TRIGGER AS $$
DECLARE
    player_current_status VARCHAR(30);
BEGIN
    SELECT status
    INTO player_current_status
    FROM player
    WHERE player_id = NEW.player_id;

    IF player_current_status = 'Injured'
       AND NEW.attendance_status = 'Present' THEN
        RAISE EXCEPTION
            'Training attendance rejected: injured player cannot be marked as Present.';
    END IF;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_prevent_injured_player_present
BEFORE INSERT OR UPDATE ON training_attendance
FOR EACH ROW
EXECUTE FUNCTION fn_prevent_injured_player_present();