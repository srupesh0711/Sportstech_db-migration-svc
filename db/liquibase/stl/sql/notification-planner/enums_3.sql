do $$
	DECLARE en_translation_id translation.id%TYPE;
	DECLARE np_criteria_val_enum_id np_criteria_val_enum.id%TYPE;
begin
	-- Afghanistan
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('AF', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Afghanistan')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Albania
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('AL', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Albania')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Algeria
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('DZ', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Algeria')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Andorra
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('AD', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Andorra')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Angola
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('AO', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Angola')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Antigua and Barbuda
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('AG', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Antigua and Barbuda')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Argentina
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('AR', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Argentina')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Armenia
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('AM', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Armenia')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Australia
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('AU', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Australia')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Austria
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('AT', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Austria')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Azerbaijan
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('AZ', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Azerbaijan')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Bahamas
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('BS', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Bahamas')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Bahrain
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('BH', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Bahrain')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Bangladesh
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('BD', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Bangladesh')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Barbados
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('BB', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Barbados')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Belarus
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('BY', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Belarus')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Belgium
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('BE', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Belgium')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Belize
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('BZ', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Belize')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Benin
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('BJ', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Benin')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Bhutan
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('BT', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Bhutan')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Bolivia
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('BO', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Bolivia')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Bosnia and Herzegovina
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('BA', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Bosnia and Herzegovina')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Botswana
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('BW', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Botswana')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Brazil
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('BR', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Brazil')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Brunei
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('BN', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Brunei')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Bulgaria
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('BG', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Bulgaria')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Burkina Faso
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('BF', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Burkina Faso')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Burundi
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('BI', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Burundi')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Cambodia
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('KH', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Cambodia')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Cameroon
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('CM', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Cameroon')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Canada
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('CA', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Canada')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Cape Verde
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('CV', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Cape Verde')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Central African Republic
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('CF', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Central African Republic')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Chad
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('TD', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Chad')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Chile
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('CL', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Chile')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- China
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('CN', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','China')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Colombia
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('CO', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Colombia')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Comoros
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('KM', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Comoros')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Congo (Republic)
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('CG', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Congo (Republic)')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Congo (Democratic Republic)
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('CD', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Congo (Democratic Republic)')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Costa Rica
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('CR', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Costa Rica')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Croatia
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('HR', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Croatia')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Cuba
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('CU', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Cuba')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Cyprus
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('CY', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Cyprus')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Czech Republic
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('CZ', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Czech Republic')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Denmark
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('DK', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Denmark')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Djibouti
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('DJ', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Djibouti')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Dominica
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('DM', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Dominica')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Dominican Republic
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('DO', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Dominican Republic')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Ecuador
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('EC', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Ecuador')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Egypt
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('EG', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Egypt')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- El Salvador
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('SV', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','El Salvador')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Equatorial Guinea
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('GQ', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Equatorial Guinea')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Eritrea
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('ER', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Eritrea')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Estonia
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('EE', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Estonia')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Eswatini (Swaziland)
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('SZ', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Eswatini')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Ethiopia
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('ET', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Ethiopia')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Fiji
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('FJ', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Fiji')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Finland
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('FI', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Finland')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- France
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('FR', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','France')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Gabon
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('GA', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Gabon')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Gambia
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('GM', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Gambia')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Georgia
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('GE', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Georgia')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Germany
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('DE', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Germany')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Ghana
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('GH', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Ghana')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Greece
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('GR', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Greece')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Grenada
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('GD', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Grenada')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Guatemala
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('GT', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Guatemala')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Guinea
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('GN', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Guinea')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Guinea-Bissau
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('GW', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Guinea-Bissau')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Guyana
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('GY', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Guyana')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Haiti
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('HT', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Haiti')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Honduras
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('HN', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Honduras')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Hungary
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('HU', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Hungary')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Iceland
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('IS', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Iceland')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- India
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('IN', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','India')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Indonesia
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('ID', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Indonesia')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Iran
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('IR', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Iran')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Iraq
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('IQ', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Iraq')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Ireland
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('IE', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Ireland')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Israel
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('IL', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Israel')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Italy
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('IT', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Italy')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Jamaica
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('JM', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Jamaica')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Japan
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('JP', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Japan')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Jordan
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('JO', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Jordan')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Kazakhstan
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('KZ', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Kazakhstan')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Kenya
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('KE', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Kenya')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Kiribati
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('KI', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Kiribati')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Korea, North
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('KP', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','North Korea')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Korea, South
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('KR', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','South Korea')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Kuwait
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('KW', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Kuwait')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Kyrgyzstan
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('KG', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Kyrgyzstan')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Laos
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('LA', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Laos')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Latvia
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('LV', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Latvia')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Lebanon
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('LB', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Lebanon')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Lesotho
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('LS', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Lesotho')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Liberia
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('LR', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Liberia')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Libya
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('LY', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Libya')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Liechtenstein
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('LI', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Liechtenstein')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Lithuania
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('LT', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Lithuania')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Luxembourg
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('LU', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Luxembourg')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Madagascar
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('MG', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Madagascar')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Malawi
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('MW', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Malawi')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Malaysia
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('MY', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Malaysia')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Maldives
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('MV', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Maldives')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Mali
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('ML', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Mali')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Malta
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('MT', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Malta')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Marshall Islands
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('MH', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Marshall Islands')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Mauritania
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('MR', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Mauritania')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Mauritius
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('MU', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Mauritius')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Mexico
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('MX', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Mexico')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Micronesia
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('FM', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Micronesia')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Moldova
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('MD', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Moldova')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Monaco
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('MC', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Monaco')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Mongolia
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('MN', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Mongolia')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Montenegro
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('ME', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Montenegro')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Morocco
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('MA', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Morocco')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Mozambique
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('MZ', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Mozambique')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Myanmar (Burma)
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('MM', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Myanmar')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Namibia
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('NA', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Namibia')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Nauru
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('NR', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Nauru')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Nepal
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('NP', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Nepal')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Netherlands
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('NL', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Netherlands')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- New Zealand
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('NZ', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','New Zealand')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Nicaragua
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('NI', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Nicaragua')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Niger
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('NE', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Niger')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Nigeria
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('NG', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Nigeria')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- North Macedonia
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('MK', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','North Macedonia')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Norway
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('NO', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Norway')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Oman
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('OM', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Oman')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Pakistan
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('PK', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Pakistan')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Palau
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('PW', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Palau')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Palestine
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('PS', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Palestine')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Panama
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('PA', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Panama')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Papua New Guinea
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('PG', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Papua New Guinea')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Paraguay
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('PY', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Paraguay')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Peru
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('PE', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Peru')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Philippines
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('PH', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Philippines')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Poland
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('PL', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Poland')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Portugal
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('PT', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Portugal')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Qatar
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('QA', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Qatar')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Romania
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('RO', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Romania')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Russia
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('RU', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Russia')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Rwanda
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('RW', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Rwanda')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Saint Kitts and Nevis
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('KN', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Saint Kitts and Nevis')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Saint Lucia
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('LC', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Saint Lucia')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Saint Vincent and the Grenadines
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('VC', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Saint Vincent and the Grenadines')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Samoa
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('WS', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Samoa')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- San Marino
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('SM', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','San Marino')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Sao Tome and Principe
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('ST', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Sao Tome and Principe')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Saudi Arabia
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('SA', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Saudi Arabia')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Senegal
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('SN', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Senegal')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Serbia
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('RS', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Serbia')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Seychelles
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('SC', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Seychelles')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Sierra Leone
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('SL', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Sierra Leone')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Singapore
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('SG', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Singapore')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Slovakia
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('SK', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Slovakia')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Slovenia
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('SI', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Slovenia')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Solomon Islands
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('SB', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Solomon Islands')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Somalia
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('SO', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Somalia')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- South Africa
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('ZA', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','South Africa')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- South Sudan
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('SS', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','South Sudan')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Spain
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('ES', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Spain')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Sri Lanka
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('LK', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Sri Lanka')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Sudan
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('SD', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Sudan')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Suriname
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('SR', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Suriname')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Sweden
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('SE', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Sweden')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Switzerland
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('CH', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Switzerland')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Syria
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('SY', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Syria')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Taiwan
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('TW', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Taiwan')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Tajikistan
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('TJ', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Tajikistan')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Tanzania
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('TZ', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Tanzania')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Thailand
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('TH', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Thailand')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Timor-Leste
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('TL', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Timor-Leste')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Togo
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('TG', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Togo')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Tonga
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('TO', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Tonga')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Trinidad and Tobago
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('TT', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Trinidad and Tobago')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Tunisia
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('TN', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Tunisia')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Turkey
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('TR', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Turkey')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Turkmenistan
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('TM', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Turkmenistan')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Tuvalu
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('TV', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Tuvalu')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Uganda
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('UG', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Uganda')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Ukraine
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('UA', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Ukraine')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- United Arab Emirates
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('AE', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','United Arab Emirates')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- United Kingdom
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('GB', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','United Kingdom')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- United States
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('US', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','United States')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Uruguay
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('UY', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Uruguay')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Uzbekistan
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('UZ', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Uzbekistan')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Vanuatu
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('VU', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Vanuatu')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Vatican City
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('VA', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Vatican City')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Venezuela
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('VE', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Venezuela')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Vietnam
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('VN', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Vietnam')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Yemen
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('YE', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Yemen')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Zambia
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('ZM', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Zambia')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

	-- Zimbabwe
	INSERT INTO np_criteria_val_enum (value, min_value, max_value, index, criteria_type_id) VALUES
	('ZW', null, null, 0, (SELECT id FROM np_criteria_type_enum WHERE value = 'country'))
	RETURNING id INTO np_criteria_val_enum_id;

	INSERT INTO translation (language, text)
	VALUES ('en','Zimbabwe')
	RETURNING id INTO en_translation_id;

	INSERT INTO np_criteria_val_name_tln (enum_id, translation_id) VALUES
	(np_criteria_val_enum_id, en_translation_id);

end $$
