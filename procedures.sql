-- Процедура 1. Показать активные объявления пользователя
DELIMITER //

CREATE PROCEDURE show_user_active_listings (
    IN p_user_id INT
)

BEGIN
    SELECT
        l.listing_id,
        l.title AS 'Название объявления',
        d.deal_name AS 'Тип сделки',
        l.price AS 'Цена',
        l.publication_date AS 'Дата публикации'
    FROM listing l
    INNER JOIN deal_type d
        ON l.deal_type_id = d.deal_type_id
    WHERE l.author_id = p_user_id
      AND l.status = 'ACTIVE';
END//

DELIMITER ;

-- Вызов процедуры
CALL show_user_active_listings(1);


-- Процедура 2. Поиск недвижимости по городу и типу сделки
DELIMITER //

CREATE PROCEDURE search_listing_by_city_and_deal (
    IN p_city_name VARCHAR(50),
    IN p_deal_name VARCHAR(50)
)
BEGIN
    SELECT
        l.title AS 'Объявление',
        l.price AS 'Цена',
        c.city_name AS 'Город',
        d.deal_name AS 'Тип сделки',
        CONCAT(u.first_name, ' ', u.last_name) AS 'Владелец'
    FROM listing l
    INNER JOIN deal_type d
        ON l.deal_type_id = d.deal_type_id
    INNER JOIN user u
        ON l.author_id = u.user_id
    INNER JOIN object_real_estate o
        ON l.property_id = o.property_id
    INNER JOIN address a
        ON o.property_id = a.property_id
    INNER JOIN city c
        ON a.city_id = c.city_id
    WHERE c.city_name = p_city_name
      AND d.deal_name = p_deal_name
      AND l.status = 'ACTIVE';
END //

DELIMITER ;

-- Вызов поцедуры
CALL search_listing_by_city_and_deal(
    'Москва',
    'Продажа'
);