-- =============================================================================
-- SvS Studios Unified Cloud Progress Schema (Supabase / PostgreSQL)
-- Supports: Habibi (app_id = 'habibi'), Praterig (app_id = 'praterig'), & future SvS apps
-- Cost: $0/month on Supabase Free Tier (up to 50,000 Monthly Active Users)
-- =============================================================================
-- Quick 3-Minute Setup for SvS Studios:
--   1. Create a free project at https://supabase.com
--   2. Open SQL Editor -> New Query -> Paste & Run this file.
--   3. (Optional) In Authentication -> Providers -> enable Email (and Google OAuth if desired).
--   4. Copy your Project URL (https://xxxx.supabase.co) and anon public key from
--      Project Settings -> API, and paste them into Habibi's Cloud Sync Setup
--      (or into SVS_DEFAULT_SUPABASE_URL / SVS_DEFAULT_SUPABASE_ANON_KEY in index.html).
-- =============================================================================

create table if not exists public.svs_learner_progress (
    user_id         uuid not null references auth.users(id) on delete cascade,
    app_id          text not null default 'habibi',
    learner_email   text,
    xp              integer not null default 0,
    units_done      integer not null default 0,
    progress_json   jsonb not null default '{}'::jsonb,
    updated_at      timestamptz not null default now(),
    primary key (user_id, app_id)
);

-- Enable Row-Level Security so each learner can ONLY read/write their own progress
alter table public.svs_learner_progress enable row level security;

drop policy if exists "Learners read own progress" on public.svs_learner_progress;
create policy "Learners read own progress"
    on public.svs_learner_progress
    for select
    using (auth.uid() = user_id);

drop policy if exists "Learners upsert own progress" on public.svs_learner_progress;
create policy "Learners upsert own progress"
    on public.svs_learner_progress
    for insert
    with check (auth.uid() = user_id);

drop policy if exists "Learners update own progress" on public.svs_learner_progress;
create policy "Learners update own progress"
    on public.svs_learner_progress
    for update
    using (auth.uid() = user_id)
    with check (auth.uid() = user_id);
