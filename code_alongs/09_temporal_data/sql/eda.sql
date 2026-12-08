FROM staging.holidays;

FROM staging.schedules;

-- 1. plocka ut alla tåg som kommer i tid
-- 2. alla tåg som är försenade mer än 60 min
-- 3. alla tåg med passagerare lägre än 150
-- 4. alla tåg som kommit före sin tid
-- 5. plocka ut alla rutter där Göteborg är med