desc staging.holidays;

SELECT 
    date, 
    date + INTERVAL 5 DAYS AS add_5_days, 
    date + INTERVAL 1 MONTHS as add_1_month,
    date - INTERVAL 2 YEARS AS sub_2_years,
    "Holiday Name (Swedish)" 
FROM staging.holidays;

SELECT *,
    TODAY() as today,
    DATE_DIFF('day', date, today) as days_since
FROM staging.holidays;

SELECT DATE_DIFF('day', today(), '2026-12-24');

-- date -> str
SELECT
    date,
    strftime(date, '%d/%m/%Y') AS format1,
    strftime(date, '%Y/%m/%d') AS format2,
    strftime(date, '%-d %b %Y') AS format3,
FROM staging.holidays;

-- str -> date
SELECT
    christmas,
    TYPEOF(christmas),
    strptime(christma, '%-y-%m/%d')::DATE AS christmas_date
FROM
(SELECT '26-12/24' AS christmas);
