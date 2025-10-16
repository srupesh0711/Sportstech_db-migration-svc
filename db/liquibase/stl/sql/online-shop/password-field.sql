ALTER TABLE "public"."os_user" ALTER COLUMN "password" DROP NOT NULL;
ALTER TABLE "public"."os_order" ADD COLUMN "discount_info" TEXT DEFAULT NULL;