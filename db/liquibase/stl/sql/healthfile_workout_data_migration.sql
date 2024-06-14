
-- Step 1: Calculate averages and get the last values
WITH joined_table AS (
    SELECT
        s.session_id,
        s.user_id,
        s.start_time,
        s.end_time,
        w.id AS workout_id,
        st.created_by,
        st.created_date,
        st.workout_hostory_id,
        st.bpm,
        st.calories,
        st.distance,
        st.elapsed_time,
        st.frequency,
        st.incline,
        st.pace,
        st.power_consumption,
        st.resistance,
        st.speed,
        st."time",
        st.rpm,
        st.spm
    FROM
        workout_history_data st
    JOIN
        workout_history s ON st.workout_hostory_id = s.id
    JOIN
    	workout w ON w.id = s.workout_id
	), 
	avg_cte AS (
    SELECT
	     session_id,
	     user_id,
	     start_time,
	     end_time,
	     workout_id,
		 ROUND(AVG(bpm), 2) AS bpm,
	     ROUND(AVG(frequency), 2) AS frequency,
	     ROUND(AVG(incline), 2) AS incline,
	     ROUND(AVG(pace), 2) AS pace,
	     ROUND(AVG(resistance), 2) AS resistance,
	     ROUND(AVG(rpm), 2) AS rpm,
	     ROUND(AVG(speed), 2) AS speed,
	     ROUND(AVG(spm), 2) AS spm
    FROM
        joined_table
    GROUP BY
        session_id, user_id, start_time, end_time, workout_id
),
last_value_cte AS (
    SELECT
        session_id,
        calories,
   		distance,
    	elapsed_time,
    	power_consumption,
        ROW_NUMBER() OVER (PARTITION BY session_id ORDER BY time DESC) AS row_num
    FROM
        joined_table
)

-- Step 2: Insert the results into the target table
INSERT INTO health_file_data (created_date, user_id, source, source_type, activity_name, activity_id, start_time, end_time, calories, speed, distance, duration, steps, pace, avg_bpm, power_consumption, resistance, frequency, incline,rpm, spm)
SELECT
	 NOW(),
	 a.user_id,
    'WORKOUT_HISTORY',
    'INTERNAL',
    a.workout_id,
    a.session_id,
    a.start_time,
    a.end_time,
    l.calories,
    a.speed,
    l.distance,
    l.elapsed_time,
    0.0,
    a.pace,
    a.bpm,
    l.power_consumption,
    a.resistance,
    a.frequency,
    a.incline,
    a.rpm,
    a.spm
FROM
    avg_cte a
JOIN
    last_value_cte l
ON
    a.session_id = l.session_id
WHERE
    l.row_num = 1;