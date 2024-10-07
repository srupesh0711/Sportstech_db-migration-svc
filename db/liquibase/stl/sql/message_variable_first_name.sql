DO $$
DECLARE
    campaignId INT;
    dispTransEn INT;
    dispTransDe INT;
    descTransEn INT;
    descTransDe INT;
BEGIN
	INSERT INTO notification_campaign_message_variable (query, value, index) VALUES('SELECT name FROM users WHERE id = %s', 'firstName', 0) RETURNING id INTO campaignId;
        
	INSERT INTO translation (created_by, created_date, last_modified_by, last_modified_date, version, language, text) VALUES('100001', CURRENT_TIMESTAMP, '100001', CURRENT_TIMESTAMP, 0, 'en', 'First Name') RETURNING id INTO dispTransEn;
        INSERT INTO translation (created_by, created_date, last_modified_by, last_modified_date, version, language, text) VALUES('100001', CURRENT_TIMESTAMP, '100001', CURRENT_TIMESTAMP, 0, 'de', 'First Name') RETURNING id INTO dispTransDe;

	INSERT INTO translation (created_by, created_date, last_modified_by, last_modified_date, version, language, text) VALUES('100001', CURRENT_TIMESTAMP, '100001', CURRENT_TIMESTAMP, 0, 'en', 'Message variable for first name') RETURNING id INTO descTransEn;
        INSERT INTO translation (created_by, created_date, last_modified_by, last_modified_date, version, language, text) VALUES('100001', CURRENT_TIMESTAMP, '100001', CURRENT_TIMESTAMP, 0, 'de', 'Message variable for first name') RETURNING id INTO descTransDe;

	INSERT INTO notification_campaign_message_variable_disp_trans (notification_campaign_message_variable_id, translation_id) VALUES(campaignId, dispTransEn);
	INSERT INTO notification_campaign_message_variable_disp_trans (notification_campaign_message_variable_id, translation_id) VALUES(campaignId, dispTransDe);

	INSERT INTO notification_campaign_message_variable_desc_trans (notification_campaign_message_variable_id, translation_id) VALUES(campaignId, descTransEn);
	INSERT INTO notification_campaign_message_variable_desc_trans (notification_campaign_message_variable_id, translation_id) VALUES(campaignId, descTransDe);
END $$;
