-- Демо-БД Postgres Pro, версия от 01.09.2025, данные за три месяца.
SET search_path TO bookings, public;
SET TIME ZONE 'UTC';

-- 1. Московские аэропорты.
SELECT *
FROM airports_data
WHERE city->>'ru' = 'Москва';

-- 2. По условию используется 'Aerobus%'. В демобазе это даёт 0 строк.
-- Для четырёх моделей из справочника замените шаблон на 'Airbus%'.
SELECT *
FROM airplanes_data
WHERE model->>'en' LIKE 'Aerobus%'
ORDER BY range;

-- 3. Результат этого запроса сохраняется в pgadmin.csv.
-- У одного номера маршрута бывает несколько периодов действия.
-- По условию соединяем таблицы только по номеру, повторы сохраняем.
SELECT r.route_no,
       r.departure_airport,
       r.arrival_airport,
       a.airport_name->>'ru' AS departure_airport_name,
       f.actual_arrival
FROM routes AS r
JOIN airports_data AS a ON a.airport_code = r.departure_airport
JOIN flights AS f ON f.route_no = r.route_no
WHERE status = 'Arrived'
ORDER BY f.actual_arrival DESC
LIMIT 20;
