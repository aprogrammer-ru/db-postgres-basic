/*
1. Создать таблицу
Примечание: SERIAL автоматически создаёт SEQUENCE и связывает его с полем id
*/
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    age INTEGER CHECK (age >= 0 AND age <= 150),
    email VARCHAR(255) UNIQUE
);


/*
2. Наполнить 1млн записями
generate_series(1, 1000000) генерирует 1 млн строк с числами от 1 до 1 000 000.
random() * 100 даёт случайный возраст от 0 до 99.
*/

INSERT INTO users (name, age, email)
SELECT
    'TestUser_' || g.id AS name,
    (random() * 100)::INTEGER AS age,
    'user_' || g.id || '@example.com' AS email
FROM generate_series(1, 1000000) AS g(id);


-- 3. Создание индекса на поле name
CREATE INDEX idx_users_name ON users (name);

-- 4. Создание составного индекса
CREATE INDEX idx_users_name_age ON users (name, age);

-- 5. Удаление индекса
DROP INDEX IF EXISTS idx_users_name;

-- 6. Посмотреть все индексы в таблице
   SELECT
    indexname,
    indexdef
FROM
    pg_indexes
WHERE
    tablename = 'users';

-- 7. Поиск по вхождению строки
SELECT * FROM users WHERE name LIKE 'TestUser_61%';
SELECT * FROM users WHERE name ILIKE 'testuser_61%'; --регистронезависимый

-- 8. Поиск по регулярному выражению
SELECT * FROM users WHERE name ~ '^TestUser_61.{2}$';
SELECT * FROM users WHERE name ~* '^TestUser_61.{2}$'; --регистронезависимый