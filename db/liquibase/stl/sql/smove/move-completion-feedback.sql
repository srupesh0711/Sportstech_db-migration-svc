do $$
	DECLARE translation_id translation.id%TYPE;
	DECLARE translation_id_2 translation.id%TYPE;
	DECLARE translation_id_3 translation.id%TYPE;
	DECLARE move_complete_workout_feedback_id move_complete_workout_feedback.id%TYPE;
begin
	INSERT INTO translation (language, text)
	VALUES ('en','TOO EASY')
	RETURNING id INTO translation_id;

	INSERT INTO translation (language, text)
	VALUES ('de','TOO EASY')
	RETURNING id INTO translation_id_2;

	INSERT INTO translation (language, text)
	VALUES ('fr','TOO EASY')
	RETURNING id INTO translation_id_3;

	INSERT INTO move_complete_workout_feedback (value, score, index)
	VALUES ('TOO_EASY', 1, 1)
	RETURNING id INTO move_complete_workout_feedback_id;

	INSERT INTO move_complete_workout_feedback_name_translation (move_complete_workout_feedback_id, translation_id)
	VALUES (move_complete_workout_feedback_id, translation_id);
	INSERT INTO move_complete_workout_feedback_name_translation (move_complete_workout_feedback_id, translation_id)
	VALUES (move_complete_workout_feedback_id, translation_id_2);
	INSERT INTO move_complete_workout_feedback_name_translation (move_complete_workout_feedback_id, translation_id)
	VALUES (move_complete_workout_feedback_id, translation_id_3);

	INSERT INTO translation (language, text)
	VALUES ('en','PERFECT')
	RETURNING id INTO translation_id;

	INSERT INTO translation (language, text)
	VALUES ('de','PERFECT')
	RETURNING id INTO translation_id_2;

	INSERT INTO translation (language, text)
	VALUES ('fr','PERFECT')
	RETURNING id INTO translation_id_3;

	INSERT INTO move_complete_workout_feedback (value, score, index)
	VALUES ('PERFECT', 3, 2)
	RETURNING id INTO move_complete_workout_feedback_id;

	INSERT INTO move_complete_workout_feedback_name_translation (move_complete_workout_feedback_id, translation_id)
	VALUES (move_complete_workout_feedback_id, translation_id);
	INSERT INTO move_complete_workout_feedback_name_translation (move_complete_workout_feedback_id, translation_id)
	VALUES (move_complete_workout_feedback_id, translation_id_2);
	INSERT INTO move_complete_workout_feedback_name_translation (move_complete_workout_feedback_id, translation_id)
	VALUES (move_complete_workout_feedback_id, translation_id_3);

	INSERT INTO translation (language, text)
	VALUES ('en','TOO HARD')
	RETURNING id INTO translation_id;

	INSERT INTO translation (language, text)
	VALUES ('de','TOO HARD')
	RETURNING id INTO translation_id_2;

	INSERT INTO translation (language, text)
	VALUES ('fr','TOO HARD')
	RETURNING id INTO translation_id_3;

	INSERT INTO move_complete_workout_feedback (value, score, index)
	VALUES ('TOO_HARD', 5, 3)
	RETURNING id INTO move_complete_workout_feedback_id;

	INSERT INTO move_complete_workout_feedback_name_translation (move_complete_workout_feedback_id, translation_id)
	VALUES (move_complete_workout_feedback_id, translation_id);
	INSERT INTO move_complete_workout_feedback_name_translation (move_complete_workout_feedback_id, translation_id)
	VALUES (move_complete_workout_feedback_id, translation_id_2);
	INSERT INTO move_complete_workout_feedback_name_translation (move_complete_workout_feedback_id, translation_id)
	VALUES (move_complete_workout_feedback_id, translation_id_3);

end $$;