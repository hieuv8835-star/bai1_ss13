UPDATE Appointments
SET appointment_date = '2025-01-10 09:00:00'
WHERE appointment_id = 104;

DROP TRIGGER IF EXISTS PreventPastAppointments;

DELIMITER $$

CREATE TRIGGER PreventPastAppointments
BEFORE UPDATE
ON Appointments
FOR EACH ROW
BEGIN
    IF NEW.appointment_date < NOW() THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Khong duoc dat lich trong qua khu';
    END IF;
END $$

DELIMITER ;