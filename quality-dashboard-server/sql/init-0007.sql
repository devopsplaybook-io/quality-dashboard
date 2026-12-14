-- Rotation-grace lookup index added by @devopsplaybook.io/common-utils 2.17.
-- init-0006.sql already ships it for fresh databases; this file only exists so
-- databases that recorded version 6 before the upgrade reach the same schema.
CREATE INDEX IF NOT EXISTS "users_login_codes_previous_code_hash" ON "users_login_codes" ("previousCodeHash") WHERE "previousCodeHash" IS NOT NULL;
