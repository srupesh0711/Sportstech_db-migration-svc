--liquibase formatted sql
--changeset sportstech:ai_coach_program_not_started
--comment: AI Coach - Program Not Started Notification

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
(
    '5A529899-4076-4172-9EC3-7398C31157DA'::uuid,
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
    '3CE5F31B-B3EC-4F53-B7AC-18CD4A7254AE'::uuid,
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
    'DBFA149D-73E2-4362-A865-1DD55884D14B'::uuid,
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
);
