-- Показывает **только план выполнения**, **спрогнозированный оптимизатором**, **без фактического запуска запроса**.
EXPLAIN SELECT * FROM users WHERE name like 'TestUser_61%';

-- **Фактически выполняет запрос** и показывает **сравнение плана и реальности**.
`EXPLAIN ANALYZE SELECT * FROM users WHERE name LIKE 'TestUser_61%';`

-- То же, что `EXPLAIN ANALYZE`, **плюс детали о работе с памятью и диском**.
`EXPLAIN (ANALYZE, BUFFERS) SELECT * FROM users WHERE name LIKE 'TestUser_61%';`