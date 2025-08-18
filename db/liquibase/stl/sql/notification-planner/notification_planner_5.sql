CREATE TABLE "np_test_target_audience" (
    "id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    "name" varchar NULL,
    "email" varchar NULL,
    "user_id" BIGINT NULL
);

ALTER TABLE "np_test_target_audience" ADD FOREIGN KEY ("user_id") REFERENCES "users" ("id") ON DELETE CASCADE;
