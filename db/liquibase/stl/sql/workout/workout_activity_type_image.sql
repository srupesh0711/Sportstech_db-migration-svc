

-- Running Icon
INSERT INTO workout_activity_type_icon_image (type, workout_activity_type_id, file_id)
VALUES ('icon-running', (SELECT id FROM workout_activity_type WHERE value = 'RUNNING'), (SELECT id FROM file WHERE name = 'RUNNING'));

-- Walking Icon
INSERT INTO workout_activity_type_icon_image (type, workout_activity_type_id, file_id)
VALUES ('icon-walking', (SELECT id FROM workout_activity_type WHERE value = 'WALKING'), (SELECT id FROM file WHERE name = 'WALKING'));

-- Cycling Icon
INSERT INTO workout_activity_type_icon_image (type, workout_activity_type_id, file_id)
VALUES ('icon-cycling', (SELECT id FROM workout_activity_type WHERE value = 'CYCLING'), (SELECT id FROM file WHERE name = 'CYCLING'));

-- Rowing Icon
INSERT INTO workout_activity_type_icon_image (type, workout_activity_type_id, file_id)
VALUES ('icon-rowing', (SELECT id FROM workout_activity_type WHERE value = 'ROWING'), (SELECT id FROM file WHERE name = 'ROWING'));

-- Cardio Icon
INSERT INTO workout_activity_type_icon_image (type, workout_activity_type_id, file_id)
VALUES ('icon-cardio', (SELECT id FROM workout_activity_type WHERE value = 'CARDIO'), (SELECT id FROM file WHERE name = 'CARDIO'));

-- Strength Icon
INSERT INTO workout_activity_type_icon_image (type, workout_activity_type_id, file_id)
VALUES ('icon-strength', (SELECT id FROM workout_activity_type WHERE value = 'STRENGTH'), (SELECT id FROM file WHERE name = 'STRENGTH'));

-- Yoga Icon
INSERT INTO workout_activity_type_icon_image (type, workout_activity_type_id, file_id)
VALUES ('icon-yoga', (SELECT id FROM workout_activity_type WHERE value = 'YOGA'), (SELECT id FROM file WHERE name = 'YOGA'));

-- Stretching Icon
INSERT INTO workout_activity_type_icon_image (type, workout_activity_type_id, file_id)
VALUES ('icon-stretching', (SELECT id FROM workout_activity_type WHERE value = 'STRETCHING'), (SELECT id FROM file WHERE name = 'STRETCHING'));

