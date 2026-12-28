-- Idempotent migration to add the `aborted` flag to all operational log tables.
-- 0 = operation completed normally; 1 = operation was aborted/interrupted (e.g. shutdown or error).

ALTER TABLE `balling_log`
  ADD COLUMN IF NOT EXISTS `aborted` tinyint(1) NOT NULL DEFAULT 0;

ALTER TABLE `feed_log`
  ADD COLUMN IF NOT EXISTS `aborted` tinyint(1) NOT NULL DEFAULT 0;

ALTER TABLE `refill_log`
  ADD COLUMN IF NOT EXISTS `aborted` tinyint(1) NOT NULL DEFAULT 0;
