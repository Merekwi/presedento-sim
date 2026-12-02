-- Presidential Simulator: keep a stable Nettle profile identity separate from Telegram.
-- owner_user_id is TEXT; existing Telegram-based values are migrated to "ng:<user id>"
-- transactionally on the next login after the accounts are linked.
ALTER TABLE public.game_users
  ALTER COLUMN telegram_id DROP NOT NULL;

ALTER TABLE public.game_users
  ADD COLUMN IF NOT EXISTS nettle_user_id BIGINT;

CREATE UNIQUE INDEX IF NOT EXISTS game_users_nettle_user_id_key
  ON public.game_users(nettle_user_id)
  WHERE nettle_user_id IS NOT NULL;

ALTER TABLE public.telegram_login_codes
  ADD COLUMN IF NOT EXISTS nettle_user_id BIGINT;
