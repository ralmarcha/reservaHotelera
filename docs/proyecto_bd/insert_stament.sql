/* insert in city table */
INSERT INTO `db_hotelsbook`.`city`(`name`,`country`) VALUES ("Mataró","España");
INSERT INTO `db_hotelsbook`.`city`(`name`,`country`) VALUES ("Rubí","España");
INSERT INTO `db_hotelsbook`.`city`(`name`,`country`) VALUES ("Abrera","España");

/* insert address table */
INSERT INTO `db_hotelsbook`.`address`(`street`,`number`,`city_id`) VALUES ( "Marina","22","1");
INSERT INTO `db_hotelsbook`.`address`(`street`,`number`,`city_id`) VALUES ( "Acera","11","2");
INSERT INTO `db_hotelsbook`.`address`(`street`,`number`,`city_id`) VALUES ( "Fleming","14","3");

/* insert hotel table */
INSERT INTO `db_hotelsbook`.`hotel`(`name`,`price`,`picture`,`description`,`address_id`) VALUES("Hostal Agua",30,"","Bonito hostal ubicado a 20 minutos de Barcelona", 1);
INSERT INTO `db_hotelsbook`.`hotel`(`name`,`price`,`picture`,`description`,`address_id`) VALUES("Albergue Piano",12,"","Albergue ubicado cerca de Barcelona", 2);
INSERT INTO `db_hotelsbook`.`hotel`(`name`,`price`,`picture`,`description`,`address_id`) VALUES("Pensión Rueda",20,"","Pensión ubicada cerca de Tarragona", 3);

/* insert tabla de servicio */
INSERT INTO `db_hotelsbook`.`service`(`nombre`)VALUES("Wifi gratis");
INSERT INTO `db_hotelsbook`.`service`(`nombre`)VALUES("Parking gratis");
INSERT INTO `db_hotelsbook`.`service`(`nombre`)VALUES("Aire acondicionado");
INSERT INTO `db_hotelsbook`.`service`(`nombre`)VALUES("Restaurante");
INSERT INTO `db_hotelsbook`.`service`(`nombre`)VALUES("Gym");

/* insert table service_has_hotel */
INSERT INTO `db_hotelsbook`.`service_has_hotel`(`service_id`,`hotel_id`,`hotel_address_id`) VALUES (1, 1, 1);
INSERT INTO `db_hotelsbook`.`service_has_hotel`(`service_id`,`hotel_id`,`hotel_address_id`) VALUES (2, 1, 1);
INSERT INTO `db_hotelsbook`.`service_has_hotel`(`service_id`,`hotel_id`,`hotel_address_id`) VALUES (3, 1, 1);
INSERT INTO `db_hotelsbook`.`service_has_hotel`(`service_id`,`hotel_id`,`hotel_address_id`) VALUES (4, 1, 1);
INSERT INTO `db_hotelsbook`.`service_has_hotel`(`service_id`,`hotel_id`,`hotel_address_id`) VALUES (5, 1, 1);
INSERT INTO `db_hotelsbook`.`service_has_hotel`(`service_id`,`hotel_id`,`hotel_address_id`) VALUES (1, 2, 2);
INSERT INTO `db_hotelsbook`.`service_has_hotel`(`service_id`,`hotel_id`,`hotel_address_id`) VALUES (2, 2, 2);
INSERT INTO `db_hotelsbook`.`service_has_hotel`(`service_id`,`hotel_id`,`hotel_address_id`) VALUES (3, 2, 2);
INSERT INTO `db_hotelsbook`.`service_has_hotel`(`service_id`,`hotel_id`,`hotel_address_id`) VALUES (4, 2, 2);
INSERT INTO `db_hotelsbook`.`service_has_hotel`(`service_id`,`hotel_id`,`hotel_address_id`) VALUES (5, 2, 2);
INSERT INTO `db_hotelsbook`.`service_has_hotel`(`service_id`,`hotel_id`,`hotel_address_id`) VALUES (1, 3, 3);
INSERT INTO `db_hotelsbook`.`service_has_hotel`(`service_id`,`hotel_id`,`hotel_address_id`) VALUES (2, 3, 3);
INSERT INTO `db_hotelsbook`.`service_has_hotel`(`service_id`,`hotel_id`,`hotel_address_id`) VALUES (3, 3, 3);
INSERT INTO `db_hotelsbook`.`service_has_hotel`(`service_id`,`hotel_id`,`hotel_address_id`) VALUES (4, 3, 3);
INSERT INTO `db_hotelsbook`.`service_has_hotel`(`service_id`,`hotel_id`,`hotel_address_id`) VALUES (5, 3, 3);

/*insert table review */
INSERT INTO `db_hotelsbook`.`review` (`calification`, `description`) VALUES (5, "Maravilloso");
INSERT INTO `db_hotelsbook`.`review` (`calification`, `description`) VALUES (4, "Excelente");
INSERT INTO `db_hotelsbook`.`review` (`calification`, `description`) VALUES (3, "Bien");
INSERT INTO `db_hotelsbook`.`review` (`calification`, `description`) VALUES (2, "Regular");
INSERT INTO `db_hotelsbook`.`review` (`calification`, `description`) VALUES (1, "Mal");

/*insert table hotel_has_review*/

INSERT INTO `db_hotelsbook`.`hotel_has_review` (`hotel_id`, `hotel_address_id`, `review_id`) VALUES (1, 1, 1);
INSERT INTO `db_hotelsbook`.`hotel_has_review` (`hotel_id`, `hotel_address_id`, `review_id`) VALUES (2, 2, 1);
INSERT INTO `db_hotelsbook`.`hotel_has_review` (`hotel_id`, `hotel_address_id`, `review_id`) VALUES (3, 3, 1);
INSERT INTO `db_hotelsbook`.`hotel_has_review` (`hotel_id`, `hotel_address_id`, `review_id`) VALUES (1, 1, 2);
INSERT INTO `db_hotelsbook`.`hotel_has_review` (`hotel_id`, `hotel_address_id`, `review_id`) VALUES (2, 2, 2);
INSERT INTO `db_hotelsbook`.`hotel_has_review` (`hotel_id`, `hotel_address_id`, `review_id`) VALUES (3, 3, 2);

/* insert table room */
INSERT INTO `db_hotelsbook`.`room`(`number`, `description`, `number_passenger`) VALUES (21,"Habitación cuádruple", 4);
INSERT INTO `db_hotelsbook`.`room`(`number`, `description`, `number_passenger`) VALUES (45,"Habitación doble", 2);
INSERT INTO `db_hotelsbook`.`room`(`number`, `description`, `number_passenger`) VALUES (2,"Habitación triple", 3);
INSERT INTO `db_hotelsbook`.`room`(`number`, `description`, `number_passenger`) VALUES (13,"Habitación familiar", 4);

/*insert table reservation*/
INSERT INTO `db_hotelsbook`.`reservation` (`date_in`, `date_out`, `room_id`)VALUES ("2025-10-09", "2025-10-16", 1);
INSERT INTO `db_hotelsbook`.`reservation` (`date_in`, `date_out`, `room_id`)VALUES ("2025-12-12", "2025-12-16", 3);
INSERT INTO `db_hotelsbook`.`reservation` (`date_in`, `date_out`, `room_id`)VALUES ("2025-09-18", "2025-09-21", 2);

/*insert table reservation_has_hotel*/
INSERT INTO `db_hotelsbook`.`reservation_has_hotel` (`reservation_id`, `hotel_id`, `hotel_address_id`) VALUES (1,1,1);
