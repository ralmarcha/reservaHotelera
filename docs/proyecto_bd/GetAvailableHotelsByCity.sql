CREATE DEFINER=`root`@`localhost` PROCEDURE `GetAvailableHotelsByCity`(
    IN start_date DATE,
    IN end_date DATE,
    IN city_id INT
)
BEGIN
    SELECT h.id, h.name, h.price, h.description, h.picture, a.street, a.number, c.name as city_name
    FROM hotel h
    JOIN address a ON h.address_id = a.id
    JOIN city c ON a.city_id = c.id
    LEFT JOIN reservation_has_hotel r_h ON h.id = r_h.hotel_id
    LEFT JOIN reservation r ON r_h.reservation_id = r.id
    WHERE c.id = city_id
      AND (r.date_in IS NULL OR r.date_out IS NULL OR r.date_in > end_date OR r.date_out < start_date);
END