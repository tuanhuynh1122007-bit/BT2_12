UPDATE Appointments
SET status = 'Completed'
WHERE appointment_id = 104;

-- 1. Xóa trigger cũ bị lỗi logic
DROP TRIGGER IF EXISTS PreventStatusRevert;

-- 2. Thay đổi Delimiter để định nghĩa Trigger mới
DELIMITER //

CREATE TRIGGER PreventStatusRevert
BEFORE UPDATE ON Appointments
FOR EACH ROW
BEGIN
    -- SỬA LOGIC: Kiểm tra nếu trạng thái CŨ (OLD) đã là 'Completed'
    IF OLD.status = 'Completed' THEN
        SIGNAL SQLSTATE '45000' 
        SET MESSAGE_TEXT = 'Lỗi: Lịch khám đã hoàn thành (Completed), tuyệt đối không được phép thay đổi dữ liệu!';
    END IF;
END //

-- 3. Trả lại Delimiter mặc định
DELIMITER ;