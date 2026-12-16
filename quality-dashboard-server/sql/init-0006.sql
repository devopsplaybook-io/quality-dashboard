-- Cross-device "login with a code" requests (RFC 8628 shape).
-- Codes and request tokens are stored only as hashes. No foreign key on
-- approvedByUserId: user deletion must neither cascade nor block, and
-- redemption fails closed when the approver no longer exists.
CREATE TABLE IF NOT EXISTS "users_login_codes" (
  "id" TEXT PRIMARY KEY,
  "requestTokenHash" TEXT NOT NULL UNIQUE,
  "codeHash" TEXT NOT NULL,
  "previousCodeHash" TEXT,
  "codeExpiresAt" TEXT NOT NULL,
  "previousCodeExpiresAt" TEXT,
  "status" TEXT NOT NULL,
  "createdAt" TEXT NOT NULL,
  "updatedAt" TEXT NOT NULL,
  "expiresAt" TEXT NOT NULL,
  "approvedAt" TEXT,
  "approvedByUserId" TEXT,
  "consumedAt" TEXT,
  "attempts" INTEGER NOT NULL DEFAULT 0,
  "requestUserAgent" TEXT
);
CREATE UNIQUE INDEX IF NOT EXISTS "users_login_codes_code_hash" ON "users_login_codes" ("codeHash");
CREATE INDEX IF NOT EXISTS "users_login_codes_status_expires" ON "users_login_codes" ("status", "expiresAt");
CREATE INDEX IF NOT EXISTS "users_login_codes_previous_code_hash" ON "users_login_codes" ("previousCodeHash") WHERE "previousCodeHash" IS NOT NULL;
CREATE INDEX IF NOT EXISTS "users_login_codes_created_at" ON "users_login_codes" ("createdAt");
