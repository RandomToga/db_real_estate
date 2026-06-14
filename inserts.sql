USE real_estate;

-- ROLE_OF_USER
INSERT INTO role_of_user (role_name) VALUES
('Администратор'),
('Пользователь'),
('Риелтор'),
('Модератор'),
('Владелец'),
('Агент'),
('Гость');

-- USER
INSERT INTO user (
    email, phone, password_hash,
    last_name, first_name,
    birth_date, status,
    role_id, avatar_url, rating
) VALUES
('lanesecret@mail.ru', '+79990000001', 'hash1', 'Синнер', 'Лэйн', '2006-05-12', 'ACTIVE', 2, 'https://site.ru/avatar1.jpg', 4.80),
('cutebakugo@mail.ru', '+79990000002', 'hash2', 'Бакуго', 'Кацуки', '1995-08-21', 'ACTIVE', 3, 'https://site.ru/avatar2.jpg', 4.50),
('shotochka@mail.ru', '+79990000003', 'hash3', 'Тодороки', 'Шото', '1988-01-10', 'BLOCKED', 2, 'https://site.ru/avatar3.jpg', 3.90),
('naruto@mail.ru', '+79990000004', 'hash4', 'Узумаки', 'Наруто', '1993-11-03', 'ACTIVE', 5, 'https://site.ru/avatar4.jpg', 5.00),
('megumi@mail.ru', '+79990000005', 'hash5', 'Фушигуро', 'Мегуми', '1985-02-14', 'DELETED', 6, 'https://site.ru/avatar5.jpg', 2.50),
('itadori@mail.ru', '+79990000006', 'hash6', 'Итадори', 'Юджи', '1998-07-19', 'ACTIVE', 2, 'https://site.ru/avatar6.jpg', 4.20),
('fedorov@mail.ru', '+79990000007', 'hash7', 'Федоров', 'Алексей', '1991-09-09', 'ACTIVE', 4, 'https://site.ru/avatar7.jpg', 4.70);

-- SUBSCRIPTION
INSERT INTO subscription (user_id, search_query) VALUES
(1, 'Квартира Москва'),
(2, 'Студия Санкт-Петербург'),
(3, 'Дом Подмосковье'),
(4, 'Новостройки Казань'),
(5, 'Аренда квартиры'),
(6, 'Коммерческая недвижимость'),
(7, 'Квартира рядом с метро');

-- COUNTRY
INSERT INTO country (country_name) VALUES
('Россия'),
('Беларусь'),
('Казахстан'),
('Армения'),
('Грузия'),
('Узбекистан'),
('Киргизия');

-- CITY
INSERT INTO city (city_name) VALUES
('Москва'),
('Санкт-Петербург'),
('Казань'),
('Новосибирск'),
('Екатеринбург'),
('Минск'),
('Алматы');

-- DISTRICT
INSERT INTO district (district_name) VALUES
('Центральный'),
('Советский'),
('Ленинский'),
('Октябрьский'),
('Кировский'),
('Приморский'),
('Московский');

-- METRO
INSERT INTO metro (station) VALUES
('Арбатская'),
('Тверская'),
('Площадь Ленина'),
('Горьковская'),
('Проспект Победы'),
('Сенная площадь'),
('Рассказовка');

-- TYPE_REAL_ESTATE
INSERT INTO type_real_estate (type_name) VALUES
('Квартира'),
('Дом'),
('Студия'),
('Комната'),
('Офис'),
('Коммерческое помещение'),
('Таунхаус');

-- DEVELOPER
INSERT INTO developer (name, inn, website) VALUES
('ПИК', '770123456789', 'https://pik.ru'),
('Самолет', '770123456788', 'https://samolet.ru'),
('Эталон', '770123456787', 'https://etalongroup.ru'),
('А101', '770123456786', 'https://a101.ru'),
('Донстрой', '770123456785', 'https://donstroy.ru'),
('INGRAD', '770123456784', 'https://ingrad.ru'),
('ЛСР', '770123456783', 'https://lsr.ru');

-- RESIDENTIAL_COMPLEX
INSERT INTO residential_complex (name, developer_id, description) VALUES
('ЖК Солнечный', 1, 'Современный жилой комплекс'),
('ЖК Северный', 2, 'Комплекс рядом с метро'),
('ЖК Парк Сити', 3, 'Жилье бизнес-класса'),
('ЖК Речной', 4, 'Комплекс возле реки'),
('ЖК Центральный', 5, 'Центр города'),
('ЖК Зеленый двор', 6, 'Экологичный район'),
('ЖК Лазурный', 7, 'Закрытая территория');

-- OBJECT_REAL_ESTATE
INSERT INTO object_real_estate (
    property_type_id, owner_id,
    residential_complex_id,
    cadastral_number,
    area_total, area_living,
    area_kitchen, ceiling_height,
    built_year, floor,
    floors_total, rooms_count,
    description
) VALUES
(1, 1, 1, '77:01:0001', 55.50, 32.00, 10.00, 2.70, 2018, 5, 16, 2, 'Уютная квартира'),
(2, 2, 2, '77:01:0002', 120.00, 80.00, 15.00, 3.00, 2020, 1, 2, 5, 'Загородный дом'),
(3, 3, 3, '77:01:0003', 30.00, 20.00, 5.00, 2.60, 2017, 8, 12, 1, 'Студия'),
(1, 4, 4, '77:01:0004', 70.00, 45.00, 12.00, 2.80, 2019, 10, 20, 3, 'Квартира с ремонтом'),
(5, 5, 5, '77:01:0005', 85.00, NULL, NULL, 3.20, 2015, 3, 10, 4, 'Офисное помещение'),
(6, 6, 6, '77:01:0006', 150.00, NULL, NULL, 3.50, 2021, 2, 5, 6, 'Коммерческий объект'),
(7, 7, 7, '77:01:0007', 95.00, 60.00, 14.00, 2.90, 2022, 1, 3, 4, 'Таунхаус');

-- ADDRESS
INSERT INTO address (
    property_id, country_id,
    city_id, district_id,
    street, house_number,
    apartment, latitude, longitude
) VALUES
(1, 1, 1, 1, 'Ленина', '10', '25', 55.7558000, 37.6173000),
(2, 1, 2, 2, 'Пушкина', '15', NULL, 59.9343000, 30.3351000),
(3, 1, 3, 3, 'Гагарина', '7', '12', 55.7963000, 49.1088000),
(4, 1, 4, 4, 'Мира', '20', '50', 55.0084000, 82.9357000),
(5, 1, 5, 5, 'Советская', '3', NULL, 56.8389000, 60.6057000),
(6, 1, 1, 6, 'Тверская', '11', NULL, 55.7601000, 37.6189000),
(7, 1, 2, 7, 'Невский проспект', '100', '18', 59.9311000, 30.3609000);

-- INFRASTRUCTURE
INSERT INTO infrastructure (infrastructure_name) VALUES
('Школа'),
('Больница'),
('Торговый центр'),
('Парк'),
('Детский сад'),
('Фитнес-клуб'),
('Аптека');

-- AMENITY
INSERT INTO amenity (amenity_name) VALUES
('Балкон'),
('Кондиционер'),
('Интернет'),
('Парковка'),
('Лифт'),
('Мебель'),
('Охрана');

-- DEAL_TYPE
INSERT INTO deal_type (deal_name) VALUES
('Продажа'),
('Аренда'),
('Посуточно'),
('Ипотека'),
('Обмен'),
('Субаренда'),
('Коммерческая аренда');

-- TARIFF
INSERT INTO tariff (name, price, duration_days) VALUES
('Базовый', 0.00, 30),
('Стандарт', 499.00, 30),
('Премиум', 999.00, 60),
('VIP', 1999.00, 90),
('Турбо', 299.00, 7),
('Бизнес', 4999.00, 180),
('Максимум', 9999.00, 365);

-- LISTING
INSERT INTO listing (
    property_id, author_id,
    deal_type_id, tariff_id,
    price, title,
    description, status,
    publication_date,
    expiration_tariff_date,
    expiration_date,
    views_count
) VALUES
(1, 1, 1, 2, 8500000, '2-комнатная квартира', 'Квартира в центре', 'ACTIVE', NOW(), NOW(), DATE_ADD(NOW(), INTERVAL 30 DAY), 120),
(2, 2, 1, 3, 15000000, 'Загородный дом', 'Дом с участком', 'ACTIVE', NOW(), NOW(), DATE_ADD(NOW(), INTERVAL 60 DAY), 80),
(3, 3, 2, 1, 35000, 'Студия в аренду', 'Сдается студия', 'ACTIVE', NOW(), NOW(), DATE_ADD(NOW(), INTERVAL 30 DAY), 40),
(4, 4, 1, 4, 12000000, '3-комнатная квартира', 'Квартира с ремонтом', 'ACTIVE', NOW(), NOW(), DATE_ADD(NOW(), INTERVAL 90 DAY), 200),
(5, 5, 7, 5, 95000, 'Офис в центре', 'Коммерческое помещение', 'DRAFT', NOW(), NOW(), DATE_ADD(NOW(), INTERVAL 7 DAY), 15),
(6, 6, 1, 6, 25000000, 'Торговое помещение', 'Для бизнеса', 'ARCHIVED', NOW(), NOW(), DATE_ADD(NOW(), INTERVAL 180 DAY), 300),
(7, 7, 1, 7, 18000000, 'Таунхаус', 'Таунхаус с парковкой', 'ACTIVE', NOW(), NOW(), DATE_ADD(NOW(), INTERVAL 365 DAY), 75);

-- FAVORITE
INSERT INTO favorite (user_id, listing_id) VALUES
(1, 2),
(2, 1),
(3, 4),
(4, 3),
(5, 6),
(6, 7),
(7, 5);

-- VIEW_LISTING
INSERT INTO view_listing (listing_id, user_id) VALUES
(1, 2),
(1, 3),
(2, 1),
(3, 4),
(4, 5),
(5, 6),
(6, 7);

-- REVIEW
INSERT INTO review (
    author_user_id,
    target_user_id,
    rating,
    review_text
) VALUES
(1, 2, 5, 'Отличный продавец'),
(2, 1, 4, 'Быстро отвечает'),
(3, 4, 3, 'Среднее качество'),
(4, 5, 5, 'Все понравилось'),
(5, 6, 2, 'Есть недостатки'),
(6, 7, 4, 'Хороший пользователь'),
(7, 1, 5, 'Рекомендую');

-- PHOTO
INSERT INTO photo (
    listing_id,
    file_url,
    sort_order,
    is_main
) VALUES
(1, 'https://site.ru/photo1.jpg', 1, TRUE),
(2, 'https://site.ru/photo2.jpg', 1, TRUE),
(3, 'https://site.ru/photo3.jpg', 1, TRUE),
(4, 'https://site.ru/photo4.jpg', 1, TRUE),
(5, 'https://site.ru/photo5.jpg', 1, TRUE),
(6, 'https://site.ru/photo6.jpg', 1, TRUE),
(7, 'https://site.ru/photo7.jpg', 1, TRUE);

-- PRICE_HISTORY
INSERT INTO price_history (
    listing_id,
    old_price,
    new_price
) VALUES
(1, 9000000, 8500000),
(2, 16000000, 15000000),
(3, 40000, 35000),
(4, 12500000, 12000000),
(5, 100000, 95000),
(6, 27000000, 25000000),
(7, 19000000, 18000000);

-- PAYMENT
INSERT INTO payment (
    user_id,
    listing_id,
    tariff_id,
    amount,
    payment_status
) VALUES
(1, 1, 2, 499.00, 'PAID'),
(2, 2, 3, 999.00, 'PAID'),
(3, 3, 1, 0.00, 'PAID'),
(4, 4, 4, 1999.00, 'PAID'),
(5, 5, 5, 299.00, 'FAILED'),
(6, 6, 6, 4999.00, 'PENDING'),
(7, 7, 7, 9999.00, 'PAID');

-- CHAT
INSERT INTO chat (
    listing_id,
    user1_id,
    user2_id
) VALUES
(1, 1, 2),
(2, 2, 3),
(3, 3, 4),
(4, 4, 5),
(5, 5, 6),
(6, 6, 7),
(7, 7, 1);

-- MESSAGE
INSERT INTO message (
    chat_id,
    sender_id,
    message_text,
    is_read
) VALUES
(1, 1, 'Здравствуйте, объект актуален?', TRUE),
(2, 2, 'Можно посмотреть квартиру?', TRUE),
(3, 3, 'Когда можно заселиться?', FALSE),
(4, 4, 'Есть ли парковка?', TRUE),
(5, 5, 'Интересует аренда', FALSE),
(6, 6, 'Отправьте документы', TRUE),
(7, 7, 'Спасибо за информацию', TRUE);

-- M2M_ADDRESS_METRO
INSERT INTO m2m_address_metro (
    address_id,
    metro_id,
    distance_minutes
) VALUES
(1, 1, 5),
(2, 2, 10),
(3, 3, 7),
(4, 4, 12),
(5, 5, 15),
(6, 6, 3),
(7, 7, 8);

-- M2M_OBJECT_AMENITY
INSERT INTO m2m_object_amenity (
    property_id,
    amenity_id
) VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 5),
(6, 6),
(7, 7);

-- M2M_OBJECT_INFRASTRUCTURE
INSERT INTO m2m_object_infrastructure (
    property_id,
    infrastructure_id,
    distance_meters
) VALUES
(1, 1, 300),
(2, 2, 500),
(3, 3, 200),
(4, 4, 150),
(5, 5, 700),
(6, 6, 1000),
(7, 7, 250);