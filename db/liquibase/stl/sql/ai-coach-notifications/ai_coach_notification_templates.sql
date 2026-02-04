-- Insert AI Coach "Never Used" notification templates
INSERT INTO communication_template (
    template_key,
    language,
    subject,
    message_template,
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
    'Your personal AI fitness coach is ready!',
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
    'Dein persönlicher KI-Fitness-Coach ist bereit!',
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
    'Votre coach fitness IA personnel est prêt!',
    'PUSH_NOTIFICATION',
    'ACTIVE',
    false,
    NOW(),
    NOW(),
    0
)
    ON CONFLICT (template_key) DO NOTHING;