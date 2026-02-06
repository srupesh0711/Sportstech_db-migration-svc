INSERT INTO communication_template (
    template_key,
    language,
    subject,
    message_template,
    description,
    communication_type,
    status,
    html,
    created_date,
    last_modified_date,
    version
) VALUES
-- English Template
(
    '68e80469-5452-4bbc-85ff-02527efd8ec1'::uuid,
    'en',
    'Discover your AI Coach',
    'Not sure how to train? Let AI Coach build your plan for you.',
    'AI Coach never used notification - Day 2 after signup',
    'PUSH_NOTIFICATION',
    'ACTIVE',
    false,
    NOW(),
    NOW(),
    0
),
-- German Template
(
    '65727fe3-e067-41fe-be13-79c20dfbeb2b'::uuid,
    'de',
    'Entdecke deinen KI-Coach',
    'Nicht sicher, wie man trainiert? Lass den KI-Coach deinen Plan für dich erstellen.',
    'AI Coach never used notification - Day 2 after signup',
    'PUSH_NOTIFICATION',
    'ACTIVE',
    false,
    NOW(),
    NOW(),
    0
),
-- French Template
(
    '368747f8-34d4-42e4-9f44-31475373ae4d'::uuid,
    'fr',
    'Découvrez votre Coach IA',
    'Vous ne savez pas comment vous entraîner? Laissez le Coach IA créer votre plan pour vous.',
    'AI Coach never used notification - Day 2 after signup',
    'PUSH_NOTIFICATION',
    'ACTIVE',
    false,
    NOW(),
    NOW(),
    0
),
(
    'ad4a66bc-1973-4125-8c68-892579726178'::uuid,
    'en',
    'Start Your Training!',
    'You have a new training program waiting for you. Start now to reach your goals!',
    'AI Coach Program Not Started Notification',
    'PUSH_NOTIFICATION',
    'ACTIVE',
    false,
    NOW(),
    NOW(),
    0
),
(
    'a60b44c4-b3c4-461d-833c-3474f9481151'::uuid,
    'de',
    'Starte dein Training!',
    'Du hast einen neuen Trainingsplan. Starte jetzt und erreiche deine Ziele!',
    'AI Coach Program Not Started Notification',
    'PUSH_NOTIFICATION',
    'ACTIVE',
    false,
    NOW(),
    NOW(),
    0
),
(
    '71264cf9-3d85-45f3-be10-7233e781c11f'::uuid,
    'fr',
    'Commencez votre entraînement !',
    'Vous avez un nouveau programme d''entraînement. Commencez maintenant pour atteindre vos objectifs !',
    'AI Coach Program Not Started Notification',
    'PUSH_NOTIFICATION',
    'ACTIVE',
    false,
    NOW(),
    NOW(),
    0
)
    ON CONFLICT (template_key) 
    DO UPDATE SET
        description = EXCLUDED.description,
        message_template = EXCLUDED.message_template,
        subject = EXCLUDED.subject,
        last_modified_date = NOW();
