CREATE OR REPLACE PROCEDURE delete_user_all_data(p_user_id BIGINT)
 AS $$
DECLARE
    rec RECORD;
    delete_sql TEXT;
BEGIN
    FOR rec IN SELECT DISTINCT * FROM (
        VALUES
            ('ai_coach_feedback', 'user_id'),
            ('ai_coach_session', 'user_id'),
            ('app_build_history', 'user_id'),
            ('apple_health_app', 'user_id'),
            ('apple_watch', 'user_id'),
            ('apple_watch_acitivity_log', 'user_id'),
            ('apple_watch_daily_metrics', 'user_id'),
            ('bmi', 'user_id'),
            ('calorie_calculator', 'user_id'),
            ('chat_member', 'user_id'),
            ('chat_member_block', 'blocked_by'),
            ('chat_member_block', 'blocked_user'),
            ('chat_member_message_status', 'user_id'),
            ('chat_message', 'user_id'),
            ('chat_report', 'reported_user'),
            ('chat_report', 'reporting_user'),
            ('customer_page_info', 'user_id'),
            ('daily_health_app_data', 'user_id'),
            ('daily_internal_data', 'user_id'),
            ('daily_summarised_health_file_data', 'user_id'),
            ('daily_wearables_data', 'user_id'),
            ('feedback', 'user_id'),
            ('fitbit_acitivity_log', 'user_id'),
            ('fitbit_activities_intraday_calories', 'user_id'),
            ('fitbit_activities_intraday_distance', 'user_id'),
            ('fitbit_activities_intraday_heart', 'user_id'),
            ('fitbit_activities_intraday_steps', 'user_id'),
            ('fitbit_aggregated_data', 'user_id'),
            ('fitbit_daily_metrics', 'user_id'),
            ('fitbit_device', 'user_id'),
            ('fitbit_notification_details', 'user_id'),
            ('friend', 'user1_id'),
            ('friend', 'user2_id'),
            ('friend_request', 'sender_id'),
            ('friend_request', 'user_id'),
            ('game_pb_rider_profile', 'user_id'),
            ('garmin', 'user_id'),
            ('garmin_activity_log', 'user_id'),
            ('garmin_aggregated_data', 'user_id'),
            ('garmin_daily_metrics', 'user_id'),
            ('garmin_epochs_metrics', 'user_id'),
            ('garmin_sleep_data', 'user_id'),
            ('group_member', 'member_id'),
            ('groups', 'creator_id'),
            ('health_app_apple_daily_data', 'user_id'),
            ('health_app_apple_watch_daily_data', 'user_id'),
            ('health_app_fitbit_daily_data', 'user_id'),
            ('health_app_garmin_daily_data', 'user_id'),
            ('health_app_others_daily_data', 'user_id'),
            ('health_connect', 'user_id'),
            ('health_connect_android_daily_data', 'user_id'),
            ('health_connect_apple_watch_daily_data', 'user_id'),
            ('health_connect_fitbit_daily_data', 'user_id'),
            ('health_connect_garmin_daily_data', 'user_id'),
            ('health_connect_others_daily_data', 'user_id'),
            ('health_connect_oura_daily_data', 'user_id'),
            ('health_file_daily_metrics', 'user_id'),
            ('hourly_health_app_data', 'user_id'),
            ('hourly_internal_data', 'user_id'),
            ('hourly_summarised_health_file_data', 'user_id'),
            ('hourly_wearables_data', 'user_id'),
            ('minutely_health_app_data', 'user_id'),
            ('minutely_internal_data', 'user_id'),
            ('minutely_summarised_health_file_data', 'user_id'),
            ('minutely_wearables_data', 'user_id'),
            ('monthly_health_app_data', 'user_id'),
            ('monthly_internal_data', 'user_id'),
            ('monthly_summarised_health_file_data', 'user_id'),
            ('monthly_wearables_data', 'user_id'),
            ('oura_activity_raw_data', 'user_id'),
            ('oura_aggregated_data', 'user_id'),
            ('oura_device', 'user_id'),
            ('oura_sleep_raw_data', 'user_id'),
            ('oura_sleep_summarised_data', 'user_id'),
            ('recipe_pinned', 'user_id'),
            ('recipe_rating', 'user_id'),
            ('stl_feed_post', 'author'),
            ('stl_feed_post', 'post_author_id'),
            ('stl_feed_post', 'published_by'),
            ('stl_feed_post_comment', 'user_id'),
            ('stl_feed_post_comment_reaction', 'user_id'),
            ('stl_feed_post_comment_report_action_history', 'user_id'),
            ('stl_feed_post_comment_report_history', 'reported_user'),
            ('stl_feed_post_comment_report_history', 'reporting_user'),
            ('stl_feed_post_latest_reaction', 'user_id'),
            ('stl_feed_post_poll_vote', 'user_id'),
            ('stl_feed_post_reaction', 'user_id'),
            ('stl_feed_post_view_history', 'user_id'),
            ('subscription', 'free_extension_given_by'),
            ('subscription', 'user_id'),
            ('training_programme', 'user_id'),
            ('user_activity_metrics', 'user_id'),
            ('user_app_prompt_activity', 'user_id'),
            ('user_app_rating', 'user_id'),
            ('user_goals', 'user_id'),
            ('user_health_file_device', 'user_id'),
            ('user_health_file_sync', 'user_id'),
            ('user_health_metrics', 'user_id'),
            ('user_measurement_history', 'user_id'),
            ('user_medical_condition', 'user_id'),
            ('user_other_metrics', 'user_id'),
            ('user_policy_acceptance', 'user_id'),
            ('user_socket_session', 'user_id'),
            ('user_stl_challenge_data', 'user_id'),
            ('user_training_programme_data', 'user_id'),
            ('user_workout_mapping', 'user_id'),
            ('weekly_health_app_data', 'user_id'),
            ('weekly_internal_data', 'user_id'),
            ('weekly_summarised_health_file_data', 'user_id'),
            ('weekly_wearables_data', 'user_id'),
            ('weight', 'user_id'),
            ('workout_history', 'user_id'),
            ('workout_ranking_point', 'user_id')
    ) AS t(table_name, column_name)
    LOOP
        BEGIN
            -- Check for the specific table/column that should be UPDATED to NULL instead of DELETED
            -- Now includes both 'subscription.free_extension_given_by' AND 'app_build_history.user_id'
            IF (rec.table_name = 'subscription' AND rec.column_name = 'free_extension_given_by') OR
               (rec.table_name = 'app_build_history' AND rec.column_name = 'user_id') THEN

                delete_sql := format(
                    'UPDATE %I SET %I = NULL WHERE %I = $1;',
                    rec.table_name, rec.column_name, rec.column_name
                );
            ELSE
                -- Original logic: DELETE the rows
                delete_sql := format(
                    'DELETE FROM %I WHERE %I = $1;',
                    rec.table_name, rec.column_name
                );
            END IF;

            EXECUTE delete_sql USING p_user_id;

        EXCEPTION
            WHEN undefined_table OR undefined_column THEN
                RAISE NOTICE 'Skipping % (missing table or column)', rec.table_name;
            WHEN others THEN
                RAISE NOTICE 'Error processing %: %', rec.table_name, SQLERRM;
        END;
    END LOOP;

END;
$$ LANGUAGE plpgsql;