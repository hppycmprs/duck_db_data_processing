CREATE SCHEMA IF NOT EXISTS staging;

CREATE TABLE IF NOT EXISTS staging.schedules AS (
    SELECT * FROM read_csv_auto('data/train_schedules.csv')
);

CREATE TABLE IF NOT EXISTS staging.holidays AS (
    SELECT * FROM read_csv_auto('data/sweden_holidays.csv')
);