--liquibase formatted sql
--changeset rupesh:ai-coach-notification-templates

-- Insert AI Coach "Never Used" notification templates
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
    'KI-Coach nie verwendet Benachrichtigung - Tag 2 nach Anmeldung',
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
    'Notification Coach IA jamais utilisé - Jour 2 après inscription',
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