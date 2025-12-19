do $$
	DECLARE translation_id translation.id%TYPE;
	DECLARE translation_id_2 translation.id%TYPE;
	DECLARE translation_id_3 translation.id%TYPE;
	DECLARE move_quit_workout_feedback_id move_quit_workout_feedback.id%TYPE;
begin
	INSERT INTO translation (language, text)
	VALUES ('en','Too Hard')
	RETURNING id INTO translation_id;

	INSERT INTO translation (language, text)
	VALUES ('de','Too Hard')
	RETURNING id INTO translation_id_2;

	INSERT INTO translation (language, text)
	VALUES ('fr','Too Hard')
	RETURNING id INTO translation_id_3;

	INSERT INTO move_quit_workout_feedback (value, index)
	VALUES ('TOO_HARD', 0)
	RETURNING id INTO move_quit_workout_feedback_id;

	INSERT INTO move_quit_workout_feedback_name_translation (move_quit_workout_feedback_id, translation_id)
	VALUES (move_quit_workout_feedback_id, translation_id);
	INSERT INTO move_quit_workout_feedback_name_translation (move_quit_workout_feedback_id, translation_id)
	VALUES (move_quit_workout_feedback_id, translation_id_2);
	INSERT INTO move_quit_workout_feedback_name_translation (move_quit_workout_feedback_id, translation_id)
	VALUES (move_quit_workout_feedback_id, translation_id_3);

	INSERT INTO translation (language, text)
	VALUES ('en','Not Interested')
	RETURNING id INTO translation_id;

	INSERT INTO translation (language, text)
	VALUES ('de','Not Interested')
	RETURNING id INTO translation_id_2;

	INSERT INTO translation (language, text)
	VALUES ('fr','Not Interested')
	RETURNING id INTO translation_id_3;

	INSERT INTO move_quit_workout_feedback (value, index)
	VALUES ('NOT_INTERESTED', 1)
	RETURNING id INTO move_quit_workout_feedback_id;

	INSERT INTO move_quit_workout_feedback_name_translation (move_quit_workout_feedback_id, translation_id)
	VALUES (move_quit_workout_feedback_id, translation_id);
	INSERT INTO move_quit_workout_feedback_name_translation (move_quit_workout_feedback_id, translation_id)
	VALUES (move_quit_workout_feedback_id, translation_id_2);
	INSERT INTO move_quit_workout_feedback_name_translation (move_quit_workout_feedback_id, translation_id)
	VALUES (move_quit_workout_feedback_id, translation_id_3);

	INSERT INTO translation (language, text)
	VALUES ('en','Feeling Tired')
	RETURNING id INTO translation_id;

	INSERT INTO translation (language, text)
	VALUES ('de','Feeling Tired')
	RETURNING id INTO translation_id_2;

	INSERT INTO translation (language, text)
	VALUES ('fr','Feeling Tired')
	RETURNING id INTO translation_id_3;

	INSERT INTO move_quit_workout_feedback (value, index)
	VALUES ('FEELING_TIRED', 2)
	RETURNING id INTO move_quit_workout_feedback_id;

	INSERT INTO move_quit_workout_feedback_name_translation (move_quit_workout_feedback_id, translation_id)
	VALUES (move_quit_workout_feedback_id, translation_id);
	INSERT INTO move_quit_workout_feedback_name_translation (move_quit_workout_feedback_id, translation_id)
	VALUES (move_quit_workout_feedback_id, translation_id_2);
	INSERT INTO move_quit_workout_feedback_name_translation (move_quit_workout_feedback_id, translation_id)
	VALUES (move_quit_workout_feedback_id, translation_id_3);

	INSERT INTO translation (language, text)
	VALUES ('en','Technical Issue')
	RETURNING id INTO translation_id;

	INSERT INTO translation (language, text)
	VALUES ('de','Technical Issue')
	RETURNING id INTO translation_id_2;

	INSERT INTO translation (language, text)
	VALUES ('fr','Technical Issue')
	RETURNING id INTO translation_id_3;

	INSERT INTO move_quit_workout_feedback (value, index)
	VALUES ('TECHNICAL_ISSUE', 3)
	RETURNING id INTO move_quit_workout_feedback_id;

	INSERT INTO move_quit_workout_feedback_name_translation (move_quit_workout_feedback_id, translation_id)
	VALUES (move_quit_workout_feedback_id, translation_id);
	INSERT INTO move_quit_workout_feedback_name_translation (move_quit_workout_feedback_id, translation_id)
	VALUES (move_quit_workout_feedback_id, translation_id_2);
	INSERT INTO move_quit_workout_feedback_name_translation (move_quit_workout_feedback_id, translation_id)
	VALUES (move_quit_workout_feedback_id, translation_id_3);

	INSERT INTO translation (language, text)
	VALUES ('en','Other')
	RETURNING id INTO translation_id;

	INSERT INTO translation (language, text)
	VALUES ('de','Other')
	RETURNING id INTO translation_id_2;

	INSERT INTO translation (language, text)
	VALUES ('fr','Other')
	RETURNING id INTO translation_id_3;

	INSERT INTO move_quit_workout_feedback (value, index)
	VALUES ('OTHER', 4)
	RETURNING id INTO move_quit_workout_feedback_id;

	INSERT INTO move_quit_workout_feedback_name_translation (move_quit_workout_feedback_id, translation_id)
	VALUES (move_quit_workout_feedback_id, translation_id);
	INSERT INTO move_quit_workout_feedback_name_translation (move_quit_workout_feedback_id, translation_id)
	VALUES (move_quit_workout_feedback_id, translation_id_2);
	INSERT INTO move_quit_workout_feedback_name_translation (move_quit_workout_feedback_id, translation_id)
	VALUES (move_quit_workout_feedback_id, translation_id_3);

end $$;