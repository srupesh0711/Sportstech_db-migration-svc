DELETE FROM firebase_token WHERE token = '' OR token = NULL;

DELETE FROM firebase_token
WHERE id IN
(
	SELECT id
	FROM (
		SELECT  
			ROW_NUMBER() OVER (PARTITION BY token ORDER BY created_date DESC) AS rn,
			id
		FROM 
			firebase_token
		) AS sq
	WHERE rn > 1
);

CREATE UNIQUE INDEX idx_unique_firebase_token ON firebase_token (token);
