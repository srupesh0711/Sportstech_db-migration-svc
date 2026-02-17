-- AI Coach Inactive User Notification Templates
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
-- English Template (Inactive)
(
    '21ea4f05-3d66-47c3-9c31-b330ec2b22fa'::uuid,
    'en',
    'Your training plan is waiting!',
    'Your training plan is waiting – want to continue where you left off?',
    'AI Coach Inactive User Notification - 7 Days',
    'PUSH_NOTIFICATION',
    'ACTIVE',
    false,
    NOW(),
    NOW(),
    0
),
-- German Template (Inactive)
(
    'e59f9e2b-4442-47f7-9af3-ad0cbcdc1004'::uuid,
    'de',
    'Dein Trainingsplan wartet!',
    'Dein Trainingsplan wartet – möchtest du dort weitermachen, wo du aufgehört hast?',
    'AI Coach Inactive User Notification - 7 Days',
    'PUSH_NOTIFICATION',
    'ACTIVE',
    false,
    NOW(),
    NOW(),
    0
),
-- French Template (Inactive)
(
    'e3ae2dda-8971-4aa1-9239-b8bef4a6f8df'::uuid,
    'fr',
    'Votre plan d''entraînement vous attend !',
    'Votre plan d''entraînement vous attend – voulez-vous reprendre là où vous vous étiez arrêté ?',
    'AI Coach Inactive User Notification - 7 Days',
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
