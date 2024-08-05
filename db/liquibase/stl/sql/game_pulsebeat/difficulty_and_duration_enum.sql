do $$
	DECLARE en_translation_id translation.id%TYPE;
	DECLARE de_translation_id translation.id%TYPE;
	DECLARE en_desc_translation_id translation.id%TYPE;
	DECLARE de_desc_translation_id translation.id%TYPE;
	DECLARE difficulty_id game_pb_difficulty_enum.id%TYPE;
	DECLARE duration_id game_pb_duration_enum.id%TYPE;
begin
	-- Duration 10 Min
	INSERT INTO translation (language, text)
	VALUES
	('en','10 Min')
	RETURNING id INTO en_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','10 Min')
	RETURNING id INTO de_translation_id;

	INSERT INTO translation (language, text)
	VALUES
	('en','10 Minutes Ride.')
	RETURNING id INTO en_desc_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','10 Minutes Ride.')
	RETURNING id INTO de_desc_translation_id;
 
	INSERT INTO game_pb_duration_enum (value, index)
	VALUES ('TEN_MIN',0)
	RETURNING id INTO duration_id;
 
	INSERT INTO game_pb_duration_enum_name_tln (game_pb_duration_enum_id, translation_id)
	VALUES (duration_id, en_translation_id);
	INSERT INTO game_pb_duration_enum_name_tln (game_pb_duration_enum_id, translation_id)
	VALUES (duration_id, de_translation_id);
	
	INSERT INTO game_pb_duration_enum_description_tln (game_pb_duration_enum_id, translation_id)
	VALUES (duration_id, en_desc_translation_id);
	INSERT INTO game_pb_duration_enum_description_tln (game_pb_duration_enum_id, translation_id)
	VALUES (duration_id, de_desc_translation_id);

	-- Duration 20 Min
	INSERT INTO translation (language, text)
	VALUES
	('en','20 Min')
	RETURNING id INTO en_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','20 Min')
	RETURNING id INTO de_translation_id;

	INSERT INTO translation (language, text)
	VALUES
	('en','20 Minutes Ride.')
	RETURNING id INTO en_desc_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','20 Minutes Ride.')
	RETURNING id INTO de_desc_translation_id;
 
	INSERT INTO game_pb_duration_enum (value, index)
	VALUES ('TWENTY_MIN',1)
	RETURNING id INTO duration_id;
 
	INSERT INTO game_pb_duration_enum_name_tln (game_pb_duration_enum_id, translation_id)
	VALUES (duration_id, en_translation_id);
	INSERT INTO game_pb_duration_enum_name_tln (game_pb_duration_enum_id, translation_id)
	VALUES (duration_id, de_translation_id);
	
	INSERT INTO game_pb_duration_enum_description_tln (game_pb_duration_enum_id, translation_id)
	VALUES (duration_id, en_desc_translation_id);
	INSERT INTO game_pb_duration_enum_description_tln (game_pb_duration_enum_id, translation_id)
	VALUES (duration_id, de_desc_translation_id);

	-- Duration 30 Min
	INSERT INTO translation (language, text)
	VALUES
	('en','30 Min')
	RETURNING id INTO en_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','30 Min')
	RETURNING id INTO de_translation_id;

	INSERT INTO translation (language, text)
	VALUES
	('en','30 Minutes Ride.')
	RETURNING id INTO en_desc_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','30 Minutes Ride.')
	RETURNING id INTO de_desc_translation_id;
 
	INSERT INTO game_pb_duration_enum (value, index)
	VALUES ('THIRTY_MIN',2)
	RETURNING id INTO duration_id;
 
	INSERT INTO game_pb_duration_enum_name_tln (game_pb_duration_enum_id, translation_id)
	VALUES (duration_id, en_translation_id);
	INSERT INTO game_pb_duration_enum_name_tln (game_pb_duration_enum_id, translation_id)
	VALUES (duration_id, de_translation_id);
	
	INSERT INTO game_pb_duration_enum_description_tln (game_pb_duration_enum_id, translation_id)
	VALUES (duration_id, en_desc_translation_id);
	INSERT INTO game_pb_duration_enum_description_tln (game_pb_duration_enum_id, translation_id)
	VALUES (duration_id, de_desc_translation_id);

	-- Difficulty Simple
	INSERT INTO translation (language, text)
	VALUES
	('en','Simple')
	RETURNING id INTO en_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Simple')
	RETURNING id INTO de_translation_id;

	INSERT INTO translation (language, text)
	VALUES
	('en','1-15 Resistance Rance')
	RETURNING id INTO en_desc_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','1-15 Resistance Rance')
	RETURNING id INTO de_desc_translation_id;
 
	INSERT INTO game_pb_difficulty_enum (value, index, min_resistance, max_resistance)
	VALUES ('SIMPLE',0, 1, 15)
	RETURNING id INTO difficulty_id;
 
	INSERT INTO game_pb_difficulty_enum_name_tln (game_pb_difficulty_enum_id, translation_id)
	VALUES (difficulty_id, en_translation_id);
	INSERT INTO game_pb_difficulty_enum_name_tln (game_pb_difficulty_enum_id, translation_id)
	VALUES (difficulty_id, de_translation_id);
	
	INSERT INTO game_pb_difficulty_enum_description_tln (game_pb_difficulty_enum_id, translation_id)
	VALUES (difficulty_id, en_desc_translation_id);
	INSERT INTO game_pb_difficulty_enum_description_tln (game_pb_difficulty_enum_id, translation_id)
	VALUES (difficulty_id, de_desc_translation_id);

	-- Difficulty Medium
	INSERT INTO translation (language, text)
	VALUES
	('en','Medium')
	RETURNING id INTO en_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Medium')
	RETURNING id INTO de_translation_id;

	INSERT INTO translation (language, text)
	VALUES
	('en','6-20 Resistance Rance')
	RETURNING id INTO en_desc_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','6-20 Resistance Rance')
	RETURNING id INTO de_desc_translation_id;
 
	INSERT INTO game_pb_difficulty_enum (value, index, min_resistance, max_resistance)
	VALUES ('MEDIUM',0, 6, 20)
	RETURNING id INTO difficulty_id;
 
	INSERT INTO game_pb_difficulty_enum_name_tln (game_pb_difficulty_enum_id, translation_id)
	VALUES (difficulty_id, en_translation_id);
	INSERT INTO game_pb_difficulty_enum_name_tln (game_pb_difficulty_enum_id, translation_id)
	VALUES (difficulty_id, de_translation_id);
	
	INSERT INTO game_pb_difficulty_enum_description_tln (game_pb_difficulty_enum_id, translation_id)
	VALUES (difficulty_id, en_desc_translation_id);
	INSERT INTO game_pb_difficulty_enum_description_tln (game_pb_difficulty_enum_id, translation_id)
	VALUES (difficulty_id, de_desc_translation_id);

	-- Difficulty hard
	INSERT INTO translation (language, text)
	VALUES
	('en','Hard')
	RETURNING id INTO en_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Hard')
	RETURNING id INTO de_translation_id;

	INSERT INTO translation (language, text)
	VALUES
	('en','10-24 Resistance Rance')
	RETURNING id INTO en_desc_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','10-24 Resistance Rance')
	RETURNING id INTO de_desc_translation_id;
 
	INSERT INTO game_pb_difficulty_enum (value, index, min_resistance, max_resistance)
	VALUES ('HARD',0, 10, 24)
	RETURNING id INTO difficulty_id;
 
	INSERT INTO game_pb_difficulty_enum_name_tln (game_pb_difficulty_enum_id, translation_id)
	VALUES (difficulty_id, en_translation_id);
	INSERT INTO game_pb_difficulty_enum_name_tln (game_pb_difficulty_enum_id, translation_id)
	VALUES (difficulty_id, de_translation_id);
	
	INSERT INTO game_pb_difficulty_enum_description_tln (game_pb_difficulty_enum_id, translation_id)
	VALUES (difficulty_id, en_desc_translation_id);
	INSERT INTO game_pb_difficulty_enum_description_tln (game_pb_difficulty_enum_id, translation_id)
	VALUES (difficulty_id, de_desc_translation_id);

end $$