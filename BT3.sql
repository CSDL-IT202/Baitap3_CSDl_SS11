DROP PROCEDURE IF EXISTS CalculateHospitalFee;
DELIMITER //
CREATE PROCEDURE CalculateHospitalFee(
    IN p_total_cost DECIMAL(12,2),
    IN p_patient_type VARCHAR(20),
    OUT p_final_amount DECIMAL(12,2),
    OUT p_message VARCHAR(100)
)
BEGIN
    IF p_total_cost < 0 THEN
        SET p_final_amount = 0;
        SET p_message = 'Lỗi: Chi phí không hợp lệ';
    ELSE
        CASE p_patient_type
            WHEN 'BHYT' THEN
                SET p_final_amount = p_total_cost * 0.2;
            WHEN 'VIP' THEN
                SET p_final_amount = p_total_cost * 0.9;
            WHEN 'THUONG' THEN
                SET p_final_amount = p_total_cost;
            ELSE
                SET p_final_amount = 0;
                SET p_message = 'Lỗi: Diện bệnh nhân không hợp lệ';
        END CASE;
        IF p_message IS NULL THEN
            SET p_message = 'Đã tính toán xong';
        END IF;
    END IF;
END //
DELIMITER ;
CALL CalculateHospitalFee(
    1000000,
    'BHYT',
    @final_amount,
    @message
);
SELECT @final_amount, @message;
CALL CalculateHospitalFee(
    1000000,
    'VIP',
    @final_amount,
    @message
);
SELECT @final_amount, @message;
CALL CalculateHospitalFee(
    1000000,
    'THUONG',
    @final_amount,
    @message
);
SELECT @final_amount, @message;
CALL CalculateHospitalFee(
    -500000,
    'BHYT',
    @final_amount,
    @message
);
SELECT @final_amount, @message;
