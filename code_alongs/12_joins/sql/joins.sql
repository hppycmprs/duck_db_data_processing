FROM
    plants;

FROM
    plant_care;

SELECT
    p.plant_id,
    p.plant_name,
    p.type,
    pc.water_schedule,
    pc.sunlight
FROM
    plants p
    LEFT JOIN plant_care pc ON pc.plant_id = p.plant_id;

SELECT
    p.plant_id,
    p.plant_name,
    p.type,
    pc.water_schedule,
    pc.sunlight
FROM
    plants p
    RIGHT JOIN plant_care pc ON pc.plant_id = p.plant_id;

SELECT
    p.plant_id,
    p.plant_name,
    p.type,
    pc.water_schedule,
    pc.sunlight
FROM
    plant_care pc
    LEFT JOIN plants p ON pc.plant_id = p.plant_id;

SELECT
    p.plant_id,
    p.plant_name,
    p.type,
    pc.water_schedule,
    pc.sunlight
FROM
    plant_care pc
    INNER JOIN plants p ON pc.plant_id = p.plant_id;


SELECT
    p.plant_id,
    p.plant_name,
    p.type,
    pc.water_schedule,
    pc.sunlight
FROM
    plant_care pc
    JOIN plants p ON pc.plant_id = p.plant_id; -- just JOIN -> INNER JOIN



SELECT
    p.plant_id,
    p.plant_name,
    p.type,
    pc.water_schedule,
    pc.sunlight
FROM
    plant_care pc
    FULL JOIN plants p ON pc.plant_id = p.plant_id;


SELECT
    p.plant_id,
    p.plant_name,
    p.type,
    pc.water_schedule,
    pc.sunlight
FROM
    plant_care pc
    CROSS JOIN plants p;