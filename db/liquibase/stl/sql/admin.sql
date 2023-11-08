with account_t as (
 insert into account(account_type,created_date) values ('INDIVIDUAL',CURRENT_TIMESTAMP) returning id
), users_t as(
insert into users(name,account_id,email,password,created_date) select 'SUPER_ADMIN',id,'tech@sportstech.de','$2a$10$jKmhEkriDNDuIuWP9SuPReGEUlelZI7o7eaOKKR6q14e50gNvsVvu',CURRENT_TIMESTAMP from account_t returning id), 
customer_t as ( insert into customer(news_letter,created_date) values(FALSE,CURRENT_TIMESTAMP) returning id
), cms_user_t as (insert into cms_user(created_date) values(CURRENT_TIMESTAMP) returning id)
insert into user_persona(user_detail,customer,cms_user) select id,(select id from customer_t),(select id from cms_user_t) from users_t;