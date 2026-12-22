# DiveBubble

Platform for dive trips — organized by dive centers or by local divers. A joined trip is its
own chat ("Bubble") for coordinating the dive, transport, and logistics. "Trip" is the plain
noun used while browsing/creating; "Bubble" is what a trip becomes once you've joined it (chat
+ transport) — a deliberate two-tier naming split, not an inconsistency to unify.

Monetization: free at launch, no pricing UI yet (see Deferred).

## Git Rules

- Final branch: **`develop`**
- New work on a feature branch off `develop`; merge locally into `develop` (no PR), then push
  `develop`.
- Commit messages: short (e.g. "Added design system"), no multi-paragraph bodies.
- Code comments: one line max.

## Stack

| Layer | Tech |
|---|---|
| App (mobile + web) | Flutter — single codebase, `app/` |
| Admin (dive centers, web-only) | Flutter, `admin/` — separate project, no shared code with `app/` yet |
| Backend | Go + PostgreSQL, `backend/` |
| Chat | REST for persistence; realtime via self-hosted **Centrifugo v5** |
| Public site | Next.js (App Router) + TypeScript + Tailwind, `public/` |
| Deploy | Backend: DigitalOcean droplet, Docker Compose, shared nginx (`api.divebubble.io`). Admin + public: Vercel (`admin.divebubble.io`, `divebubble.io`) |

## Repo structure

```
app/        # Flutter app — Dive Log/Profile bottom nav (Bubbles and Explore hidden, code kept)
admin/      # Flutter web admin panel for dive centers
backend/    # Go API — trips, chat, transport, auth, push (Postgres-backed)
public/     # Next.js marketing site
```

## Build & Development

### Backend (`backend/`)

```bash
make dev              # go run .
make dev-build         # compile to ./bin/app
make dev-run           # build + run in background, logs to ./bin/app.log
make dev-stop
make compose-up        # postgres + migrate + centrifugo (docker compose)
make migrate-up         # apply migrations (requires golang-migrate CLI)
```

Local server: `http://localhost:8080`. Requires `.env` (copy `.env.example`) — `DATABASE_URL`
at minimum; everything else optional with dev-safe defaults.

**Production deploy**: SSH to the droplet, `git pull`, then
`docker compose -f docker-compose.prod.yml --env-file .env up -d --build`. `.env` on the
droplet holds every prod secret (`${VAR:?...}` in `docker-compose.prod.yml` fails loudly if
one's missing). See `backend/SECRETS_ROTATION.md` (gitignored) if rotating credentials.

### App / Admin (`app/`, `admin/`)

```bash
flutter run                                                  # local dev, defaults to localhost:8080
flutter run --dart-define=API_BASE_URL=http://<lan-ip>:8080  # physical device on same Wi-Fi
dart run build_runner build --delete-conflicting-outputs      # after editing @freezed/fromJson models
```

A `--release` build (App Store archive, or admin's Vercel build) defaults to the real
production API instead of localhost — see `_apiBaseUrl`/`_centrifugoWsUrl` in `main.dart`
(`kReleaseMode`-gated). Generated `*.freezed.dart`/`*.g.dart` files are committed, not
gitignored.

### Public site (`public/`)

```bash
npm run dev     # localhost:3000, fully static, no backend dependency
```

## Backend packages (`backend/internal/`)

| Package | Responsibility |
|---|---|
| `server` | HTTP router, handlers, `withAuth`/`optionalAuth` bearer middleware |
| `auth` | Google/Apple/email sign-in, JWT access tokens, refresh-session rotation |
| `account` | Account deletion (anonymize) — see Implemented |
| `trip` | Trip CRUD, join/leave/cancel, organizer/access checks (incl. dive-center staff) |
| `message` | Chat messages |
| `transport` | Transport offers (offer_ride / share_rental) |
| `profile` | Self-reported diver profile fields |
| `certification` | Specialty certifications |
| `gear` | Gear locker |
| `divecenter` | Dive centers + membership (owner/staff) |
| `realtime` | Centrifugo publisher + connection-token issuer |
| `push` | FCM push notifications |
| `upload` | Image storage (local disk dev, DigitalOcean Spaces prod) |
| `waitlist` | Public-site "notify me" signups |

## App layers (`app/lib/`, mirrored in `admin/lib/`)

MVVM: `domain/entities/` → `data/models/` (freezed + json_serializable) → `data/mappers/` →
`data/services/` (HTTP, `Authorization: Bearer` via injected token provider) →
`data/repositories/` → `ui/features/*/view_models/` (ChangeNotifier) + `ui/features/*/views/`.
DI is manual, wired in `main.dart`. Follows the `flutter-mvvm-architecture` skill.

## Design system (`app/lib/ui/core/theme/`)

Material 3, tokens transcribed from Figma (`app_colors.dart`, `app_gradients.dart`,
`semantic_colors.dart`, `app_text_theme.dart` → assembled in `app_theme.dart`). Fraunces
(serif, display/headline) + Inter (grotesk, body/label). Light and dark themes follow the
phone's setting; dark tokens (`AppColorsDark`) come from the dive log mockups. Use
`Theme.of(context).colorScheme` in widgets, not `AppColors` directly.

## Implemented

- **Auth**: Google, Apple (incl. token revocation on account deletion — App Store Guideline
  5.1.1(v)), and passwordless email (OTP in `app/`, magic link in `admin/`) — all three link
  onto one account when they share an email. JWT access + rotating refresh sessions. Welcome
  email on first-ever sign-in, any provider.
- **Account deletion**: anonymizes the user (not a hard delete — other participants keep
  seeing "Deleted user" in shared history), cancels their individual trips, hard-deletes
  private data (specialties, gear, dive-center memberships, sessions).
- **Discovery**: Explore list, search/create/join quick actions, trip cards.
- **Trip lifecycle**: create (individual + business), edit, join, leave, cancel; multi-photo
  gallery (add/remove, no reorder yet).
- **Bubbles**: per-trip chat (Centrifugo realtime, clustering, unread badges, read state),
  transport offers (join, one-booking-per-trip, dissolve alerts), read-only mode on cancelled
  trips, per-user Archive (long-press or swipe, Telegram-style pull-to-reveal folder, excluded
  from list/push/red-dot).
- **Profile**: overview, certifications (level + specialties), gear locker, photo uploads,
  public profile view / diver ID card.
- **Notifications**: in-app unread/mention badges, @mention-the-dive-center (staff push
  gating), push notifications (new message, trip cancelled/changed, transport events).
- **Dive centers**: entity + membership (owner/staff), business trip creation, staff
  management (add by exact email, remove), booking-code flow (dive centers aren't joined
  directly — a code proves an external booking), dive-center card for divers.
- **Admin panel** (`admin/`): shell (Trips/Users/Bubbles/Company), Google Sign-In (web-specific
  flow), realtime Bubbles with Chat/Transport tabs, company profile editing.
- **Public site** (`public/`): individual + business landing pages, FAQ, privacy/terms
  (externally drafted, GDPR-aware), waitlist signup.
- **Deploy**: backend on a DigitalOcean droplet (Docker Compose, shared nginx), admin + public
  on Vercel, migrations run automatically on deploy.
- **Growth**: private trips (`is_private` + booking-code gate), invite links (Universal/App
  Links, `divebubble.io/join/{code}`, `GET /invite/{code}` preview), Share-to-DiveBubble (iOS
  Share Extension + Android intent-filters → Bubble picker → pre-staged composer).
- **Share expenses**: 4th Bubble tab — equal/shares/exact splits, simplified net balances +
  settle-up (mirrors Splitwise's own approach), transaction date picker, plain ¤ units (no
  real-currency handling yet).
- **Dive Log**: personal log on Profile (deck teaser → full list), independent of the
  self-reported dive count (summed together for the profile's "Dives" stat, never
  reconciled) — manual entries or import from UDDF, CSV (DiveBubble's own template), or a
  Diving Log 6 SQLite export; interactive depth/temperature charts with drag-to-inspect;
  country + site fields; multi-select (long-press/tap-icon) with swipe or bulk delete.
  One photo, gas and buddy names per dive. Offline-first: `DiveLogRepository` saves to the
  phone (`LocalStore`) and syncs later; the app picks the dive id, so resending is safe.
- **Shearwater over Bluetooth**: `app/packages/dive_computer` (unmodified libdivecomputer, LGPL 2.1,
  a C bridge and `universal_ble`). The bridge reads the computer's dive list itself (libdivecomputer's internal
  Shearwater calls, the library stays unmodified), the diver ticks dives, then only those are read. Completes entries
  typed in by hand and never stores the same dive twice (`computer_dive_id`, or a start within 3 min, or within
  20 min with matching length and depth from another computer: `SameDive` on the server, `isSameDive` in the app). `lib/testing.dart` there has
  a fake Peregrine with generated dives; never commit anyone's real dive data, this repo is public.
  Samples keep CNS, GF99, ppO2 and N2 load only as the computer wrote them. `chart_version` (`currentChartVersion` in
  the app, `CurrentChartVersion` on the server) says what a chart keeps: a Bluetooth chart below it can be read again
  from the dive list ("Update chart"), and a file import replaces a stored chart of the same recording that has fewer
  values. Bump both when a chart keeps more.
- **Dive originals**: what a dive was read from is kept privately in Spaces (`dive_originals`, `dive_log_entries.original_id`,
  `upload.Vault`; locally `backend/originals/`): an imported file once per diver (by SHA-256), shared by its dives, and a
  computer's bytes per dive (`PUT /divelog/{id}/original?format=shearwater&model=N`, queued on the phone like photos).
  An original goes with its last dive and with the account. Files can be parsed again on the server, computer bytes on
  the phone (`parseDive`), when the app learns to keep more.
- **What's new**: a sheet once per release (`WhatsNewStore.release`) for divers with outdated charts only, with the steps
  they need (load from the computer again, import the file again).
- **Dived together (QR and buddies)**: a dive's QR is `divebubble.io/d/{entryId}#{data}` with the dive in
  the fragment, so scanning works offline; entries of one dive share a `group_id` the app makes up.
  Linking a dive (first time only) and a profile QR (`/u/{userId}`) both send a buddy request (`dive_buddies`)
  the other side confirms; tagging a buddy from the list sends a `dive_proposals`
  suggestion they take or decline. `GET /shared-dives/{id}` (no auth, notes left out) feeds the web
  page `public/src/app/d/[id]`.
- **Profile privacy and sharing**: `users.profile_visibility` (buddies | link), `log_visibility` (private |
  buddies, opens a diver's whole log to accepted buddies, notes never) and `link_name` (name on links and web
  pages, defaults to the first name). `GET /public-profiles/{id}` (no auth) feeds `public/src/app/u/[id]`.
  Dive share card (`share_dive_page.dart`): 4:5 PNG over the photo or the depth chart, buddy names off by default.
- **Garmin FIT import**: `internal/divelog/fit.go` (`github.com/muktihari/fit`), also from Garmin Connect's
  "Export Original" ZIP; dive files shared into the app (iOS Share Extension, Android SEND) go to import, not to
  a trip chat. libdivecomputer's LGPL notice is on About → Open source licenses.
- **Guest mode**: the dive log works without an account. A guest's dives live only in `dives-guest` on the
  phone and are never sent; QR, buddies and file import ask to sign in (`ProfileViewModel.ensureAccount`, with a
  reason on the sign-in sheet). On sign-in the next refresh moves them into the account, skipping dives it already
  has (same `computer_dive_id` or start time). "Which computer do you have?" on the load screen posts to
  `POST /computer-requests` (`computer_requests`, guests too) to pick the next Bluetooth computers.
- **Site suggestions**: country comes first; `GET /dive-places` (no auth) lists countries, or with `?country=` the
  sites in one, only those logged by at least 2 divers so nobody's private spot leaks.
- **Live refresh**: the server publishes to Centrifugo's user-limited `diver:#{userId}` channel when a buddy links,
  suggests or answers, and the app reloads the log (`RootShell._watchDiver`).
- **Strings**: every new string goes into all seven ARB files (en, ru, es, de, da, sv, fr); the dive log
  strings were translated on 2026-12-18.

## Deferred

- In-extension destination picker for Share-to-DiveBubble (Slack/Telegram-style, no app
  hand-off) — see ROADMAP.md's idea backlog
- Drag-to-reorder trip photos
- Per-Bubble mute, notification category toggles
- Realtime for transport offers (currently reload-on-tab-switch)
- Recurring-trip data model
- Commission/markup on top of `price_minor`
- Dive-center ownership transfer / archive
- Last-message preview in Bubbles inbox
- Android emulator base URL (`10.0.2.2`) — untested, not yet needed
