do $$
	DECLARE en_translation_id translation.id%TYPE;
	DECLARE np_criteria_val_enum_id np_criteria_val_enum.id%TYPE;
begin
-- 	Criteria Type Operations
	INSERT INTO np_criteria_type_op (criteria_type_id, criteria_op_id) VALUES
	((SELECT id FROM np_criteria_type_enum WHERE value = 'app'), (SELECT id FROM np_criteria_op_enum WHERE value = 'INCLUDE'));

	INSERT INTO np_criteria_type_op (criteria_type_id, criteria_op_id) VALUES
	((SELECT id FROM np_criteria_type_enum WHERE value = 'app'), (SELECT id FROM np_criteria_op_enum WHERE value = 'EXCLUDE'));

	INSERT INTO np_criteria_type_op (criteria_type_id, criteria_op_id) VALUES
	((SELECT id FROM np_criteria_type_enum WHERE value = 'country'), (SELECT id FROM np_criteria_op_enum WHERE value = 'INCLUDE'));

	INSERT INTO np_criteria_type_op (criteria_type_id, criteria_op_id) VALUES
	((SELECT id FROM np_criteria_type_enum WHERE value = 'country'), (SELECT id FROM np_criteria_op_enum WHERE value = 'EXCLUDE'));

	INSERT INTO np_criteria_type_op (criteria_type_id, criteria_op_id) VALUES
	((SELECT id FROM np_criteria_type_enum WHERE value = 'subscription_plan'), (SELECT id FROM np_criteria_op_enum WHERE value = 'INCLUDE'));

	INSERT INTO np_criteria_type_op (criteria_type_id, criteria_op_id) VALUES
	((SELECT id FROM np_criteria_type_enum WHERE value = 'subscription_plan'), (SELECT id FROM np_criteria_op_enum WHERE value = 'EXCLUDE'));

	INSERT INTO np_criteria_type_op (criteria_type_id, criteria_op_id) VALUES
	((SELECT id FROM np_criteria_type_enum WHERE value = 'language'), (SELECT id FROM np_criteria_op_enum WHERE value = 'INCLUDE'));

	INSERT INTO np_criteria_type_op (criteria_type_id, criteria_op_id) VALUES
	((SELECT id FROM np_criteria_type_enum WHERE value = 'language'), (SELECT id FROM np_criteria_op_enum WHERE value = 'EXCLUDE'));

	INSERT INTO np_criteria_type_op (criteria_type_id, criteria_op_id) VALUES
	((SELECT id FROM np_criteria_type_enum WHERE value = 'gender'), (SELECT id FROM np_criteria_op_enum WHERE value = 'INCLUDE'));

	INSERT INTO np_criteria_type_op (criteria_type_id, criteria_op_id) VALUES
	((SELECT id FROM np_criteria_type_enum WHERE value = 'gender'), (SELECT id FROM np_criteria_op_enum WHERE value = 'EXCLUDE'));

	INSERT INTO np_criteria_type_op (criteria_type_id, criteria_op_id) VALUES
	((SELECT id FROM np_criteria_type_enum WHERE value = 'age'), (SELECT id FROM np_criteria_op_enum WHERE value = 'BETWEEN'));

	INSERT INTO np_criteria_type_op (criteria_type_id, criteria_op_id) VALUES
	((SELECT id FROM np_criteria_type_enum WHERE value = 'age'), (SELECT id FROM np_criteria_op_enum WHERE value = 'NOT_BETWEEN'));

	INSERT INTO np_criteria_type_op (criteria_type_id, criteria_op_id) VALUES
	((SELECT id FROM np_criteria_type_enum WHERE value = 'billing_cycle'), (SELECT id FROM np_criteria_op_enum WHERE value = 'INCLUDE'));

	INSERT INTO np_criteria_type_op (criteria_type_id, criteria_op_id) VALUES
	((SELECT id FROM np_criteria_type_enum WHERE value = 'billing_cycle'), (SELECT id FROM np_criteria_op_enum WHERE value = 'EXCLUDE'));

	INSERT INTO np_criteria_type_op (criteria_type_id, criteria_op_id) VALUES
	((SELECT id FROM np_criteria_type_enum WHERE value = 'last_active'), (SELECT id FROM np_criteria_op_enum WHERE value = 'EQUALS'));

	INSERT INTO np_criteria_type_op (criteria_type_id, criteria_op_id) VALUES
	((SELECT id FROM np_criteria_type_enum WHERE value = 'last_active'), (SELECT id FROM np_criteria_op_enum WHERE value = 'GREATER_THAN_OR_EQUALS'));

	INSERT INTO np_criteria_type_op (criteria_type_id, criteria_op_id) VALUES
	((SELECT id FROM np_criteria_type_enum WHERE value = 'last_active'), (SELECT id FROM np_criteria_op_enum WHERE value = 'LESS_THAN_OR_EQUALS'));

--	Criteria Values
	-- App
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('STLIOS', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'app'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','STL (iOS)')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('STLANDROID', null, null, 1, (SELECT id FROM np_criteria_type_enum WHERE value = 'app'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','STL (Android)')
	RETURNING id INTO en_translation_id;

	-- Subscription Plan
	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('FREEMIUM', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'subscription_plan'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Free Plan')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('STLPLUS', null, null, 1, (SELECT id FROM np_criteria_type_enum WHERE value = 'subscription_plan'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','STL Plus')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Genders
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('MALE', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'gender'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Male')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('FEMALE', null, null, 1, (SELECT id FROM np_criteria_type_enum WHERE value = 'gender'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Female')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('OTHERS', null, null, 2, (SELECT id FROM np_criteria_type_enum WHERE value = 'gender'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Others')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Billing Cycles SQL Insert Script
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('MONTHLY', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'billing_cycle'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Monthly')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('YEARLY', null, null, 1, (SELECT id FROM np_criteria_type_enum WHERE value = 'billing_cycle'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Yearly')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Age Ranges SQL Insert Script
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	(null, 18, 24, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'age'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','18 - 24')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	(null, 25, 34, 1, (SELECT id FROM np_criteria_type_enum WHERE value = 'age'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','25 - 34')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	(null, 35, 44, 2, (SELECT id FROM np_criteria_type_enum WHERE value = 'age'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','35 - 44')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	(null, 45, 54, 3, (SELECT id FROM np_criteria_type_enum WHERE value = 'age'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','45 - 54')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	(null, 55, 64, 4, (SELECT id FROM np_criteria_type_enum WHERE value = 'age'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','55 - 64')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	(null, 65, 1000, 5, (SELECT id FROM np_criteria_type_enum WHERE value = 'age'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','65 or over')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Last Active SQL Insert Script

	-- Active user - Day 1
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	(null, 1, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'last_active'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Active user - Day 1')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Active user - Day 3
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	(null, 3, null, 1, (SELECT id FROM np_criteria_type_enum WHERE value = 'last_active'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Active user - Day 3')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Active user - Day 7
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	(null, 7, null, 2, (SELECT id FROM np_criteria_type_enum WHERE value = 'last_active'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Active user - Day 7')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Active user - Day 14
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	(null, 14, null, 3, (SELECT id FROM np_criteria_type_enum WHERE value = 'last_active'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Active user - Day 14')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Active user - Day 30
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	(null, 30, null, 4, (SELECT id FROM np_criteria_type_enum WHERE value = 'last_active'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Active user - Day 30')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Inactive - Day 1
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	(null, 31, null, 5, (SELECT id FROM np_criteria_type_enum WHERE value = 'last_active'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Inactive - Day 1')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

end $$
