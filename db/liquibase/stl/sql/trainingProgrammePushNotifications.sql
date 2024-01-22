ALTER TABLE "public"."communication_template" ALTER COLUMN "communication_type" SET DATA TYPE varchar(32);
INSERT INTO "public"."communication_template" 
("message_template", "communication_type", "description", "status", "language", "subject", "html", "template_key") 
VALUES 
('Denk an deine Fitness! 
Heute ist der perfekte Tag, um wieder anzufangen!', 'PUSH_NOTIFICATION', 'only for users who started the training programme but not doing workouts from the programme for 7 days', 'VERIFIED', 'de', '⚡ Nicht aufgeben!', 'f', '5f61e3ec-33cc-4b9b-a754-9759a4aa7f89'),
('Focus on your fitness! 
Today is the perfect day to get back on track!', 'PUSH_NOTIFICATION', 'only for users who started the training programme but not doing workouts from the programme for 7 days', 'VERIFIED', 'en', '⚡ Don''t give up!', 'f', '8ecb840b-9810-4d0b-ae54-bd11751c35ef'),
('Perfektes Timing, um neue Rezepte zu entdecken. Lass dich jetzt inspirieren!', 'PUSH_NOTIFICATION', 'when user who is comitted to the training programme has his first rest day', 'VERIFIED', 'de', 'Happy Rest Day! 🧖', 'f', 'd620333c-4d9c-447e-85f5-543fc7534a41'),
('Perfect timing to try new recipes. Get inspired now!', 'PUSH_NOTIFICATION', 'when user who is comitted to the training programme has his first rest day', 'VERIFIED', 'en', 'Happy Rest Day! 🧖', 'f', '635e7a82-8c60-4c09-aa3e-58d454f080dc'),
('Unterstütze deine Regeneration mit Yoga oder Stretching. Perfekt für einen aktiven Rest Day.', 'PUSH_NOTIFICATION', 'when user who is comitted to the programm is already in his second week of the programm and its his rest day', 'VERIFIED', 'de', 'Time to relax 🧘‍♂️', 'f', '90f63656-f8dc-447a-8926-20f686526710'),
('Boost your recovery with some yoga or stretching. Perfect for an active Rest Day.', 'PUSH_NOTIFICATION', 'when user who is comitted to the programm is already in his second week of the programm and its his rest day', 'VERIFIED', 'en', 'Time to relax 🧘‍♂️', 'f', '53ba568f-1bba-470e-a105-1aadcc3ba030');