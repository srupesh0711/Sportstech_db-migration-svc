
CREATE TRIGGER audit_log_trigger_account 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.account 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_address 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.address 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_amplitude_data 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.amplitude_data 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_app_build_history 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.app_build_history 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_app_build_history_event_enum 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.app_build_history_event_enum 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_app_build_imp_notes 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.app_build_imp_notes 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_app_build_info 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.app_build_info 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_app_build_release_notes 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.app_build_release_notes 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_app_build_type_enum 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.app_build_type_enum 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_banner 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.banner 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_banner_description_translation 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.banner_description_translation 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_banner_image 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.banner_image 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_banner_page_name_enum 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.banner_page_name_enum 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_banner_page_name_enum_description_translation 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.banner_page_name_enum_description_translation 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_banner_page_name_enum_display_name_translation 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.banner_page_name_enum_display_name_translation 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_banner_supported_content_access_type 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.banner_supported_content_access_type 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_banner_title_translation 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.banner_title_translation 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_black_friday_challenge_coupon_code 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.black_friday_challenge_coupon_code 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_calorie_calculator 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.calorie_calculator 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();

CREATE TRIGGER audit_log_trigger_client_enum 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.client_enum 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_client_enum_display_name_translation 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.client_enum_display_name_translation 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_cms_user 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.cms_user 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_communication_template 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.communication_template 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_communication_template_image 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.communication_template_image 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_country 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.country 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_customer 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.customer 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_customer_preference 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.customer_preference 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();

CREATE TRIGGER audit_log_trigger_diet_classification 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.diet_classification 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_diet_classification_description_translation 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.diet_classification_description_translation 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_diet_classification_display_name_translation 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.diet_classification_display_name_translation 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_equipment_category 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.equipment_category 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_equipment_category_image 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.equipment_category_image 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_equipment_category_image_type 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.equipment_category_image_type 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_equipment_category_name_translation 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.equipment_category_name_translation 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_equipment_subcategory 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.equipment_subcategory 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_equipment_subcategory_image 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.equipment_subcategory_image 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_equipment_subcategory_image_type 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.equipment_subcategory_image_type 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_equipment_subcategory_name_translation 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.equipment_subcategory_name_translation 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_equipment_type 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.equipment_type 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_faq 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.faq 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_faq_description_translation 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.faq_description_translation 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_faq_enum 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.faq_enum 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_faq_enum_description_translation 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.faq_enum_description_translation 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_faq_enum_display_name_translation 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.faq_enum_display_name_translation 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_faq_title_translation 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.faq_title_translation 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_feedback 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.feedback 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_feedback_image 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.feedback_image 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_feedback_tags 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.feedback_tags 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_feedback_video 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.feedback_video 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_file 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.file 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_firebase_token 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.firebase_token 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_fitbit_acitivity_log 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.fitbit_acitivity_log 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_fitbit_device 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.fitbit_device 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_fitness_goal_enum 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.fitness_goal_enum 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_fitness_goal_enum_description_translation 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.fitness_goal_enum_description_translation 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_fitness_goal_enum_display_name_translation 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.fitness_goal_enum_display_name_translation 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_fitness_goal_enum_image 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.fitness_goal_enum_image 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_fitness_level_enum 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.fitness_level_enum 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_fitness_level_enum_description_translation 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.fitness_level_enum_description_translation 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_fitness_level_enum_display_name_translation 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.fitness_level_enum_display_name_translation 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_fitness_level_enum_image 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.fitness_level_enum_image 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_friend 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.friend 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_friend_request 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.friend_request 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_group_member 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.group_member 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_groups 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.groups 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_health_file_data 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.health_file_data 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_ingredient_name_translation 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.ingredient_name_translation 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_issue_reason_enum 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.issue_reason_enum 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_issue_reason_enum_description_translation 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.issue_reason_enum_description_translation 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_issue_reason_enum_display_name_translation 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.issue_reason_enum_display_name_translation 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_issue_type_enum 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.issue_type_enum 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_issue_type_enum_description_translation 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.issue_type_enum_description_translation 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_issue_type_enum_display_name_translation 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.issue_type_enum_display_name_translation 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_language 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.language 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_meal_classification 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.meal_classification 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_meal_classification_description_translation 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.meal_classification_description_translation 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_meal_classification_display_name_translation 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.meal_classification_display_name_translation 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_most_timespent 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.most_timespent 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_most_timespent_description_translation 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.most_timespent_description_translation 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_most_timespent_display_name_translation 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.most_timespent_display_name_translation 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_news 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.news 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_news_category_enum 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.news_category_enum 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_news_category_enum_description_translation 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.news_category_enum_description_translation 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_news_category_enum_display_name_translation 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.news_category_enum_display_name_translation 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_news_description_translation 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.news_description_translation 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_news_image 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.news_image 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_news_title_translation 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.news_title_translation 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_news_type_enum 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.news_type_enum 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_news_type_enum_description_translation 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.news_type_enum_description_translation 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_news_type_enum_display_name_translation 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.news_type_enum_display_name_translation 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_news_video 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.news_video 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_notification 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.notification 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_notification_action_type 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.notification_action_type 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_notification_applicable_client 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.notification_applicable_client 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_notification_body_translation 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.notification_body_translation 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_notification_image 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.notification_image 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_notification_title_translation 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.notification_title_translation 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_nutrition_info_translation 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.nutrition_info_translation 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_nutritionist 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.nutritionist 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_nutritionist_image 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.nutritionist_image 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_nutritionist_image_type 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.nutritionist_image_type 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_recipe 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.recipe 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_recipe_calorie_count 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.recipe_calorie_count 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_recipe_description_translation 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.recipe_description_translation 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_recipe_diet_classification 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.recipe_diet_classification 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_recipe_image 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.recipe_image 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_recipe_image_type 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.recipe_image_type 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_recipe_ingredient 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.recipe_ingredient 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_recipe_instruction 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.recipe_instruction 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_recipe_instruction_description_translation 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.recipe_instruction_description_translation 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_recipe_instruction_name_translation 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.recipe_instruction_name_translation 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_recipe_meal_classification 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.recipe_meal_classification 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_recipe_name_translation 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.recipe_name_translation 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_recipe_nutrition 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.recipe_nutrition 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_recipe_nutrition_type 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.recipe_nutrition_type 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_recipe_nutritionist 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.recipe_nutritionist 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_recipe_pinned 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.recipe_pinned 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_recipe_rating 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.recipe_rating 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_recipe_related_video 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.recipe_related_video 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_recipe_related_video_translation 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.recipe_related_video_translation 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_recipe_supported_content_access_type 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.recipe_supported_content_access_type 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_scheduler_event_trigger 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.scheduler_event_trigger 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_scheduler_job_info 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.scheduler_job_info 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_stl_challenge 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.stl_challenge 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_stl_challenge_category 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.stl_challenge_category 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_stl_challenge_description_translation 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.stl_challenge_description_translation 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_stl_challenge_footer_text_translation 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.stl_challenge_footer_text_translation 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_stl_challenge_goal 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.stl_challenge_goal 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_stl_challenge_goal_type 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.stl_challenge_goal_type 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_stl_challenge_image 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.stl_challenge_image 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_stl_challenge_name_translation 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.stl_challenge_name_translation 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_stl_challenge_supported_content_access_type 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.stl_challenge_supported_content_access_type 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_subscription 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.subscription 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_subscription_billing_cycle_enum 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.subscription_billing_cycle_enum 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_subscription_billing_cycle_enum_description_translation 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.subscription_billing_cycle_enum_description_translation 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_subscription_billing_cycle_enum_display_name_translation 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.subscription_billing_cycle_enum_display_name_translation 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_subscription_coupon 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.subscription_coupon 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_subscription_coupon_batch 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.subscription_coupon_batch 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_subscription_payment 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.subscription_payment 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_subscription_plan 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.subscription_plan 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_subscription_plan_description_translation 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.subscription_plan_description_translation 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_subscription_plan_name_translation 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.subscription_plan_name_translation 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_subscription_type_enum 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.subscription_type_enum 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_subscription_type_enum_description_translation 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.subscription_type_enum_description_translation 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_subscription_type_enum_display_name_translation 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.subscription_type_enum_display_name_translation 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_subscription_webhook_event 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.subscription_webhook_event 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_supported_equipment_subcategory_training_programme 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.supported_equipment_subcategory_training_programme 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_supported_subscription_billing_cycle 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.supported_subscription_billing_cycle 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_supported_workout_equipment_subcategory 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.supported_workout_equipment_subcategory 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_system_activity 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.system_activity 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_system_activity_log 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.system_activity_log 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_system_messages 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.system_messages 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_trainer 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.trainer 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_trainer_image 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.trainer_image 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_trainer_image_type 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.trainer_image_type 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_training_programme 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.training_programme 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_training_programme_activity_type 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.training_programme_activity_type 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_training_programme_description_translation 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.training_programme_description_translation 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_training_programme_image 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.training_programme_image 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_training_programme_schedule_day 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.training_programme_schedule_day 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_training_programme_schedule_status 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.training_programme_schedule_status 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_training_programme_schedule_time_slot 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.training_programme_schedule_time_slot 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_training_programme_schedule_week 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.training_programme_schedule_week 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_training_programme_supported_content_access_type 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.training_programme_supported_content_access_type 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_training_programme_title_translation 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.training_programme_title_translation 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_training_target 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.training_target 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_training_target_description_translation 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.training_target_description_translation 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_training_target_display_name_translation 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.training_target_display_name_translation 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_training_type_enum 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.training_type_enum 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_training_type_enum_description_translation 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.training_type_enum_description_translation 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_training_type_enum_display_name_translation 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.training_type_enum_display_name_translation 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_training_type_enum_image 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.training_type_enum_image 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_translation 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.translation 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_unit_of_measurement 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.unit_of_measurement 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_user_activity 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.user_activity 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_user_activity_level_enum 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.user_activity_level_enum 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_user_activity_level_enum_description_translation 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.user_activity_level_enum_description_translation 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_user_activity_level_enum_display_name_translation 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.user_activity_level_enum_display_name_translation 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_user_address 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.user_address 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_user_health_file_device 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.user_health_file_device 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_user_persona 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.user_persona 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_user_preference 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.user_preference 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_user_preference_equipment_subcategory 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.user_preference_equipment_subcategory 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_user_stl_challenge_data 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.user_stl_challenge_data 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_user_stl_challenge_goal_data 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.user_stl_challenge_goal_data 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_user_training_programme_data 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.user_training_programme_data 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_user_training_programme_data_status 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.user_training_programme_data_status 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_user_training_programme_schedule_day_data 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.user_training_programme_schedule_day_data 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_user_training_programme_schedule_time_slot_data 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.user_training_programme_schedule_time_slot_data 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_user_training_programme_schedule_week_data 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.user_training_programme_schedule_week_data 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_user_workout_per_week_enum 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.user_workout_per_week_enum 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_user_workout_per_week_enum_description_translation 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.user_workout_per_week_enum_description_translation 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_user_workout_per_week_enum_display_name_translation 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.user_workout_per_week_enum_display_name_translation 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_users 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.users 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_version_history 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.version_history 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_workout 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.workout 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_workout_auto_adjust_config 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.workout_auto_adjust_config 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_workout_auto_adjust_config_value 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.workout_auto_adjust_config_value 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_workout_description_translation 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.workout_description_translation 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_workout_difficulty 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.workout_difficulty 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_workout_duration_enum 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.workout_duration_enum 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_workout_duration_enum_description_translation 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.workout_duration_enum_description_translation 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_workout_duration_enum_display_name_translation 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.workout_duration_enum_display_name_translation 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_workout_history 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.workout_history 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_workout_history_data 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.workout_history_data 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_workout_image 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.workout_image 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_workout_image_type 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.workout_image_type 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_workout_per_week 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.workout_per_week 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_workout_per_week_description_translation 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.workout_per_week_description_translation 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_workout_per_week_display_name_translation 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.workout_per_week_display_name_translation 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_workout_rating 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.workout_rating 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_workout_stage 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.workout_stage 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_workout_stage_name_translation 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.workout_stage_name_translation 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_workout_summary 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.workout_summary 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_workout_supported_content_access_type 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.workout_supported_content_access_type 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_workout_supported_language 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.workout_supported_language 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_workout_title_translation 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.workout_title_translation 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_workout_trainer 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.workout_trainer 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_workout_type 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.workout_type 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_workout_video 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.workout_video 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();


CREATE TRIGGER audit_log_trigger_workout_video_type 
    BEFORE INSERT OR UPDATE OR DELETE 
ON public.workout_video_type 
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();
