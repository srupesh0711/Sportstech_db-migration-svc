do $$
	DECLARE en_translation_id translation.id%TYPE;
	DECLARE np_criteria_val_enum_id np_criteria_val_enum.id%TYPE;
begin
	-- Afrikaans
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('af', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Afrikaans')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Albanian
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('sq', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Albanian')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Amharic
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('am', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Amharic')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Arabic
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('ar', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Arabic')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Armenian
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('hy', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Armenian')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Azerbaijani
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('az', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Azerbaijani')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Basque
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('eu', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Basque')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Belarusian
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('be', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Belarusian')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Bengali
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('bn', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Bengali')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Bosnian
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('bs', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Bosnian')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Bulgarian
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('bg', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Bulgarian')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Burmese
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('my', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Burmese')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Catalan
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('ca', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Catalan')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Cebuano
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('ceb', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Cebuano')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Chinese (Simplified)
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('zh', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Chinese (Simplified)')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Chinese (Traditional)
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('zh-TW', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Chinese (Traditional)')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Corsican
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('co', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Corsican')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Croatian
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('hr', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Croatian')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Czech
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('cs', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Czech')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Danish
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('da', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Danish')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Dutch
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('nl', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Dutch')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- English
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('en', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','English')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Esperanto
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('eo', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Esperanto')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Estonian
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('et', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Estonian')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Filipino
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('tl', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Filipino')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Finnish
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('fi', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Finnish')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- French
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('fr', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','French')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Frisian
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('fy', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Frisian')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Galician
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('gl', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Galician')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Georgian
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('ka', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Georgian')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- German
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('de', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','German')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Greek
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('el', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Greek')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Gujarati
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('gu', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Gujarati')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Haitian Creole
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('ht', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Haitian Creole')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Hausa
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('ha', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Hausa')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Hawaiian
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('haw', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Hawaiian')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Hebrew
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('he', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Hebrew')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Hindi
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('hi', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Hindi')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Hmong
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('hmn', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Hmong')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Hungarian
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('hu', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Hungarian')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Icelandic
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('is', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Icelandic')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Igbo
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('ig', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Igbo')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Indonesian
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('id', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Indonesian')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Irish
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('ga', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Irish')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Italian
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('it', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Italian')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Japanese
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('ja', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Japanese')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Javanese
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('jv', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Javanese')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Kannada
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('kn', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Kannada')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Kazakh
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('kk', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Kazakh')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Khmer
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('km', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Khmer')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Korean
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('ko', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Korean')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Kurdish
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('ku', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Kurdish')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Kyrgyz
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('ky', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Kyrgyz')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Lao
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('lo', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Lao')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Latin
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('la', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Latin')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Latvian
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('lv', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Latvian')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Lithuanian
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('lt', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Lithuanian')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Luxembourgish
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('lb', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Luxembourgish')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Macedonian
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('mk', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Macedonian')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Malagasy
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('mg', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Malagasy')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Malay
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('ms', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Malay')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Malayalam
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('ml', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Malayalam')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Maltese
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('mt', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Maltese')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Maori
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('mi', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Maori')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Marathi
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('mr', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Marathi')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Mongolian
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('mn', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Mongolian')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Nepali
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('ne', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Nepali')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Norwegian
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('no', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Norwegian')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Pashto
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('ps', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Pashto')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Persian
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('fa', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Persian')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Polish
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('pl', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Polish')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Portuguese
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('pt', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Portuguese')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Punjabi
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('pa', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Punjabi')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Romanian
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('ro', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Romanian')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Russian
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('ru', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Russian')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Samoan
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('sm', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Samoan')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Scots Gaelic
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('gd', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Scots Gaelic')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Serbian
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('sr', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Serbian')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Sesotho
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('st', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Sesotho')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Shona
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('sn', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Shona')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Sindhi
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('sd', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Sindhi')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Sinhala
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('si', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Sinhala')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Slovak
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('sk', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Slovak')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Slovenian
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('sl', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Slovenian')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Somali
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('so', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Somali')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Spanish
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('es', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Spanish')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Sundanese
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('su', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Sundanese')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Swahili
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('sw', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Swahili')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Swedish
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('sv', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Swedish')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Tajik
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('tg', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Tajik')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Tamil
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('ta', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Tamil')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Telugu
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('te', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Telugu')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Thai
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('th', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Thai')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Turkish
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('tr', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Turkish')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Ukrainian
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('uk', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Ukrainian')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Urdu
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('ur', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Urdu')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Uzbek
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('uz', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Uzbek')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Vietnamese
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('vi', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Vietnamese')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Welsh
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('cy', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Welsh')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Xhosa
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('xh', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Xhosa')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Yiddish
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('yi', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Yiddish')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Yoruba
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('yo', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Yoruba')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Zulu
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('zu', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'language'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Zulu')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

end $$
