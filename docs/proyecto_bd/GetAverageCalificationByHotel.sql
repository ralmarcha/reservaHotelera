citycity
DELIMITER $$

CREATE DEFINER=`root`@`localhost` PROCEDURE `GetAverageCalificationByHotel`(IN hotel_ids VARCHAR(255))
BEGIN
    -- Generar la consulta dinámica
    SET @sql = CONCAT('
        SELECT h.name AS hotel_name,
			   h.id AS hotel_id,
               AVG(r.calification) AS average_calification
        FROM hotel h
        JOIN hotel_has_review hhr ON h.id = hhr.hotel_id
        JOIN review r ON hhr.review_id = r.id
        WHERE h.id IN (', hotel_ids, ')
        GROUP BY h.id, h.name
    ');

    -- Preparar y ejecutar la consulta
    PREPARE stmt FROM @sql;
    EXECUTE stmt;
    DEALLOCATE PREPARE stmt;
END$$

DELIMITER ;GetAvailableHotelsByCityGetAvailableHotelsByCity`db_hotelsbook`.`GetAvailableHotelsByCity`