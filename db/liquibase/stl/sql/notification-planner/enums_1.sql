do $$
	DECLARE en_translation_id translation.id%TYPE;
	DECLARE np_campaign_redirect_enum_id np_campaign_redirect_enum.id%TYPE;
	DECLARE np_criteria_op_enum_id np_criteria_op_enum.id%TYPE;
	DECLARE np_criteria_type_enum_id np_criteria_type_enum.id%TYPE;
begin
-- 	Redirect Enum
	INSERT INTO translation (language, text)
	VALUES ('en','No')
	RETURNING id INTO en_translation_id;
  
	INSERT INTO np_campaign_redirect_enum (value, index) 
	VALUES ('NO', 0)
	RETURNING id INTO np_campaign_redirect_enum_id;
 
	INSERT INTO np_campaign_redirect_name_tln (enum_id, translation_id)
	VALUES (np_campaign_redirect_enum_id, en_translation_id);

	INSERT INTO translation (language, text)
	VALUES ('en','Internal')
	RETURNING id INTO en_translation_id;
  
	INSERT INTO np_campaign_redirect_enum (value, index) 
	VALUES ('INTERNAL', 1)
	RETURNING id INTO np_campaign_redirect_enum_id;
 
	INSERT INTO np_campaign_redirect_name_tln (enum_id, translation_id)
	VALUES (np_campaign_redirect_enum_id, en_translation_id);

	INSERT INTO translation (language, text)
	VALUES ('en','External')
	RETURNING id INTO en_translation_id;
  
	INSERT INTO np_campaign_redirect_enum (value, index) 
	VALUES ('EXTERNAL', 0)
	RETURNING id INTO np_campaign_redirect_enum_id;
 
	INSERT INTO np_campaign_redirect_name_tln (enum_id, translation_id)
	VALUES (np_campaign_redirect_enum_id, en_translation_id);

-- 	Redirection Path
	INSERT INTO int_redirect_path_enum (value, index, data) VALUES 
	('Yoga', 0, 'workout_id'),
	('Women', 1, 'workout_id'),
	('Halloween', 2, 'workout_id'),
	('ondemand', 3, 'workout_id'),
	('recommendation', 4, 'workout_id'),
	('AIRecommendationPlans', 5, NULL),
	('popular', 6, 'workout_id'),
	('landscape', 7, 'workout_id'),
	('workouts', 8, 'workout_id'),
	('recipe', 9, NULL),
	('challenge', 10, NULL),
	('challenge_active', 11, NULL),
	('challenge_upcoming', 12, NULL),
	('challenge_completed', 13, NULL),
	('trainingplan', 14, 'workout_id'),
	('active_training_plan', 15, NULL),
	('subscription_screen', 16, NULL),
	('membership_details', 17, NULL),
	('SHOP_DEVICES', 18, NULL),
    ('WORKOUT_POPULAR', 19, 'workout_id'),
    ('TRAINING_PROGRAMME', 20, NULL),
    ('FAQ', 21, NULL),
    ('WORKOUT_HISTORY', 22, NULL),
    ('CHALLENGE_ACTIVE', 23, NULL),
    ('CHALLENGE_UPCOMING', 24, NULL),
    ('CHALLENGE_COMPLETED', 25, NULL),
    ('WORKOUT_ONDEMAND', 26, 'workout_id'),
    ('WORKOUT_LANDSCAPE', 27, 'workout_id'),
    ('RECIPES', 28, NULL),
    ('APPLE_HEALTH', 29, NULL),
    ('APPLE_WATCH', 30, NULL),
    ('SUBSCRIPTION_TRIAL_PAGE', 31, NULL),
    ('SUBSCRIPTION_PLANS', 32, NULL),
    ('SUBSCRIPTION_UPGRADEYEARLY', 33, NULL),
    ('SUBSCRIPTION_BLACK_FRIDAY_OFFER', 34, NULL),
    ('SUBSCRIPTION_SPRING_SALE_OFFER', 35, NULL),
    ('CALORIE_CALCULATOR', 36, NULL),
    ('CONTACT_US', 37, NULL),
    ('CHANGE_PASSWORD', 38, NULL),
    ('PROFILE_SETTINGS', 39, NULL),
    ('FITNESS_SETTINGS', 40, NULL),
    ('Notification_List', 41, NULL),
    ('CHAT', 42, NULL),
	('sportstechapp-oauth', 43, NULL),
	('sportstechapp-oauth-garmin', 44, NULL),
    ('SET_PASSWORD', 45, NULL),
    ('QR_LOGIN', 46, NULL),
    ('MANAGE_SUBSCRIPTION', 47, NULL),
    ('CANCELLATION_OFFER', 48, NULL),
    ('WORKOUT_START', 49, 'workout_id'),
    ('ALL_WORKOUTS', 50, 'workout_id'),
    ('YOGA_WORKOUTS', 51, 'workout_id'),
    ('TREADMILL_WORKOUTS', 52, 'workout_id'),
    ('BIKE_WORKOUTS', 53, 'workout_id'),
    ('ROWING_WORKOUTS', 54, 'workout_id'),
    ('CARDIO_SWEAT_WORKOUTS', 55, 'workout_id'),
    ('ABS_WORKOUTS', 56, 'workout_id'),
    ('DUMBBELL_WORKOUTS', 57, 'workout_id'),
    ('ALL_WORKOUT_PLANS', 58, NULL),
    ('SOCIAL_FEED', 59, NULL),
    ('FEED_NOTIFICATION', 60, 'postId'),
    ('LEADERBOARD', 61, NULL),
    ('ALL_RECIPES', 62, NULL),
    ('WORKOUT_DASHBOARD', 63, NULL),
    ('CONNECT_WEARABLES', 64, NULL);

--	Criteria Operation Enum
	INSERT INTO translation (language, text)
	VALUES ('en','Include')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_op_enum (value, index) VALUES
	('INCLUDE', 0)
	RETURNING id INTO np_criteria_op_enum_id;
 
	INSERT INTO np_criteria_op_name_tln (enum_id, translation_id)
	VALUES (np_criteria_op_enum_id, en_translation_id);

	INSERT INTO translation (language, text)
	VALUES ('en','Exclude')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_op_enum (value, index) VALUES
	('EXCLUDE', 1)
	RETURNING id INTO np_criteria_op_enum_id;

	INSERT INTO np_criteria_op_name_tln (enum_id, translation_id)
	VALUES (np_criteria_op_enum_id, en_translation_id);

	INSERT INTO translation (language, text)
	VALUES ('en','Equals')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_op_enum (value, index) VALUES
	('EQUALS', 2)
	RETURNING id INTO np_criteria_op_enum_id;
 
	INSERT INTO np_criteria_op_name_tln (enum_id, translation_id)
	VALUES (np_criteria_op_enum_id, en_translation_id);
	
	INSERT INTO translation (language, text)
	VALUES ('en','Does Not Equal')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_op_enum (value, index) VALUES
	('NOT_EQUALS', 3)
	RETURNING id INTO np_criteria_op_enum_id;
 
	INSERT INTO np_criteria_op_name_tln (enum_id, translation_id)
	VALUES (np_criteria_op_enum_id, en_translation_id);
	
	INSERT INTO translation (language, text)
	VALUES ('en','Greater Than')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_op_enum (value, index) VALUES
	('GREATER_THAN', 4)
	RETURNING id INTO np_criteria_op_enum_id;
 
	INSERT INTO np_criteria_op_name_tln (enum_id, translation_id)
	VALUES (np_criteria_op_enum_id, en_translation_id);
	
	INSERT INTO translation (language, text)
	VALUES ('en','Less Than')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_op_enum (value, index) VALUES
	('LESS_THAN', 5)
	RETURNING id INTO np_criteria_op_enum_id;

	INSERT INTO np_criteria_op_name_tln (enum_id, translation_id)
	VALUES (np_criteria_op_enum_id, en_translation_id);
	
	INSERT INTO translation (language, text)
	VALUES ('en','Greater Than or Equals')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_op_enum (value, index) VALUES
	('GREATER_THAN_OR_EQUALS', 6)
	RETURNING id INTO np_criteria_op_enum_id;

	INSERT INTO np_criteria_op_name_tln (enum_id, translation_id)
	VALUES (np_criteria_op_enum_id, en_translation_id);

	INSERT INTO translation (language, text)
	VALUES ('en','Less Than or Equals')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_op_enum (value, index) VALUES
	('LESS_THAN_OR_EQUALS', 7)
	RETURNING id INTO np_criteria_op_enum_id;

	INSERT INTO np_criteria_op_name_tln (enum_id, translation_id)
	VALUES (np_criteria_op_enum_id, en_translation_id);

	INSERT INTO translation (language, text)
	VALUES ('en','Between')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_op_enum (value, index) VALUES
	('BETWEEN', 8)
	RETURNING id INTO np_criteria_op_enum_id;

	INSERT INTO np_criteria_op_name_tln (enum_id, translation_id)
	VALUES (np_criteria_op_enum_id, en_translation_id);
	
	INSERT INTO translation (language, text)
	VALUES ('en','Not Between')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_op_enum (value, index) VALUES
	('NOT_BETWEEN', 9)
	RETURNING id INTO np_criteria_op_enum_id;
 
	INSERT INTO np_criteria_op_name_tln (enum_id, translation_id)
	VALUES (np_criteria_op_enum_id, en_translation_id);

-- 	Criteria Type Enum
	INSERT INTO translation (language, text)
	VALUES ('en','App')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_type_enum (value, index, range) VALUES
	('app', 0, false)
	RETURNING id INTO np_criteria_type_enum_id;

	INSERT INTO np_criteria_type_name_tln (enum_id, translation_id)
	VALUES (np_criteria_type_enum_id, en_translation_id);

	INSERT INTO translation (language, text)
	VALUES ('en','Demographic')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_type_enum (value, index, range) VALUES
	('country', 1, false)
	RETURNING id INTO np_criteria_type_enum_id;

	INSERT INTO np_criteria_type_name_tln (enum_id, translation_id)
	VALUES (np_criteria_type_enum_id, en_translation_id);

	INSERT INTO translation (language, text)
	VALUES ('en','Subscription Plan')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_type_enum (value, index, range) VALUES
	('subscription_plan', 2, false)
	RETURNING id INTO np_criteria_type_enum_id;

	INSERT INTO np_criteria_type_name_tln (enum_id, translation_id)
	VALUES (np_criteria_type_enum_id, en_translation_id);

	INSERT INTO translation (language, text)
	VALUES ('en','Language')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_type_enum (value, index, range) VALUES
	('language', 3, false)
	RETURNING id INTO np_criteria_type_enum_id;

	INSERT INTO np_criteria_type_name_tln (enum_id, translation_id)
	VALUES (np_criteria_type_enum_id, en_translation_id);

	INSERT INTO translation (language, text)
	VALUES ('en','Gender')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_type_enum (value, index, range) VALUES
	('gender', 4, false)
	RETURNING id INTO np_criteria_type_enum_id;

	INSERT INTO np_criteria_type_name_tln (enum_id, translation_id)
	VALUES (np_criteria_type_enum_id, en_translation_id);

	INSERT INTO translation (language, text)
	VALUES ('en','Age')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_type_enum (value, index, range) VALUES
	('age', 5, true)
	RETURNING id INTO np_criteria_type_enum_id;

	INSERT INTO np_criteria_type_name_tln (enum_id, translation_id)
	VALUES (np_criteria_type_enum_id, en_translation_id);

	INSERT INTO translation (language, text)
	VALUES ('en','Billing Cycle')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_type_enum (value, index, range) VALUES
	('billing_cycle', 6, false)
	RETURNING id INTO np_criteria_type_enum_id;

	INSERT INTO np_criteria_type_name_tln (enum_id, translation_id)
	VALUES (np_criteria_type_enum_id, en_translation_id);

	INSERT INTO translation (language, text)
	VALUES ('en','User Activity')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_type_enum (value, index, range) VALUES
	('last_active', 7, false)
	RETURNING id INTO np_criteria_type_enum_id;

	INSERT INTO np_criteria_type_name_tln (enum_id, translation_id)
	VALUES (np_criteria_type_enum_id, en_translation_id);
end $$
