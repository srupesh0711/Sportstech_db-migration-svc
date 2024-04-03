do $$
	DECLARE en_translation_id translation.id%TYPE;
	DECLARE de_translation_id translation.id%TYPE;
	DECLARE en_desc_translation_id translation.id%TYPE;
	DECLARE de_desc_translation_id translation.id%TYPE;
	DECLARE banner_page_name_enum_id banner_page_name_enum.id%TYPE;
begin
	-- WORKOUT ONDEMAND
	INSERT INTO translation (language, text)
	VALUES
	('en','Workout OnDemand')
	RETURNING id INTO en_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Workout OnDemand')
	RETURNING id INTO de_translation_id;

	INSERT INTO translation (language, text)
	VALUES
	('en','Workout OnDemand.')
	RETURNING id INTO en_desc_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Workout OnDemand.')
	RETURNING id INTO de_desc_translation_id;
 
	INSERT INTO banner_page_name_enum (value, index)
	VALUES ('WORKOUT_ONDEMAND',0)
	RETURNING id INTO banner_page_name_enum_id;
 
	INSERT INTO banner_page_name_enum_display_name_translation (banner_page_name_enum_id, translation_id)
	VALUES (banner_page_name_enum_id, en_translation_id);
	INSERT INTO banner_page_name_enum_display_name_translation (banner_page_name_enum_id, translation_id)
	VALUES (banner_page_name_enum_id, de_translation_id);
	
	INSERT INTO banner_page_name_enum_description_translation (banner_page_name_enum_id, translation_id)
	VALUES (banner_page_name_enum_id, en_desc_translation_id);
	INSERT INTO banner_page_name_enum_description_translation (banner_page_name_enum_id, translation_id)
	VALUES (banner_page_name_enum_id, de_desc_translation_id);

	-- WORKOUT POPULAR
	INSERT INTO translation (language, text)
	VALUES
	('en','Workout Popular')
	RETURNING id INTO en_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Workout Popular')
	RETURNING id INTO de_translation_id;

	INSERT INTO translation (language, text)
	VALUES
	('en','Workout Popular.')
	RETURNING id INTO en_desc_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Workout Popular.')
	RETURNING id INTO de_desc_translation_id;
 
	INSERT INTO banner_page_name_enum (value, index)
	VALUES ('WORKOUT_POPULAR', 1)
	RETURNING id INTO banner_page_name_enum_id;
 
	INSERT INTO banner_page_name_enum_display_name_translation (banner_page_name_enum_id, translation_id)
	VALUES (banner_page_name_enum_id, en_translation_id);
	INSERT INTO banner_page_name_enum_display_name_translation (banner_page_name_enum_id, translation_id)
	VALUES (banner_page_name_enum_id, de_translation_id);

	INSERT INTO banner_page_name_enum_description_translation (banner_page_name_enum_id, translation_id)
	VALUES (banner_page_name_enum_id, en_desc_translation_id);
	INSERT INTO banner_page_name_enum_description_translation (banner_page_name_enum_id, translation_id)
	VALUES (banner_page_name_enum_id, de_desc_translation_id);

	-- WORKOUT LANDSCAPE
	INSERT INTO translation (language, text)
	VALUES
	('en','Workout Landscape')
	RETURNING id INTO en_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Workout Landscape')
	RETURNING id INTO de_translation_id;

	INSERT INTO translation (language, text)
	VALUES
	('en','Workout Landscape.')
	RETURNING id INTO en_desc_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Workout Landscape.')
	RETURNING id INTO de_desc_translation_id;
  
	INSERT INTO banner_page_name_enum (value, index)
	VALUES ('WORKOUT_LANDSCAPE', 2)
	RETURNING id INTO banner_page_name_enum_id;
 
	INSERT INTO banner_page_name_enum_display_name_translation (banner_page_name_enum_id, translation_id)
	VALUES (banner_page_name_enum_id, en_translation_id);
	INSERT INTO banner_page_name_enum_display_name_translation (banner_page_name_enum_id, translation_id)
	VALUES (banner_page_name_enum_id, de_translation_id);

	INSERT INTO banner_page_name_enum_description_translation (banner_page_name_enum_id, translation_id)
	VALUES (banner_page_name_enum_id, en_desc_translation_id);
	INSERT INTO banner_page_name_enum_description_translation (banner_page_name_enum_id, translation_id)
	VALUES (banner_page_name_enum_id, de_desc_translation_id);

	-- Training Programme
	INSERT INTO translation (language, text)
	VALUES
	('en','Training Programme')
	RETURNING id INTO en_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Training Programme')
	RETURNING id INTO de_translation_id;

	INSERT INTO translation (language, text)
	VALUES
	('en','Training Programme.')
	RETURNING id INTO en_desc_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Training Programme.')
	RETURNING id INTO de_desc_translation_id;
  
	INSERT INTO banner_page_name_enum (value, index)
	VALUES ('TRAINING_PROGRAMME', 3)
	RETURNING id INTO banner_page_name_enum_id;
 
	INSERT INTO banner_page_name_enum_display_name_translation (banner_page_name_enum_id, translation_id)
	VALUES (banner_page_name_enum_id, en_translation_id);
	INSERT INTO banner_page_name_enum_display_name_translation (banner_page_name_enum_id, translation_id)
	VALUES (banner_page_name_enum_id, de_translation_id);

	INSERT INTO banner_page_name_enum_description_translation (banner_page_name_enum_id, translation_id)
	VALUES (banner_page_name_enum_id, en_desc_translation_id);
	INSERT INTO banner_page_name_enum_description_translation (banner_page_name_enum_id, translation_id)
	VALUES (banner_page_name_enum_id, de_desc_translation_id);


	-- WORKOUT HISTORY
	INSERT INTO translation (language, text)
	VALUES
	('en','Workout History')
	RETURNING id INTO en_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Workout History')
	RETURNING id INTO de_translation_id;

	INSERT INTO translation (language, text)
	VALUES
	('en','Workout History.')
	RETURNING id INTO en_desc_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Workout History.')
	RETURNING id INTO de_desc_translation_id;
  
	INSERT INTO banner_page_name_enum (value, index)
	VALUES ('WORKOUT_HISTORY', 4)
	RETURNING id INTO banner_page_name_enum_id;
 
	INSERT INTO banner_page_name_enum_display_name_translation (banner_page_name_enum_id, translation_id)
	VALUES (banner_page_name_enum_id, en_translation_id);
	INSERT INTO banner_page_name_enum_display_name_translation (banner_page_name_enum_id, translation_id)
	VALUES (banner_page_name_enum_id, de_translation_id);

	INSERT INTO banner_page_name_enum_description_translation (banner_page_name_enum_id, translation_id)
	VALUES (banner_page_name_enum_id, en_desc_translation_id);
	INSERT INTO banner_page_name_enum_description_translation (banner_page_name_enum_id, translation_id)
	VALUES (banner_page_name_enum_id, de_desc_translation_id);

	-- CHALLENGE ACTIVE
	INSERT INTO translation (language, text)
	VALUES
	('en','Challenge Active')
	RETURNING id INTO en_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Challenge Active')
	RETURNING id INTO de_translation_id;

	INSERT INTO translation (language, text)
	VALUES
	('en','Challenge Active.')
	RETURNING id INTO en_desc_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Challenge Active.')
	RETURNING id INTO de_desc_translation_id;
  
	INSERT INTO banner_page_name_enum (value, index)
	VALUES ('CHALLENGE_ACTIVE', 5)
	RETURNING id INTO banner_page_name_enum_id;
 
	INSERT INTO banner_page_name_enum_display_name_translation (banner_page_name_enum_id, translation_id)
	VALUES (banner_page_name_enum_id, en_translation_id);
	INSERT INTO banner_page_name_enum_display_name_translation (banner_page_name_enum_id, translation_id)
	VALUES (banner_page_name_enum_id, de_translation_id);

	INSERT INTO banner_page_name_enum_description_translation (banner_page_name_enum_id, translation_id)
	VALUES (banner_page_name_enum_id, en_desc_translation_id);
	INSERT INTO banner_page_name_enum_description_translation (banner_page_name_enum_id, translation_id)
	VALUES (banner_page_name_enum_id, de_desc_translation_id);

	-- CHALLENGE UPCOMING
	INSERT INTO translation (language, text)
	VALUES
	('en','Challenge Upcoming')
	RETURNING id INTO en_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Challenge Upcoming')
	RETURNING id INTO de_translation_id;

	INSERT INTO translation (language, text)
	VALUES
	('en','Challenge Upcoming.')
	RETURNING id INTO en_desc_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Challenge Upcoming.')
	RETURNING id INTO de_desc_translation_id;
  
	INSERT INTO banner_page_name_enum (value, index)
	VALUES ('CHALLENGE_UPCOMING', 6)
	RETURNING id INTO banner_page_name_enum_id;
 
	INSERT INTO banner_page_name_enum_display_name_translation (banner_page_name_enum_id, translation_id)
	VALUES (banner_page_name_enum_id, en_translation_id);
	INSERT INTO banner_page_name_enum_display_name_translation (banner_page_name_enum_id, translation_id)
	VALUES (banner_page_name_enum_id, de_translation_id);

	INSERT INTO banner_page_name_enum_description_translation (banner_page_name_enum_id, translation_id)
	VALUES (banner_page_name_enum_id, en_desc_translation_id);
	INSERT INTO banner_page_name_enum_description_translation (banner_page_name_enum_id, translation_id)
	VALUES (banner_page_name_enum_id, de_desc_translation_id);

	-- CHALLENGE COMPLETED
	INSERT INTO translation (language, text)
	VALUES
	('en','Challenge Completed')
	RETURNING id INTO en_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Challenge Completed')
	RETURNING id INTO de_translation_id;

	INSERT INTO translation (language, text)
	VALUES
	('en','Challenge Completed.')
	RETURNING id INTO en_desc_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Challenge Completed.')
	RETURNING id INTO de_desc_translation_id;
  
	INSERT INTO banner_page_name_enum (value, index)
	VALUES ('CHALLENGE_COMPLETED', 7)
	RETURNING id INTO banner_page_name_enum_id;
 
	INSERT INTO banner_page_name_enum_display_name_translation (banner_page_name_enum_id, translation_id)
	VALUES (banner_page_name_enum_id, en_translation_id);
	INSERT INTO banner_page_name_enum_display_name_translation (banner_page_name_enum_id, translation_id)
	VALUES (banner_page_name_enum_id, de_translation_id);

	INSERT INTO banner_page_name_enum_description_translation (banner_page_name_enum_id, translation_id)
	VALUES (banner_page_name_enum_id, en_desc_translation_id);
	INSERT INTO banner_page_name_enum_description_translation (banner_page_name_enum_id, translation_id)
	VALUES (banner_page_name_enum_id, de_desc_translation_id);

	-- Recipes
	INSERT INTO translation (language, text)
	VALUES
	('en','Recipes')
	RETURNING id INTO en_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Recipes')
	RETURNING id INTO de_translation_id;

	INSERT INTO translation (language, text)
	VALUES
	('en','Recipes.')
	RETURNING id INTO en_desc_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Recipes.')
	RETURNING id INTO de_desc_translation_id;
  
	INSERT INTO banner_page_name_enum (value, index)
	VALUES ('RECIPES', 8)
	RETURNING id INTO banner_page_name_enum_id;
 
	INSERT INTO banner_page_name_enum_display_name_translation (banner_page_name_enum_id, translation_id)
	VALUES (banner_page_name_enum_id, en_translation_id);
	INSERT INTO banner_page_name_enum_display_name_translation (banner_page_name_enum_id, translation_id)
	VALUES (banner_page_name_enum_id, de_translation_id);

	INSERT INTO banner_page_name_enum_description_translation (banner_page_name_enum_id, translation_id)
	VALUES (banner_page_name_enum_id, en_desc_translation_id);
	INSERT INTO banner_page_name_enum_description_translation (banner_page_name_enum_id, translation_id)
	VALUES (banner_page_name_enum_id, de_desc_translation_id);

	-- Apple Health
	INSERT INTO translation (language, text)
	VALUES
	('en','Apple Health')
	RETURNING id INTO en_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Apple Health')
	RETURNING id INTO de_translation_id;

	INSERT INTO translation (language, text)
	VALUES
	('en','Apple Health.')
	RETURNING id INTO en_desc_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Apple Health.')
	RETURNING id INTO de_desc_translation_id;
  
	INSERT INTO banner_page_name_enum (value, index)
	VALUES ('APPLE_HEALTH', 9)
	RETURNING id INTO banner_page_name_enum_id;
 
	INSERT INTO banner_page_name_enum_display_name_translation (banner_page_name_enum_id, translation_id)
	VALUES (banner_page_name_enum_id, en_translation_id);
	INSERT INTO banner_page_name_enum_display_name_translation (banner_page_name_enum_id, translation_id)
	VALUES (banner_page_name_enum_id, de_translation_id);

	INSERT INTO banner_page_name_enum_description_translation (banner_page_name_enum_id, translation_id)
	VALUES (banner_page_name_enum_id, en_desc_translation_id);
	INSERT INTO banner_page_name_enum_description_translation (banner_page_name_enum_id, translation_id)
	VALUES (banner_page_name_enum_id, de_desc_translation_id);

	-- Apple Watch
	INSERT INTO translation (language, text)
	VALUES
	('en','Apple Watch')
	RETURNING id INTO en_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Apple Watch')
	RETURNING id INTO de_translation_id;

	INSERT INTO translation (language, text)
	VALUES
	('en','Apple Watch.')
	RETURNING id INTO en_desc_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Apple Watch.')
	RETURNING id INTO de_desc_translation_id;
  
	INSERT INTO banner_page_name_enum (value, index)
	VALUES ('APPLE_WATCH', 10)
	RETURNING id INTO banner_page_name_enum_id;
 
	INSERT INTO banner_page_name_enum_display_name_translation (banner_page_name_enum_id, translation_id)
	VALUES (banner_page_name_enum_id, en_translation_id);
	INSERT INTO banner_page_name_enum_display_name_translation (banner_page_name_enum_id, translation_id)
	VALUES (banner_page_name_enum_id, de_translation_id);

	INSERT INTO banner_page_name_enum_description_translation (banner_page_name_enum_id, translation_id)
	VALUES (banner_page_name_enum_id, en_desc_translation_id);
	INSERT INTO banner_page_name_enum_description_translation (banner_page_name_enum_id, translation_id)
	VALUES (banner_page_name_enum_id, de_desc_translation_id);

	-- Subscription Trial Page
	INSERT INTO translation (language, text)
	VALUES
	('en','Subscription Trial Page')
	RETURNING id INTO en_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Subscription Trial Page')
	RETURNING id INTO de_translation_id;

	INSERT INTO translation (language, text)
	VALUES
	('en','Subscription Trial Page.')
	RETURNING id INTO en_desc_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Subscription Trial Page.')
	RETURNING id INTO de_desc_translation_id;
  
	INSERT INTO banner_page_name_enum (value, index)
	VALUES ('SUBSCRIPTION_TRIAL_PAGE', 11)
	RETURNING id INTO banner_page_name_enum_id;
 
	INSERT INTO banner_page_name_enum_display_name_translation (banner_page_name_enum_id, translation_id)
	VALUES (banner_page_name_enum_id, en_translation_id);
	INSERT INTO banner_page_name_enum_display_name_translation (banner_page_name_enum_id, translation_id)
	VALUES (banner_page_name_enum_id, de_translation_id);

	INSERT INTO banner_page_name_enum_description_translation (banner_page_name_enum_id, translation_id)
	VALUES (banner_page_name_enum_id, en_desc_translation_id);
	INSERT INTO banner_page_name_enum_description_translation (banner_page_name_enum_id, translation_id)
	VALUES (banner_page_name_enum_id, de_desc_translation_id);

	-- Subscription Plans
	INSERT INTO translation (language, text)
	VALUES
	('en','Subscription Plans')
	RETURNING id INTO en_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Subscription Plans')
	RETURNING id INTO de_translation_id;

	INSERT INTO translation (language, text)
	VALUES
	('en','Subscription Plans.')
	RETURNING id INTO en_desc_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Subscription Plans.')
	RETURNING id INTO de_desc_translation_id;
  
	INSERT INTO banner_page_name_enum (value, index)
	VALUES ('SUBSCRIPTION_PLANS', 12)
	RETURNING id INTO banner_page_name_enum_id;
 
	INSERT INTO banner_page_name_enum_display_name_translation (banner_page_name_enum_id, translation_id)
	VALUES (banner_page_name_enum_id, en_translation_id);
	INSERT INTO banner_page_name_enum_display_name_translation (banner_page_name_enum_id, translation_id)
	VALUES (banner_page_name_enum_id, de_translation_id);

	INSERT INTO banner_page_name_enum_description_translation (banner_page_name_enum_id, translation_id)
	VALUES (banner_page_name_enum_id, en_desc_translation_id);
	INSERT INTO banner_page_name_enum_description_translation (banner_page_name_enum_id, translation_id)
	VALUES (banner_page_name_enum_id, de_desc_translation_id);

	-- Subscription UpgradeYearly
	INSERT INTO translation (language, text)
	VALUES
	('en','Subscription UpgradeYearly')
	RETURNING id INTO en_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Subscription UpgradeYearly')
	RETURNING id INTO de_translation_id;

	INSERT INTO translation (language, text)
	VALUES
	('en','Subscription UpgradeYearly.')
	RETURNING id INTO en_desc_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Subscription UpgradeYearly.')
	RETURNING id INTO de_desc_translation_id;
  
	INSERT INTO banner_page_name_enum (value, index)
	VALUES ('SUBSCRIPTION_UPGRADEYEARLY', 13)
	RETURNING id INTO banner_page_name_enum_id;
 
	INSERT INTO banner_page_name_enum_display_name_translation (banner_page_name_enum_id, translation_id)
	VALUES (banner_page_name_enum_id, en_translation_id);
	INSERT INTO banner_page_name_enum_display_name_translation (banner_page_name_enum_id, translation_id)
	VALUES (banner_page_name_enum_id, de_translation_id);

	INSERT INTO banner_page_name_enum_description_translation (banner_page_name_enum_id, translation_id)
	VALUES (banner_page_name_enum_id, en_desc_translation_id);
	INSERT INTO banner_page_name_enum_description_translation (banner_page_name_enum_id, translation_id)
	VALUES (banner_page_name_enum_id, de_desc_translation_id);

	-- Calorie Calculator
	INSERT INTO translation (language, text)
	VALUES
	('en','Calorie Calculator')
	RETURNING id INTO en_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Calorie Calculator')
	RETURNING id INTO de_translation_id;

	INSERT INTO translation (language, text)
	VALUES
	('en','Calorie Calculator.')
	RETURNING id INTO en_desc_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Calorie Calculator.')
	RETURNING id INTO de_desc_translation_id;
  
	INSERT INTO banner_page_name_enum (value, index)
	VALUES ('CALORIE_CALCULATOR', 14)
	RETURNING id INTO banner_page_name_enum_id;
 
	INSERT INTO banner_page_name_enum_display_name_translation (banner_page_name_enum_id, translation_id)
	VALUES (banner_page_name_enum_id, en_translation_id);
	INSERT INTO banner_page_name_enum_display_name_translation (banner_page_name_enum_id, translation_id)
	VALUES (banner_page_name_enum_id, de_translation_id);

	INSERT INTO banner_page_name_enum_description_translation (banner_page_name_enum_id, translation_id)
	VALUES (banner_page_name_enum_id, en_desc_translation_id);
	INSERT INTO banner_page_name_enum_description_translation (banner_page_name_enum_id, translation_id)
	VALUES (banner_page_name_enum_id, de_desc_translation_id);

	-- Contact Us
	INSERT INTO translation (language, text)
	VALUES
	('en','Contact Us')
	RETURNING id INTO en_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Contact Us')
	RETURNING id INTO de_translation_id;

	INSERT INTO translation (language, text)
	VALUES
	('en','Contact Us.')
	RETURNING id INTO en_desc_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Contact Us.')
	RETURNING id INTO de_desc_translation_id;
  
	INSERT INTO banner_page_name_enum (value, index)
	VALUES ('CONTACT_US', 15)
	RETURNING id INTO banner_page_name_enum_id;
 
	INSERT INTO banner_page_name_enum_display_name_translation (banner_page_name_enum_id, translation_id)
	VALUES (banner_page_name_enum_id, en_translation_id);
	INSERT INTO banner_page_name_enum_display_name_translation (banner_page_name_enum_id, translation_id)
	VALUES (banner_page_name_enum_id, de_translation_id);

	INSERT INTO banner_page_name_enum_description_translation (banner_page_name_enum_id, translation_id)
	VALUES (banner_page_name_enum_id, en_desc_translation_id);
	INSERT INTO banner_page_name_enum_description_translation (banner_page_name_enum_id, translation_id)
	VALUES (banner_page_name_enum_id, de_desc_translation_id);

	-- FAQ'S
	INSERT INTO translation (language, text)
	VALUES
	('en','FAQ')
	RETURNING id INTO en_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','FAQ')
	RETURNING id INTO de_translation_id;

	INSERT INTO translation (language, text)
	VALUES
	('en','FAQ.')
	RETURNING id INTO en_desc_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','FAQ.')
	RETURNING id INTO de_desc_translation_id;
  
	INSERT INTO banner_page_name_enum (value, index)
	VALUES ('FAQ', 16)
	RETURNING id INTO banner_page_name_enum_id;
 
	INSERT INTO banner_page_name_enum_display_name_translation (banner_page_name_enum_id, translation_id)
	VALUES (banner_page_name_enum_id, en_translation_id);
	INSERT INTO banner_page_name_enum_display_name_translation (banner_page_name_enum_id, translation_id)
	VALUES (banner_page_name_enum_id, de_translation_id);

	INSERT INTO banner_page_name_enum_description_translation (banner_page_name_enum_id, translation_id)
	VALUES (banner_page_name_enum_id, en_desc_translation_id);
	INSERT INTO banner_page_name_enum_description_translation (banner_page_name_enum_id, translation_id)
	VALUES (banner_page_name_enum_id, de_desc_translation_id);

	-- Change Password
	INSERT INTO translation (language, text)
	VALUES
	('en','Change Password')
	RETURNING id INTO en_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Change Password')
	RETURNING id INTO de_translation_id;

	INSERT INTO translation (language, text)
	VALUES
	('en','Change Password.')
	RETURNING id INTO en_desc_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Change Password.')
	RETURNING id INTO de_desc_translation_id;
  
	INSERT INTO banner_page_name_enum (value, index)
	VALUES ('CHANGE_PASSWORD', 17)
	RETURNING id INTO banner_page_name_enum_id;
 
	INSERT INTO banner_page_name_enum_display_name_translation (banner_page_name_enum_id, translation_id)
	VALUES (banner_page_name_enum_id, en_translation_id);
	INSERT INTO banner_page_name_enum_display_name_translation (banner_page_name_enum_id, translation_id)
	VALUES (banner_page_name_enum_id, de_translation_id);

	INSERT INTO banner_page_name_enum_description_translation (banner_page_name_enum_id, translation_id)
	VALUES (banner_page_name_enum_id, en_desc_translation_id);
	INSERT INTO banner_page_name_enum_description_translation (banner_page_name_enum_id, translation_id)
	VALUES (banner_page_name_enum_id, de_desc_translation_id);

	-- Profile Settings
	INSERT INTO translation (language, text)
	VALUES
	('en','Profile Settings')
	RETURNING id INTO en_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Profile Settings')
	RETURNING id INTO de_translation_id;

	INSERT INTO translation (language, text)
	VALUES
	('en','Profile Settings.')
	RETURNING id INTO en_desc_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Profile Settings.')
	RETURNING id INTO de_desc_translation_id;
  
	INSERT INTO banner_page_name_enum (value, index)
	VALUES ('PROFILE_SETTINGS', 18)
	RETURNING id INTO banner_page_name_enum_id;
 
	INSERT INTO banner_page_name_enum_display_name_translation (banner_page_name_enum_id, translation_id)
	VALUES (banner_page_name_enum_id, en_translation_id);
	INSERT INTO banner_page_name_enum_display_name_translation (banner_page_name_enum_id, translation_id)
	VALUES (banner_page_name_enum_id, de_translation_id);

	INSERT INTO banner_page_name_enum_description_translation (banner_page_name_enum_id, translation_id)
	VALUES (banner_page_name_enum_id, en_desc_translation_id);
	INSERT INTO banner_page_name_enum_description_translation (banner_page_name_enum_id, translation_id)
	VALUES (banner_page_name_enum_id, de_desc_translation_id);

	-- Fitness Settings
	INSERT INTO translation (language, text)
	VALUES
	('en','Fitness Settings')
	RETURNING id INTO en_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Fitness Settings')
	RETURNING id INTO de_translation_id;

	INSERT INTO translation (language, text)
	VALUES
	('en','Fitness Settings.')
	RETURNING id INTO en_desc_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Fitness Settings.')
	RETURNING id INTO de_desc_translation_id;
  
	INSERT INTO banner_page_name_enum (value, index)
	VALUES ('FITNESS_SETTINGS', 19)
	RETURNING id INTO banner_page_name_enum_id;
 
	INSERT INTO banner_page_name_enum_display_name_translation (banner_page_name_enum_id, translation_id)
	VALUES (banner_page_name_enum_id, en_translation_id);
	INSERT INTO banner_page_name_enum_display_name_translation (banner_page_name_enum_id, translation_id)
	VALUES (banner_page_name_enum_id, de_translation_id);

	INSERT INTO banner_page_name_enum_description_translation (banner_page_name_enum_id, translation_id)
	VALUES (banner_page_name_enum_id, en_desc_translation_id);
	INSERT INTO banner_page_name_enum_description_translation (banner_page_name_enum_id, translation_id)
	VALUES (banner_page_name_enum_id, de_desc_translation_id);

	-- Shop Devices
	INSERT INTO translation (language, text)
	VALUES
	('en','Shop Devices')
	RETURNING id INTO en_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Shop Devices')
	RETURNING id INTO de_translation_id;

	INSERT INTO translation (language, text)
	VALUES
	('en','Shop Devices.')
	RETURNING id INTO en_desc_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Shop Devices.')
	RETURNING id INTO de_desc_translation_id;
  
	INSERT INTO banner_page_name_enum (value, index)
	VALUES ('SHOP_DEVICES', 20)
	RETURNING id INTO banner_page_name_enum_id;
 
	INSERT INTO banner_page_name_enum_display_name_translation (banner_page_name_enum_id, translation_id)
	VALUES (banner_page_name_enum_id, en_translation_id);
	INSERT INTO banner_page_name_enum_display_name_translation (banner_page_name_enum_id, translation_id)
	VALUES (banner_page_name_enum_id, de_translation_id);

	INSERT INTO banner_page_name_enum_description_translation (banner_page_name_enum_id, translation_id)
	VALUES (banner_page_name_enum_id, en_desc_translation_id);
	INSERT INTO banner_page_name_enum_description_translation (banner_page_name_enum_id, translation_id)
	VALUES (banner_page_name_enum_id, de_desc_translation_id);

	-- Friends
	INSERT INTO translation (language, text)
	VALUES
	('en','Friends')
	RETURNING id INTO en_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Friends')
	RETURNING id INTO de_translation_id;

	INSERT INTO translation (language, text)
	VALUES
	('en','Friends.')
	RETURNING id INTO en_desc_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Friends.')
	RETURNING id INTO de_desc_translation_id;
  
	INSERT INTO banner_page_name_enum (value, index)
	VALUES ('FRIENDS', 21)
	RETURNING id INTO banner_page_name_enum_id;
 
	INSERT INTO banner_page_name_enum_display_name_translation (banner_page_name_enum_id, translation_id)
	VALUES (banner_page_name_enum_id, en_translation_id);
	INSERT INTO banner_page_name_enum_display_name_translation (banner_page_name_enum_id, translation_id)
	VALUES (banner_page_name_enum_id, de_translation_id);

	INSERT INTO banner_page_name_enum_description_translation (banner_page_name_enum_id, translation_id)
	VALUES (banner_page_name_enum_id, en_desc_translation_id);
	INSERT INTO banner_page_name_enum_description_translation (banner_page_name_enum_id, translation_id)
	VALUES (banner_page_name_enum_id, de_desc_translation_id);

	-- Community Ranking
	INSERT INTO translation (language, text)
	VALUES
	('en','Community Ranking')
	RETURNING id INTO en_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Community Ranking')
	RETURNING id INTO de_translation_id;

	INSERT INTO translation (language, text)
	VALUES
	('en','Community Ranking.')
	RETURNING id INTO en_desc_translation_id;
	INSERT INTO translation (language, text)
	VALUES
	('de','Community Ranking.')
	RETURNING id INTO de_desc_translation_id;
  
	INSERT INTO banner_page_name_enum (value, index)
	VALUES ('COMMUNITY_RANKING', 22)
	RETURNING id INTO banner_page_name_enum_id;
 
	INSERT INTO banner_page_name_enum_display_name_translation (banner_page_name_enum_id, translation_id)
	VALUES (banner_page_name_enum_id, en_translation_id);
	INSERT INTO banner_page_name_enum_display_name_translation (banner_page_name_enum_id, translation_id)
	VALUES (banner_page_name_enum_id, de_translation_id);

	INSERT INTO banner_page_name_enum_description_translation (banner_page_name_enum_id, translation_id)
	VALUES (banner_page_name_enum_id, en_desc_translation_id);
	INSERT INTO banner_page_name_enum_description_translation (banner_page_name_enum_id, translation_id)
	VALUES (banner_page_name_enum_id, de_desc_translation_id);

end $$