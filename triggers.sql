
-- Триггер 1. Добавление просмотра объявлению
DELIMITER //

CREATE TRIGGER add_views
AFTER INSERT
ON view_listing
FOR EACH ROW

BEGIN
    UPDATE listing
    SET views_count = views_count + 1
    WHERE listing_id = NEW.listing_id;
END//

DELIMITER ;

-- тест
INSERT INTO view_listing (
    listing_id,
    user_id
)
VALUES (1, 3);

-- Триггер 2. Сохранение истории цены
drop trigger save_price_history;

DELIMITER //

CREATE TRIGGER save_price_history
AFTER UPDATE
ON listing
FOR EACH ROW

BEGIN
    IF OLD.price <> NEW.price THEN
        INSERT INTO price_history (
            listing_id,
            old_price,
            new_price,
            changed_at
        )
        VALUES (
            NEW.listing_id,
            OLD.price,
            NEW.price,
            NOW()
        );
    END IF;
END //

DELIMITER ;
-- тест
UPDATE listing
SET price = 14500000
WHERE listing_id = 2;