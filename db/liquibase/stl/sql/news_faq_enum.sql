do $$
	DECLARE translation_id translation.id%TYPE;
	DECLARE translation_id_2 translation.id%TYPE;
	DECLARE news_category_enum_id news_category_enum.id%TYPE;
	DECLARE news_type_enum_id news_type_enum.id%TYPE;
	DECLARE faq_enum_id faq_enum.id%TYPE;
begin
	-- inserting 
	INSERT INTO translation (language, text)
	VALUES
	('en','Type of training')
	RETURNING id INTO translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Trainingsart')
	RETURNING id INTO translation_id_2;
 
	INSERT INTO news_category_enum (value, index)
	VALUES ('TYPE_OF_TRAINING',0)
	RETURNING id INTO news_category_enum_id;
 
	INSERT INTO news_category_enum_display_name_translation (news_category_enum_id, translation_id)
	VALUES (news_category_enum_id,translation_id);
	INSERT INTO news_category_enum_display_name_translation (news_category_enum_id, translation_id)
	VALUES (news_category_enum_id,translation_id_2);

    -- inserting
	INSERT INTO translation (language, text)
	VALUES
	('en','News')
	RETURNING id INTO translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','News')
	RETURNING id INTO translation_id_2;
 
	INSERT INTO news_category_enum (value, index)
	VALUES ('NEWS',1)
	RETURNING id INTO news_category_enum_id;
 
	INSERT INTO news_category_enum_display_name_translation (news_category_enum_id, translation_id)
	VALUES (news_category_enum_id,translation_id);
	INSERT INTO news_category_enum_display_name_translation (news_category_enum_id, translation_id)
	VALUES (news_category_enum_id,translation_id_2);


    -- inserting
	INSERT INTO translation (language, text)
	VALUES
	('en','Help videos')
	RETURNING id INTO translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Hilfevideos')
	RETURNING id INTO translation_id_2;
 
	INSERT INTO news_category_enum (value, index)
	VALUES ('HELP_VIDEOS',2)
	RETURNING id INTO news_category_enum_id;
 
	INSERT INTO news_category_enum_display_name_translation (news_category_enum_id, translation_id)
	VALUES (news_category_enum_id,translation_id);
	INSERT INTO news_category_enum_display_name_translation (news_category_enum_id, translation_id)
	VALUES (news_category_enum_id,translation_id_2);


    -- inserting
	INSERT INTO translation (language, text)
	VALUES
	('en','Media library assembly videos')
	RETURNING id INTO translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Mediathek Aufbauvideos')
	RETURNING id INTO translation_id_2;
 
	INSERT INTO news_category_enum (value, index)
	VALUES ('MEDIA_LIBRARY_ASSEMBLY_VIDEO',3)
	RETURNING id INTO news_category_enum_id;
 
	INSERT INTO news_category_enum_display_name_translation (news_category_enum_id, translation_id)
	VALUES (news_category_enum_id,translation_id);
	INSERT INTO news_category_enum_display_name_translation (news_category_enum_id, translation_id)
	VALUES (news_category_enum_id,translation_id_2);

	-- inserting
	INSERT INTO translation (language, text)
	VALUES('de','KörperSport')
	RETURNING id INTO translation_id;
	
	INSERT INTO translation (language, text)
	VALUES
	('en','BodySports')
	RETURNING id INTO translation_id_2;

	INSERT INTO news_type_enum (value, index, news_category)
	VALUES ('BODYSPORTS',0,'TYPE_OF_TRAINING')
	RETURNING id INTO news_type_enum_id;

	INSERT INTO news_type_enum_display_name_translation (news_type_enum_id, translation_id)
	VALUES (news_type_enum_id,translation_id);
	
	INSERT INTO news_type_enum_display_name_translation (news_type_enum_id, translation_id)
	VALUES (news_type_enum_id,translation_id_2);

	--inserting
	INSERT INTO translation (language, text)
	VALUES
	('de','Geräte')
	RETURNING id INTO translation_id;
	
	INSERT INTO translation (language, text)
	VALUES
	('en','Equipment')
	RETURNING id INTO translation_id_2;

	INSERT INTO news_type_enum (value, index, news_category)
	VALUES ('EQUIPMENT',1,'TYPE_OF_TRAINING')
	RETURNING id INTO news_type_enum_id;

	INSERT INTO news_type_enum_display_name_translation (news_type_enum_id, translation_id)
	VALUES (news_type_enum_id,translation_id);
	
	INSERT INTO news_type_enum_display_name_translation (news_type_enum_id, translation_id)
	VALUES (news_type_enum_id,translation_id_2);

	--inserting 
	INSERT INTO translation (language, text)
	VALUES
	('de','Sportstech News')
	RETURNING id INTO translation_id;
	
	INSERT INTO translation (language, text)
	VALUES
	('en','Sportstech News')
	RETURNING id INTO translation_id_2;

	INSERT INTO news_type_enum (value, index, news_category)
	VALUES ('SPORTSTECH_NEWS',2,'NEWS')
	RETURNING id INTO news_type_enum_id;

	INSERT INTO news_type_enum_display_name_translation (news_type_enum_id, translation_id)
	VALUES (news_type_enum_id,translation_id);
	
	INSERT INTO news_type_enum_display_name_translation (news_type_enum_id, translation_id)
	VALUES (news_type_enum_id,translation_id_2);

	-- inserting
	INSERT INTO translation (language, text)
	VALUES
	('de','Community News')
	RETURNING id INTO translation_id;
	
	INSERT INTO translation (language, text)
	VALUES
	('en','Community News')
	RETURNING id INTO translation_id_2;

	INSERT INTO news_type_enum (value, index, news_category)
	VALUES ('COMMUNITY_NEWS',3,'NEWS')
	RETURNING id INTO news_type_enum_id;

	INSERT INTO news_type_enum_display_name_translation (news_type_enum_id, translation_id)
	VALUES (news_type_enum_id,translation_id);
	
	INSERT INTO news_type_enum_display_name_translation (news_type_enum_id, translation_id)
	VALUES (news_type_enum_id,translation_id_2);

	--inserting
	INSERT INTO translation (language, text)
	VALUES
	('en','Set-up videos')
	RETURNING id INTO translation_id;
	
	INSERT INTO translation (language, text)
	VALUES
	('de','Aufbauvideos')
	RETURNING id INTO translation_id_2;

	INSERT INTO news_type_enum (value, index, news_category)
	VALUES ('SETUP_VIDEO',4,'HELP_VIDEOS')
	RETURNING id INTO news_type_enum_id;

	INSERT INTO news_type_enum_display_name_translation (news_type_enum_id, translation_id)
	VALUES (news_type_enum_id,translation_id);
	
	INSERT INTO news_type_enum_display_name_translation (news_type_enum_id, translation_id)
	VALUES (news_type_enum_id,translation_id_2);

	-- inserting
	INSERT INTO translation (language, text)
	VALUES
	('de','Trainingsvideos')
	RETURNING id INTO translation_id;
	
	INSERT INTO translation (language, text)
	VALUES
	('en','Training videos')
	RETURNING id INTO translation_id_2;

	INSERT INTO news_type_enum (value, index, news_category)
	VALUES ('TRAINING_VIDEO',5,'HELP_VIDEOS')
	RETURNING id INTO news_type_enum_id;

	INSERT INTO news_type_enum_display_name_translation (news_type_enum_id, translation_id)
	VALUES (news_type_enum_id,translation_id);
	
	INSERT INTO news_type_enum_display_name_translation (news_type_enum_id, translation_id)
	VALUES (news_type_enum_id,translation_id_2);

	-- inserting
	INSERT INTO translation (language, text)
	VALUES
	('de','Aufbauvideos - Laufband')
	RETURNING id INTO translation_id;
	
	INSERT INTO translation (language, text)
	VALUES
	('en','Set-up videos - treadmill')
	RETURNING id INTO translation_id_2;

	INSERT INTO news_type_enum (value, index, news_category)
	VALUES ('SETUP_VIDEO',6,'MEDIA_LIBRARY_ASSEMBLY_VIDEO')
	RETURNING id INTO news_type_enum_id;

	INSERT INTO news_type_enum_display_name_translation (news_type_enum_id, translation_id)
	VALUES (news_type_enum_id,translation_id);
	
	INSERT INTO news_type_enum_display_name_translation (news_type_enum_id, translation_id)
	VALUES (news_type_enum_id,translation_id_2);

    -- inserting
	INSERT INTO translation (language, text)
	VALUES
	('de','Du Brauchst Hilfe')
	RETURNING id INTO translation_id;
	
	INSERT INTO translation (language, text)
	VALUES
	('en','You need help')
	RETURNING id INTO translation_id_2;

	INSERT INTO faq_enum (value, index)
	VALUES ('HELP',0)
	RETURNING id INTO faq_enum_id;

	INSERT INTO faq_enum_display_name_translation (faq_enum_id, translation_id)
	VALUES (faq_enum_id,translation_id);
	
	INSERT INTO faq_enum_display_name_translation (faq_enum_id, translation_id)
	VALUES (faq_enum_id,translation_id_2);

	-- inserting
	INSERT INTO translation (language, text)
	VALUES
	('de','Verwandte Fragen')
	RETURNING id INTO translation_id;
	
	INSERT INTO translation (language, text)
	VALUES
	('en','Reated questions')
	RETURNING id INTO translation_id_2;

	INSERT INTO faq_enum (value, index)
	VALUES ('RELATED_QUESTIONS',1)
	RETURNING id INTO faq_enum_id;

	INSERT INTO faq_enum_display_name_translation (faq_enum_id, translation_id)
	VALUES (faq_enum_id,translation_id);
	
	INSERT INTO faq_enum_display_name_translation (faq_enum_id, translation_id)
	VALUES (faq_enum_id,translation_id_2);
end $$
