-- Решение заданий по ClickHouse

-- 1. Создание таблицы
-- TODO: скопируйте и доработайте CREATE TABLE из schema.sql
CREATE TABLE IF NOT EXISTS server_logs
(
    timestamp        DateTime,
    user_id          UInt32,
    endpoint         String,
    response_time_ms UInt32,
    status_code      UInt16
) ENGINE = MergeTree()
      ORDER BY (timestamp);


-- 2. Загрузка данных из CSV
-- Подсказка: можно использовать clickhouse-client с параметром --query
-- Пример команды (выполняется в терминале):
-- cat server_logs.csv | clickhouse-client --query="INSERT INTO server_logs FORMAT CSVWithNames"


-- 3. Запрос: Топ-5 самых медленных endpoint'ов (по среднему времени ответа)
-- TODO: напишите SELECT запрос
select endpoint, round(avg(response_time_ms)) -- не совсем понял почему можно не округлять, без округления выглядит некрасиво. Сделал округление до целого
from server_logs
group by endpoint
order by 2 desc
limit 5;


-- 4. Запрос: Количество запросов по часам за весь период в логах
-- TODO: напишите SELECT запрос с использованием функции toHour() или formatDateTime()
select toHour(timestamp), count(timestamp)
from server_logs
group by toHour(timestamp)
order by 1;


-- 5. Запрос: Процент ошибок (status_code >= 400) для каждого endpoint'а
-- TODO: напишите SELECT запрос с вычислением процента ошибок
select endpoint,
       round(error_count * 100.0 / total_requests, 2) as error_percentage
from (
         select endpoint, count(*) as total_requests, countIf(status_code >= 400) as error_count
         from server_logs
         group by endpoint) as stats
order by error_percentage desc;
