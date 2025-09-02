CREATE TABLE malware (
    software_id INT,
    run_date DATETIME,
    malware_detected INT
);

INSERT INTO malware (software_id, run_date, malware_detected) VALUES
(1, '2025-08-25 10:00:00', 5),    -- software 1 first run
(1, '2025-08-26 10:00:00', 12),   -- software 1 latest run

(2, '2025-08-20 09:00:00', 15),   -- software 2 older run
(2, '2025-08-27 09:00:00', 20),   -- software 2 latest run

(3, '2025-08-21 08:00:00', 8),    -- software 3 older run
(3, '2025-08-22 08:00:00', 7),    -- software 3 latest run (not >=10 → exclude)

(4, '2025-08-20 12:00:00', 25),   -- software 4 run 1
(4, '2025-08-22 12:00:00', 18),   -- software 4 run 2
(4, '2025-08-28 12:00:00', 30);   -- software 4 latest run

/*
+-------------+------------------+-------------------------------+
| software_id | latest_detected  | difference_from_prev_run      |
+-------------+------------------+-------------------------------+
|     1       |       12         |            7                  |
|     2       |       20         |            5                  |
|     4       |       30         |           12                  |
+-------------+------------------+-------------------------------+
*/

select * from malware;

WITH ranked_runs AS (
    SELECT 
        software_id,
        run_date,
        malware_detected,
        ROW_NUMBER() OVER (PARTITION BY software_id ORDER BY run_date DESC) AS run_rank
    FROM malware
),
filtered AS (
    SELECT 
        software_id,
        MAX(CASE WHEN run_rank = 1 THEN malware_detected END) AS latest_detected,
        MAX(CASE WHEN run_rank = 2 THEN malware_detected END) AS second_latest_detected
    FROM ranked_runs
    WHERE run_rank <= 2
    GROUP BY software_id
)
SELECT 
    software_id,
    latest_detected,
    second_latest_detected,
    latest_detected - second_latest_detected AS malware_diff
FROM filtered
WHERE latest_detected >= 10 AND second_latest_detected IS NOT NULL;





WITH ranked_runs AS (
    SELECT
        software_id,
        run_date,
        malware_detected,
        ROW_NUMBER() OVER (PARTITION BY software_id ORDER BY run_date DESC) AS rn,
        LAG(malware_detected) OVER (PARTITION BY software_id ORDER BY run_date DESC) AS prev_detected
    FROM malware
)
SELECT
    software_id,
    malware_detected AS latest_detected,
    (malware_detected - prev_detected) AS difference_from_prev_run
FROM ranked_runs
WHERE rn = 1                  -- latest run only
  AND prev_detected IS NOT NULL -- must have at least 2 runs
  AND malware_detected >= 10   -- latest run must detect at least 10
ORDER BY software_id;
