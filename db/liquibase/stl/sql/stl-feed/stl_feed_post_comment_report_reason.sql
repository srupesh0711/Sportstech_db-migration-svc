do $$
	DECLARE translation_id translation.id%TYPE;
	DECLARE translation_id_2 translation.id%TYPE;
	DECLARE post_comment_report_reason_id stl_feed_post_comment_report_reason.id%TYPE;
begin
	INSERT INTO translation (language, text)
	VALUES
	('en','Nudity or sexual activity')
	RETURNING id INTO translation_id;
        INSERT INTO translation (language, text)
	VALUES
	('de','Nacktheit oder sexuelle Aktivitäten')
	RETURNING id INTO translation_id_2;
	
	INSERT INTO stl_feed_post_comment_report_reason (value, index)
	VALUES ('NUDITY_SEXUAL_ACTIVITY',0)
	RETURNING id INTO post_comment_report_reason_id;
	
	INSERT INTO stl_feed_post_comment_report_reason_display_name_translation (post_comment_report_reason_id, translation_id)
	VALUES (post_comment_report_reason_id,translation_id);
	INSERT INTO stl_feed_post_comment_report_reason_display_name_translation (post_comment_report_reason_id, translation_id)
	VALUES (post_comment_report_reason_id,translation_id_2);
	  
	-- inserting
	INSERT INTO translation (language, text)
	VALUES
	('en','Bullying or harassment')
	RETURNING id INTO translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Mobbing oder Belästigung')
	RETURNING id INTO translation_id_2;
 
	INSERT INTO stl_feed_post_comment_report_reason (value, index)
	VALUES ('BULLYING_OR_HARASSMENT',1)
	RETURNING id INTO post_comment_report_reason_id;
 
	INSERT INTO stl_feed_post_comment_report_reason_display_name_translation (post_comment_report_reason_id, translation_id)
	VALUES (post_comment_report_reason_id,translation_id);
	INSERT INTO stl_feed_post_comment_report_reason_display_name_translation (post_comment_report_reason_id, translation_id)
	VALUES (post_comment_report_reason_id,translation_id_2);

	-- inserting
	INSERT INTO translation (language, text)
	VALUES
	('en','Self-injury or eating disorders')
	RETURNING id INTO translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Selbstverletzung oder Essstörungen')
	RETURNING id INTO translation_id_2;
 
	INSERT INTO stl_feed_post_comment_report_reason (value, index)
	VALUES ('SELF_INJURY_OR_EATING_DISORDER',2)
	RETURNING id INTO post_comment_report_reason_id;
 
	INSERT INTO stl_feed_post_comment_report_reason_display_name_translation (post_comment_report_reason_id, translation_id)
	VALUES (post_comment_report_reason_id,translation_id);
	INSERT INTO stl_feed_post_comment_report_reason_display_name_translation (post_comment_report_reason_id, translation_id)
	VALUES (post_comment_report_reason_id,translation_id_2);
 
	-- inserting
	INSERT INTO translation (language, text)
	VALUES
	('en','Violence, hate or exploitation')
	RETURNING id INTO translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Gewalt, Hass oder Ausbeutung')
	RETURNING id INTO translation_id_2;
 
	INSERT INTO stl_feed_post_comment_report_reason (value, index)
	VALUES ('VIOLENCE_HATE_EXPLOITATION',3)
	RETURNING id INTO post_comment_report_reason_id;
 
	INSERT INTO stl_feed_post_comment_report_reason_display_name_translation (post_comment_report_reason_id, translation_id)
	VALUES (post_comment_report_reason_id,translation_id);
	INSERT INTO stl_feed_post_comment_report_reason_display_name_translation (post_comment_report_reason_id, translation_id)
	VALUES (post_comment_report_reason_id,translation_id_2);

	-- inserting
	INSERT INTO translation (language, text)
	VALUES
	('en','Selling or promoting restricted items')
	RETURNING id INTO translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Verkauf oder Bewerbung eingeschränkter Artikel')
	RETURNING id INTO translation_id_2;
 
	INSERT INTO stl_feed_post_comment_report_reason (value, index)
	VALUES ('SELLING_PROMOTING_RESTRICTED_ITEMS',4)
	RETURNING id INTO post_comment_report_reason_id;
 
	INSERT INTO stl_feed_post_comment_report_reason_display_name_translation (post_comment_report_reason_id, translation_id)
	VALUES (post_comment_report_reason_id,translation_id);
	INSERT INTO stl_feed_post_comment_report_reason_display_name_translation (post_comment_report_reason_id, translation_id)
	VALUES (post_comment_report_reason_id,translation_id_2);
 
	-- inserting
	INSERT INTO translation (language, text)
	VALUES
	('en','Scam, fraud or impersonation')
	RETURNING id INTO translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Betrug, Täuschung oder Identitätsmissbrauch')
	RETURNING id INTO translation_id_2;
 
	INSERT INTO stl_feed_post_comment_report_reason (value, index)
	VALUES ('SCAM_FRAUD_EXPLOITATION',5)
	RETURNING id INTO post_comment_report_reason_id;
 
	INSERT INTO stl_feed_post_comment_report_reason_display_name_translation (post_comment_report_reason_id, translation_id)
	VALUES (post_comment_report_reason_id,translation_id);
	INSERT INTO stl_feed_post_comment_report_reason_display_name_translation (post_comment_report_reason_id, translation_id)
	VALUES (post_comment_report_reason_id,translation_id_2);
end $$