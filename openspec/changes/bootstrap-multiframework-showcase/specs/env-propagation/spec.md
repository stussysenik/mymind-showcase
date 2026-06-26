# Env Propagation

## ADDED Requirements

### Requirement: Canonical secret set propagated per framework
The showcase SHALL define one canonical set of secrets and propagate them to each
variant using that framework's correct environment conventions and public
prefixes, without committing secret values to git.

#### Scenario: Secrets mapped to each framework's conventions
- **WHEN** env files are generated for a variant
- **THEN** Supabase URL/anon/service-role, `ZHIPU_API_KEY`/`ZHIPU_API_BASE`, and
  Pinecone keys are written with correct prefixes:
  - Next.js: `NEXT_PUBLIC_SUPABASE_URL`, server-only `ZHIPU_API_KEY`
  - Nuxt: `NUXT_PUBLIC_SUPABASE_URL` / runtimeConfig `ZHIPU_API_KEY`
  - Redwood (Vite): `VITE_SUPABASE_URL` / server `ZHIPU_API_KEY`
  - Laravel: `SUPABASE_URL`, `ZHIPU_API_KEY` consumed via `config/services.php`

#### Scenario: Secrets never committed
- **WHEN** a variant's env is created
- **THEN** the real `.env`/`.env.local` is git-ignored
- **AND** a committed `.env.example` documents every key with placeholder values

### Requirement: Single source of truth for the data model
All variants SHALL use one identical Postgres schema.

#### Scenario: Schema copied verbatim
- **WHEN** a variant is bootstrapped
- **THEN** `supabase/schema.sql` is copied from the Next.js canonical into the
  variant unchanged
- **AND** the coordinator can verify the copies are byte-identical via checksum
