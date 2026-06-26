# Repo Isolation

## ADDED Requirements

### Requirement: One isolated git repository per variant
Each framework variant SHALL live in its own local directory and git repository
with a `main` branch, and the directory name SHALL match its actual stack.

#### Scenario: Laravel folder renamed to match its stack
- **WHEN** the bootstrap runs
- **THEN** `~/Desktop/redwood-mymind-clone-web` (which contains a Laravel app) is
  renamed to `~/Desktop/laravel-mymind-clone-web`
- **AND** its git history is preserved
- **AND** its `composer.json`/`artisan` remain intact

#### Scenario: A real RedwoodJS variant exists
- **WHEN** the bootstrap runs
- **THEN** `~/Desktop/redwood-mymind-clone-web` contains a genuine RedwoodJS
  (RedwoodSDK) application, not a Laravel app
- **AND** it is a git repository on branch `main`

#### Scenario: Canonical Next.js repo is untouched
- **WHEN** the bootstrap runs
- **THEN** `~/Desktop/mymind-clone-web` keeps its existing remote
  `stussysenik/mymind-clone-web` and its history is not rewritten

### Requirement: Private remote per variant
Each new or renamed variant SHALL have a private GitHub remote under the
`stussysenik` account, and no existing remote history SHALL be force-overwritten.

#### Scenario: New private remotes created
- **WHEN** remotes are provisioned
- **THEN** `nuxt-mymind-clone-web`, `laravel-mymind-clone-web`,
  the Redwood variant, and `mymind-showcase` each have a private GitHub repo set
  as `origin`
- **AND** `main` is pushed to each

#### Scenario: Legacy Laravel remote preserved
- **WHEN** the Laravel variant's origin is repointed to its new private repo
- **THEN** the previous `redwood-mymind-clone-web` remote (deprecated Laravel
  history) is retained as a secondary remote named `legacy` and is not deleted or
  force-pushed
