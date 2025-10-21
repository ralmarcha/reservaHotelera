DELIMITER $$

CREATE DEFINER=`root`@`localhost` PROCEDURE `GetServicesByHotels`(IN hotelIds TEXT)
BEGIN
    -- Crear una consulta dinámica
    SET @query = CONCAT(
        'SELECT h.id AS hotel_id, h.name AS hotel_name, s.nombre AS service_name, s.id AS service_id
         FROM hotel h
         JOIN service_has_hotel shh ON h.id = shh.hotel_id
         JOIN service s ON shh.service_id = s.id
         WHERE h.id IN (', hotelIds, ')
         ORDER BY h.id, s.nombre;'
    );
    
    -- Ejecutar la consulta dinámica
    PREPARE stmt FROM @query;
    EXECUTE stmt;
    DEALLOCATE PREPARE stmt;
END$$

DELIMITER ;