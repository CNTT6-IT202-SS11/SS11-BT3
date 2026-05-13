

DELIMITER //

CREATE PROCEDURE CalculateDischargeAmount(
    IN p_total_cost DECIMAL(18,2),
    IN p_patient_type VARCHAR(20),
    OUT p_final_amount DECIMAL(18,2),
    OUT p_status_message VARCHAR(100)
)
BEGIN
    -- Bước 1: Chặn trường hợp chi phí âm
    IF p_total_cost < 0 THEN
        SET p_final_amount = 0;
        SET p_status_message = 'Lỗi: Chi phí không hợp lệ';
    
    -- Bước 2: Tính toán theo diện bệnh nhân nếu chi phí hợp lệ
    ELSE
        CASE p_patient_type
            WHEN 'BHYT' THEN 
                SET p_final_amount = p_total_cost * 0.2;
            WHEN 'VIP' THEN 
                SET p_final_amount = p_total_cost * 0.9;
            WHEN 'THUONG' THEN 
                SET p_final_amount = p_total_cost;
            ELSE 
                -- Trường hợp diện bệnh nhân không nằm trong danh mục
                SET p_final_amount = p_total_cost;
        END CASE;
        
        SET p_status_message = 'Đã tính toán xong';
    END IF;
END //

DELIMITER ;

--  Kiểm thử diện BHYT (Giảm 80%)
CALL CalculateDischargeAmount(1000000, 'BHYT', @amount1, @msg1);
SELECT @amount1 AS 'So Tien', @msg1 AS 'Thong Bao'; 

--  Kiểm thử diện VIP (Giảm 10%)
CALL CalculateDischargeAmount(1000000, 'VIP', @amount2, @msg2);
SELECT @amount2 AS 'So Tien', @msg2 AS 'Thong Bao';

-- Kiểm thử diện THUONG (Đóng 100%)
CALL CalculateDischargeAmount(1000000, 'THUONG', @amount3, @msg3);
SELECT @amount3 AS 'So Tien', @msg3 AS 'Thong Bao';

--  Kiểm thử lỗi dữ liệu âm (Chặn và báo lỗi)
CALL CalculateDischargeAmount(-500000, 'BHYT', @amount4, @msg4);
SELECT @amount4 AS 'So Tien', @msg4 AS 'Thong Bao';