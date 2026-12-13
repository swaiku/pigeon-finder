## v1.0.0 (13-12-2026)

### ♻️ Refactoring

- Map Supabase errors to failures in one place

The five repositories each copied the mapping and had drifted: four of
them reported any error, a parsing bug included, as being offline. Only a
lost connection is now a NetworkFailure. ([cbc887a](https://github.com/swaiku/pigeon-finder/commit/cbc887ad8df590f19822b0c6442dea303a670d52))
- Validate the sign-up inputs in the cubit, from rules in the domain

The pseudo, email and code rules lived in the pages, and the pseudo length
was written twice next to the database constraint. ([306f339](https://github.com/swaiku/pigeon-finder/commit/306f339eb3533e25e4a820357cdc24386f9267dc))
- Name the sizes left as raw numbers in the views

Uses the AppSpacing tokens or a named constant instead. The email page gap
above the button goes from 22 to the 24 px token, and the delete-account
buttons use AppColors.danger like the other error texts. ([323346e](https://github.com/swaiku/pigeon-finder/commit/323346e066370a2db1bd29e8b0a81e290d39443d))

### ✨ Features

- Speed up the map and ranking loads, name the ranking city after the latest post

The map and ranking start from a recent or coarse position instead of
waiting up to 5 s for a GPS fix, the ranking no longer waits for the
position outside the country scope, and photos are cached on disk.
The city tab of the ranking now names the city of the user's latest post,
where the server centers it, instead of the current GPS city. ([d5b5f7c](https://github.com/swaiku/pigeon-finder/commit/d5b5f7c385e6967e701743223bb029a18831ec07))
- Let users delete their account from the profile

The delete-account function existed but nothing called it: the stores and
the GDPR require deleting the account from inside the app. Signing out
also goes through the ProfileCubit now instead of the page reaching for
the repository. ([65beb25](https://github.com/swaiku/pigeon-finder/commit/65beb25284b52dfefcdbb1e050e0cc76b0a19a9a))
- Read the telemetry queue and the models without blocking the UI

The queue, up to 2000 events, was read and rewritten synchronously on each
analysis, and the models (several MB) when the camera opened. ([ded24c7](https://github.com/swaiku/pigeon-finder/commit/ded24c7059c39b41e5dcd395533714ca8f6a8000))

### 🐛 Bug Fixes

- Grant service_role its table rights so dataset-sync and delete-account work (#63) ([b507b38](https://github.com/swaiku/pigeon-finder/commit/b507b3865a1a172f026c1967de5a17b162d190bf))

### 👷 CI

- Run the database tests in CI ([d3f89ad](https://github.com/swaiku/pigeon-finder/commit/d3f89ad0a2127d8ab93c287cbc7e88321568c11f))
- Bump supabase/setup-cli from 1 to 3 in the actions group

Bumps the actions group with 1 update: [supabase/setup-cli](https://github.com/supabase/setup-cli).


Updates `supabase/setup-cli` from 1 to 3
- [Release notes](https://github.com/supabase/setup-cli/releases)
- [Commits](https://github.com/supabase/setup-cli/compare/v1...v3)

---
updated-dependencies:
- dependency-name: supabase/setup-cli
  dependency-version: '3'
  dependency-type: direct:production
  update-type: version-update:semver-major
  dependency-group: actions
...

Signed-off-by: dependabot[bot] <support@github.com> ([0aa8ac8](https://github.com/swaiku/pigeon-finder/commit/0aa8ac8d324915b7d17cee446c42629c585ce0f4))

### 📝 Documentation

- Add the project report and the requirements spec in Typst (#64)

* 📝 Add the project report and the requirements spec in Typst

* 📝 Rework the report around design and process, add mockups, diagrams and planning

* :memo: small changes + add my AI usage

---------

Co-authored-by: Swaiku <prin.jeremy@protonmail.ch> ([3779908](https://github.com/swaiku/pigeon-finder/commit/377990897f775cdf198a5009b3db92e00d2808eb))

### 📦 Build & Dependencies

- Bump org.jetbrains.kotlin.android (#67)

Bumps the gradle group in /android with 1 update: [org.jetbrains.kotlin.android](https://github.com/JetBrains/kotlin).


Updates `org.jetbrains.kotlin.android` from 2.4.21 to 2.5.0
- [Release notes](https://github.com/JetBrains/kotlin/releases)
- [Changelog](https://github.com/JetBrains/kotlin/blob/master/ChangeLog.md)
- [Commits](https://github.com/JetBrains/kotlin/compare/v2.4.21...v2.5.0)

---
updated-dependencies:
- dependency-name: org.jetbrains.kotlin.android
  dependency-version: 2.5.0
  dependency-type: direct:production
  update-type: version-update:semver-minor
  dependency-group: gradle
...

Signed-off-by: dependabot[bot] <support@github.com>
Co-authored-by: dependabot[bot] <49699333+dependabot[bot]@users.noreply.github.com> ([e2e9ecb](https://github.com/swaiku/pigeon-finder/commit/e2e9ecb7114ae55e94ff0fffa4ba35c635b2e966))
- Bump the pub-minor-patch group with 9 updates (#68)

Bumps the pub-minor-patch group with 9 updates:

| Package | From | To |
| --- | --- | --- |
| [bloc_concurrency](https://github.com/felangel/bloc/tree/master/packages) | `0.3.1` | `0.3.2` |
| [bloc_test](https://github.com/felangel/bloc/tree/master/packages) | `10.0.1` | `10.0.2` |
| [flutter_bloc](https://github.com/felangel/bloc/tree/master/packages) | `9.1.2` | `9.1.3` |
| [flutter_litert](https://github.com/google-ai-edge/flutter_litert) | `4.2.0` | `4.3.0` |
| [flutter_map](https://github.com/fleaflet/flutter_map) | `8.3.2` | `8.4.0` |
| [geocoding](https://github.com/baseflow/flutter-geocoding) | `5.0.1` | `5.1.0` |
| [geolocator](https://github.com/baseflow/flutter-geolocator) | `14.1.2` | `14.2.0` |
| [go_router](https://github.com/flutter/packages/tree/main/packages) | `18.1.5` | `18.2.0` |
| [material_ui](https://github.com/flutter/packages/tree/main/packages) | `1.12.0` | `1.13.0` |


Updates `bloc_concurrency` from 0.3.1 to 0.3.2
- [Release notes](https://github.com/felangel/bloc/releases)
- [Commits](https://github.com/felangel/bloc/commits/bloc_concurrency-v0.3.2/packages)

Updates `bloc_test` from 10.0.1 to 10.0.2
- [Release notes](https://github.com/felangel/bloc/releases)
- [Commits](https://github.com/felangel/bloc/commits/bloc_test-v10.0.2/packages)

Updates `flutter_bloc` from 9.1.2 to 9.1.3
- [Release notes](https://github.com/felangel/bloc/releases)
- [Commits](https://github.com/felangel/bloc/commits/flutter_bloc-v9.1.3/packages)

Updates `flutter_litert` from 4.2.0 to 4.3.0
- [Release notes](https://github.com/google-ai-edge/flutter_litert/releases)
- [Changelog](https://github.com/google-ai-edge/flutter_litert/blob/main/CHANGELOG.md)
- [Commits](https://github.com/google-ai-edge/flutter_litert/commits/v4.3.0)

Updates `flutter_map` from 8.3.2 to 8.4.0
- [Release notes](https://github.com/fleaflet/flutter_map/releases)
- [Changelog](https://github.com/fleaflet/flutter_map/blob/master/CHANGELOG.md)
- [Commits](https://github.com/fleaflet/flutter_map/compare/v8.3.2...v8.4.0)

Updates `geocoding` from 5.0.1 to 5.1.0
- [Commits](https://github.com/baseflow/flutter-geocoding/compare/geocoding_v5.0.1...geocoding_v5.1.0)

Updates `geolocator` from 14.1.2 to 14.2.0
- [Commits](https://github.com/baseflow/flutter-geolocator/compare/geolocator_v14.1.2...geolocator_v14.2.0)

Updates `go_router` from 18.1.5 to 18.2.0
- [Release notes](https://github.com/flutter/packages/releases)
- [Commits](https://github.com/flutter/packages/commits/go_router-v18.2.0/packages)

Updates `material_ui` from 1.12.0 to 1.13.0
- [Release notes](https://github.com/flutter/packages/releases)
- [Commits](https://github.com/flutter/packages/commits/material_ui-v1.13.0/packages)

---
updated-dependencies:
- dependency-name: bloc_concurrency
  dependency-version: 0.3.2
  dependency-type: direct:production
  update-type: version-update:semver-patch
  dependency-group: pub-minor-patch
- dependency-name: bloc_test
  dependency-version: 10.0.2
  dependency-type: direct:production
  update-type: version-update:semver-patch
  dependency-group: pub-minor-patch
- dependency-name: flutter_bloc
  dependency-version: 9.1.3
  dependency-type: direct:production
  update-type: version-update:semver-patch
  dependency-group: pub-minor-patch
- dependency-name: flutter_litert
  dependency-version: 4.3.0
  dependency-type: direct:production
  update-type: version-update:semver-minor
  dependency-group: pub-minor-patch
- dependency-name: flutter_map
  dependency-version: 8.4.0
  dependency-type: direct:production
  update-type: version-update:semver-minor
  dependency-group: pub-minor-patch
- dependency-name: geocoding
  dependency-version: 5.1.0
  dependency-type: direct:production
  update-type: version-update:semver-minor
  dependency-group: pub-minor-patch
- dependency-name: geolocator
  dependency-version: 14.2.0
  dependency-type: direct:production
  update-type: version-update:semver-minor
  dependency-group: pub-minor-patch
- dependency-name: go_router
  dependency-version: 18.2.0
  dependency-type: direct:production
  update-type: version-update:semver-minor
  dependency-group: pub-minor-patch
- dependency-name: material_ui
  dependency-version: 1.13.0
  dependency-type: direct:production
  update-type: version-update:semver-minor
  dependency-group: pub-minor-patch
...

Signed-off-by: dependabot[bot] <support@github.com>
Co-authored-by: dependabot[bot] <49699333+dependabot[bot]@users.noreply.github.com> ([06eae50](https://github.com/swaiku/pigeon-finder/commit/06eae507b27c0d7bb72b60f595af5317236fd3b4))

### 🔀 Other

- Serialize a user's posts so the hourly limit cannot be raced

Parallel inserts all counted the same posts and all passed the limit.
Adds pgTAP tests for the rules guarding the data and the leaderboard:
own folder only, no self-like, hidden at the 3rd report, hourly limit. ([01e9597](https://github.com/swaiku/pigeon-finder/commit/01e9597de8dc15c8e893b93b43bc63bace22ff1b))
- Remove the unused MapPostModel and four unused dependencies

MapPostModel was only read by its own test and its keys did not even match
the database rows. The fake posts repository moves to the tests, its only
users. Drops cupertino_icons, json_annotation, json_serializable and
build_runner. ([b7aa1e1](https://github.com/swaiku/pigeon-finder/commit/b7aa1e13b8dea750c67c9093509e3c4c98c89d50))
- Pin flutter_map to 8.3.2 (#70)

flutter_map 8.4.0 (from #68) adds Marker.useDimensionsInMeters, which
flutter_map_marker_cluster 8.2.2 does not implement, so the app no longer
compiled. Pinned exactly so Dependabot cannot bump it back. ([a85563b](https://github.com/swaiku/pigeon-finder/commit/a85563b3ed969585594428c4269ea385a09bc270))

## v0.6.0 (07-12-2026)

### ✨ Features

- Save coos and reports from the post detail

Coos show at once and roll back when the server rejects them; reports
feed the 3-report moderation trigger. Own and expired posts no longer
offer actions the RLS policies refuse. ([b8bc13d](https://github.com/swaiku/pigeon-finder/commit/b8bc13d911e29d2c4b9207b397a2f39f12263737))
- Add sign-out and show the real score in the map header

The profile cubit now lives above the tabs so the map header reads the
user's my_score and initial instead of placeholders. ([e717387](https://github.com/swaiku/pigeon-finder/commit/e717387b54fd1f45f8d2522d2d9ffbf15f6171cf))
- Send piaf telemetry and the not-a-pigeon feedback

Each analysis queues a telemetry event; tapping a box marks a bird as not
a pigeon and takes it out of the count. Publishing sends one feedback
event per bird: other for the marked ones, the prediction otherwise, so
the monitoring sees agreement too. Events follow piaf/contracts 1.0.0,
wait in a queue on disk while offline and go to pigeon-api in batches
with the shared app key (PIAF_API_KEY). ([8005220](https://github.com/swaiku/pigeon-finder/commit/8005220351db5422bdcb11a35167800fe649a12a))

### 📝 Documentation

- Tick the finished MVP items and document release signing ([0a08a99](https://github.com/swaiku/pigeon-finder/commit/0a08a99cb0d0a725704953939b6d88bbf500ccf0))

### 📦 Build & Dependencies

- Bump the gradle group in /android with 2 updates (#55)

Bumps the gradle group in /android with 2 updates: com.android.application and [gradle-wrapper](https://github.com/gradle/gradle).


Updates `com.android.application` from 9.5.1 to 9.5.3

Updates `gradle-wrapper` from 9.9.1 to 9.9.2
- [Release notes](https://github.com/gradle/gradle/releases)
- [Commits](https://github.com/gradle/gradle/compare/v9.9.1...v9.9.2)

---
updated-dependencies:
- dependency-name: com.android.application
  dependency-version: 9.5.3
  dependency-type: direct:production
  update-type: version-update:semver-patch
  dependency-group: gradle
- dependency-name: gradle-wrapper
  dependency-version: 9.9.2
  dependency-type: direct:production
  update-type: version-update:semver-patch
  dependency-group: gradle
...

Signed-off-by: dependabot[bot] <support@github.com>
Co-authored-by: dependabot[bot] <49699333+dependabot[bot]@users.noreply.github.com> ([5f9ddfa](https://github.com/swaiku/pigeon-finder/commit/5f9ddfae7a01351722db811d6e0c0d86c3a01b6d))
- Bump gradle-wrapper in /android in the gradle group (#56)

Bumps the gradle group in /android with 1 update: [gradle-wrapper](https://github.com/gradle/gradle).


Updates `gradle-wrapper` from 9.9.2 to 9.9.3
- [Release notes](https://github.com/gradle/gradle/releases)
- [Commits](https://github.com/gradle/gradle/compare/v9.9.2...v9.9.3)

---
updated-dependencies:
- dependency-name: gradle-wrapper
  dependency-version: 9.9.3
  dependency-type: direct:production
  update-type: version-update:semver-patch
  dependency-group: gradle
...

Signed-off-by: dependabot[bot] <support@github.com>
Co-authored-by: dependabot[bot] <49699333+dependabot[bot]@users.noreply.github.com> ([8fe63b3](https://github.com/swaiku/pigeon-finder/commit/8fe63b34abd12b87ecb2404bd892623945b85baf))
- Bump the pub-minor-patch group with 5 updates (#57)

Bumps the pub-minor-patch group with 5 updates:

| Package | From | To |
| --- | --- | --- |
| [bloc_concurrency](https://github.com/felangel/bloc/tree/master/packages) | `0.3.0` | `0.3.1` |
| [bloc_test](https://github.com/felangel/bloc/tree/master/packages) | `10.0.0` | `10.0.1` |
| [flutter_bloc](https://github.com/felangel/bloc/tree/master/packages) | `9.1.1` | `9.1.2` |
| [go_router](https://github.com/flutter/packages/tree/main/packages) | `18.1.4` | `18.1.5` |
| [material_ui](https://github.com/flutter/packages/tree/main/packages) | `1.11.1` | `1.12.0` |


Updates `bloc_concurrency` from 0.3.0 to 0.3.1
- [Release notes](https://github.com/felangel/bloc/releases)
- [Commits](https://github.com/felangel/bloc/commits/bloc_concurrency-v0.3.1/packages)

Updates `bloc_test` from 10.0.0 to 10.0.1
- [Release notes](https://github.com/felangel/bloc/releases)
- [Commits](https://github.com/felangel/bloc/commits/bloc_test-v10.0.1/packages)

Updates `flutter_bloc` from 9.1.1 to 9.1.2
- [Release notes](https://github.com/felangel/bloc/releases)
- [Commits](https://github.com/felangel/bloc/commits/flutter_bloc-v9.1.2/packages)

Updates `go_router` from 18.1.4 to 18.1.5
- [Release notes](https://github.com/flutter/packages/releases)
- [Commits](https://github.com/flutter/packages/commits/go_router-v18.1.5/packages)

Updates `material_ui` from 1.11.1 to 1.12.0
- [Release notes](https://github.com/flutter/packages/releases)
- [Commits](https://github.com/flutter/packages/commits/material_ui-v1.12.0/packages)

---
updated-dependencies:
- dependency-name: bloc_concurrency
  dependency-version: 0.3.1
  dependency-type: direct:production
  update-type: version-update:semver-patch
  dependency-group: pub-minor-patch
- dependency-name: bloc_test
  dependency-version: 10.0.1
  dependency-type: direct:production
  update-type: version-update:semver-patch
  dependency-group: pub-minor-patch
- dependency-name: flutter_bloc
  dependency-version: 9.1.2
  dependency-type: direct:production
  update-type: version-update:semver-patch
  dependency-group: pub-minor-patch
- dependency-name: go_router
  dependency-version: 18.1.5
  dependency-type: direct:production
  update-type: version-update:semver-patch
  dependency-group: pub-minor-patch
- dependency-name: material_ui
  dependency-version: 1.12.0
  dependency-type: direct:production
  update-type: version-update:semver-minor
  dependency-group: pub-minor-patch
...

Signed-off-by: dependabot[bot] <support@github.com>
Co-authored-by: dependabot[bot] <49699333+dependabot[bot]@users.noreply.github.com> ([3700043](https://github.com/swaiku/pigeon-finder/commit/370004393ec420dadea70464b4c08263bd20aa5d))

## v0.5.0 (24-11-2026)

### ♻️ Refactoring

- Rank by distance and ISO country code instead of place names

Place names come from each phone's geocoder and change with its language
("Genève" / "Geneva"), so posts of the same city did not match.

- leaderboard RPC: 2 km / 20 km radius around the user, ISO country code,
  or world; falls back on the user's latest post without a position
- posts.country_code, filled from the geocoder's isoCountryCode
- scopes Quartier / ville / pays / Monde, names only as labels ([0f09b75](https://github.com/swaiku/pigeon-finder/commit/0f09b7569cfdda9ecf1806a67848bac2cf201b88))

### ✨ Features

- Count and name the pigeons of a photo on the device

Detector and classifier of piaf release 0.1.0 with LiteRT, GPU first and
CPU when it cannot compile, in one worker isolate loaded at start. The
pipeline is predict_photo.py step by step: letterbox bit-exact with
OpenCV INTER_LINEAR, crop bit-exact with Pillow bicubic, NMS in the app.
Same birds as predict_photo.py on pigeon1 (3) and pigeon2 (27), on the
host CPU and on the phone's GPU. ([22feee7](https://github.com/swaiku/pigeon-finder/commit/22feee72016851af7b31714c344d33d92a135a66))
- Show the count and species before publishing

The review step analyses the photo: boxes and species per bird, uncertain
birds in amber, no-pigeon and error states, as Penpot screens 16 to 18.
The post carries the count, capped at the 10 of posts.pigeon_count. ([87c2fa2](https://github.com/swaiku/pigeon-finder/commit/87c2fa2b8b288a05a852832a933d891df4484215))
- Download the piaf models from pigeon-api

At start the app asks GET /models/latest with its version and the
installed one, downloads a newer release, checks each size and SHA-256,
then swaps it in atomically and keeps the previous one. Offline or on an
API error it keeps the installed release; the bundled one is only a
fallback. The API base URL comes from PIAF_API_URL. ([f5ad1a2](https://github.com/swaiku/pigeon-finder/commit/f5ad1a20dfee698872209c53ba0a506eea8f3082))
- Add the ranking page backed by a Supabase leaderboard

- leaderboard RPC: same score as my_score(), by city, country or world,
  top 50 plus the caller's row and the gap to the player ahead
- ranking feature: data/domain layers, RankingCubit, page from the
  Penpot "14 · Classement" board (podium, list, pinned "You" row) ([16d45c1](https://github.com/swaiku/pigeon-finder/commit/16d45c1dd6beb5ff11e3b18e4fff25197c0474cd))
- profile page ([feab09a](https://github.com/swaiku/pigeon-finder/commit/feab09ac80a6d31f57df7e27af48fafd15f61659))

### 👷 CI

- Pass PIAF_API_URL to the app builds ([13b7bb2](https://github.com/swaiku/pigeon-finder/commit/13b7bb2662e52b3afb750f4035add09747458713))

### 💄 UI & Style

- Show the model release under the count, small ([8af8f31](https://github.com/swaiku/pigeon-finder/commit/8af8f3176bec7f8b01e9ba85040a4825a622bcae))
- Show only the model release, as v0.1.0 ([2e57aa4](https://github.com/swaiku/pigeon-finder/commit/2e57aa4cbf81b3bc30e751e298917016817022ca))
- Align camera viewfinder with Penpot design ([18a149d](https://github.com/swaiku/pigeon-finder/commit/18a149dc17a3d17c37f450581deeb71a0c30192d))

### 📦 Build & Dependencies

- Bump gradle-wrapper in /android in the gradle group (#47)

Bumps the gradle group in /android with 1 update: [gradle-wrapper](https://github.com/gradle/gradle).


Updates `gradle-wrapper` from 9.9.0 to 9.9.1
- [Release notes](https://github.com/gradle/gradle/releases)
- [Commits](https://github.com/gradle/gradle/compare/v9.9.0...v9.9.1)

---
updated-dependencies:
- dependency-name: gradle-wrapper
  dependency-version: 9.9.1
  dependency-type: direct:production
  update-type: version-update:semver-patch
  dependency-group: gradle
...

Signed-off-by: dependabot[bot] <support@github.com>
Co-authored-by: dependabot[bot] <49699333+dependabot[bot]@users.noreply.github.com> ([5714e81](https://github.com/swaiku/pigeon-finder/commit/5714e81ce68753e37248af24c164a50081683c72))
- Bump material_ui (#48)

Bumps the pub-minor-patch group with 1 update: [material_ui](https://github.com/flutter/packages/tree/main/packages).


Updates `material_ui` from 1.11.0 to 1.11.1
- [Release notes](https://github.com/flutter/packages/releases)
- [Commits](https://github.com/flutter/packages/commits/material_ui-v1.11.1/packages)

---
updated-dependencies:
- dependency-name: material_ui
  dependency-version: 1.11.1
  dependency-type: direct:production
  update-type: version-update:semver-patch
  dependency-group: pub-minor-patch
...

Signed-off-by: dependabot[bot] <support@github.com>
Co-authored-by: dependabot[bot] <49699333+dependabot[bot]@users.noreply.github.com> ([c5a1fc2](https://github.com/swaiku/pigeon-finder/commit/c5a1fc2d7e6eebfc74030e23796629bc7a17aec2))

### 🔀 Other

- Run the piaf models with flutter_litert, fetched from DVC ([2d8a716](https://github.com/swaiku/pigeon-finder/commit/2d8a7168a8c9ec6578ea093d2e9bda308c05019c))
- Center the leaderboard on the caller's latest post

The leaderboard RPC took any lat/lng, so a user could sweep a grid of
points and find where another player had posted, past the 24 h the map
shows. The nearby and city scopes now always use the caller's latest
post, and the app no longer sends its position. ([8004b60](https://github.com/swaiku/pigeon-finder/commit/8004b603e0e796724a046d0c4c8e6fed1920dab7))
- Remove camera flip button from viewfinder ([f2d03aa](https://github.com/swaiku/pigeon-finder/commit/f2d03aa7317bfcf6bb01e1ea031626cc4b908584))

## v0.4.2 (16-11-2026)

### 🐛 Bug Fixes

- Fix blank login pages in French with material_ui localizations ([c354e10](https://github.com/swaiku/pigeon-finder/commit/c354e10a8d931a5d5bb4c136e31e87eb6108c7ef))

## v0.4.1 (16-11-2026)

### ♻️ Refactoring

- correct formatting ([6ac7a08](https://github.com/swaiku/pigeon-finder/commit/6ac7a083a921d973133d84b327f0cda6fe6ad0cf))

### ✨ Features

- Add the Pigeondex and show post descriptions ([76c9301](https://github.com/swaiku/pigeon-finder/commit/76c9301e5a6df43d98a254fd4b2482c070572ac6))

### 🐛 Bug Fixes

- Fix ambiguous material imports in pigeondex ([3d7927b](https://github.com/swaiku/pigeon-finder/commit/3d7927baa85b4c7ebf9efc49dd0b1a2055bec4f9))

### 👷 CI

- pinned flutter version ([49b3b6c](https://github.com/swaiku/pigeon-finder/commit/49b3b6c1acfaa6408f4944b0ab18d02be73fa81a))

### 📦 Build & Dependencies

- Bump the gradle group across 1 directory with 2 updates (#34)

Bumps the gradle group with 2 updates in the /android directory: com.android.application and [gradle-wrapper](https://github.com/gradle/gradle).


Updates `com.android.application` from 9.5.0 to 9.5.1

Updates `gradle-wrapper` from 9.8.2 to 9.9.0
- [Release notes](https://github.com/gradle/gradle/releases)
- [Commits](https://github.com/gradle/gradle/compare/v9.8.2...v9.9.0)

---
updated-dependencies:
- dependency-name: com.android.application
  dependency-version: 9.5.1
  dependency-type: direct:production
  update-type: version-update:semver-patch
  dependency-group: gradle
- dependency-name: gradle-wrapper
  dependency-version: 9.9.0
  dependency-type: direct:production
  update-type: version-update:semver-minor
  dependency-group: gradle
...

Signed-off-by: dependabot[bot] <support@github.com>
Co-authored-by: dependabot[bot] <49699333+dependabot[bot]@users.noreply.github.com> ([58dff47](https://github.com/swaiku/pigeon-finder/commit/58dff477bbb61f0846f065da5c1ef4b974f101c4))
- Bump the pub-minor-patch group across 1 directory with 4 updates (#35)

Bumps the pub-minor-patch group with 4 updates in the / directory: [build_runner](https://github.com/dart-lang/build), [camera](https://github.com/flutter/packages/tree/main/packages/camera), [geocoding](https://github.com/baseflow/flutter-geocoding) and [go_router](https://github.com/flutter/packages/tree/main/packages).


Updates `build_runner` from 2.16.1 to 2.17.1
- [Release notes](https://github.com/dart-lang/build/releases)
- [Commits](https://github.com/dart-lang/build/compare/build_runner-v2.16.1...build_runner-v2.17.1)

Updates `camera` from 0.12.1 to 0.12.2
- [Release notes](https://github.com/flutter/packages/releases)
- [Commits](https://github.com/flutter/packages/commits/camera-v0.12.2/packages/camera)

Updates `geocoding` from 5.0.0 to 5.0.1
- [Commits](https://github.com/baseflow/flutter-geocoding/compare/geocoding_v5.0.0...geocoding_v5.0.1)

Updates `go_router` from 18.1.0 to 18.1.4
- [Release notes](https://github.com/flutter/packages/releases)
- [Commits](https://github.com/flutter/packages/commits/go_router-v18.1.4/packages)

---
updated-dependencies:
- dependency-name: build_runner
  dependency-version: 2.17.1
  dependency-type: direct:production
  update-type: version-update:semver-minor
  dependency-group: pub-minor-patch
- dependency-name: camera
  dependency-version: 0.12.2
  dependency-type: direct:production
  update-type: version-update:semver-patch
  dependency-group: pub-minor-patch
- dependency-name: geocoding
  dependency-version: 5.0.1
  dependency-type: direct:production
  update-type: version-update:semver-patch
  dependency-group: pub-minor-patch
- dependency-name: go_router
  dependency-version: 18.1.4
  dependency-type: direct:production
  update-type: version-update:semver-patch
  dependency-group: pub-minor-patch
...

Signed-off-by: dependabot[bot] <support@github.com>
Co-authored-by: dependabot[bot] <49699333+dependabot[bot]@users.noreply.github.com> ([d1bb428](https://github.com/swaiku/pigeon-finder/commit/d1bb428aff995905cdb3e83df4973af41dc27226))
- Upgrade to Flutter 3.50.0 and migrate to material_ui ([fda1248](https://github.com/swaiku/pigeon-finder/commit/fda12482b200666f9bd796af5d2f211592af35d9))

### 🔧 Configuration

- Unset git env vars in flutter pre-push hooks ([b5cd599](https://github.com/swaiku/pigeon-finder/commit/b5cd59982e2ceb63b2f06f3826472092adbda841))

## v0.4.0 (16-11-2026)

### ♻️ Refactoring

- correct formatting ([6ac7a08](https://github.com/swaiku/pigeon-finder/commit/6ac7a083a921d973133d84b327f0cda6fe6ad0cf))

### ✨ Features

- Add the Pigeondex and show post descriptions ([76c9301](https://github.com/swaiku/pigeon-finder/commit/76c9301e5a6df43d98a254fd4b2482c070572ac6))

### 👷 CI

- pinned flutter version ([49b3b6c](https://github.com/swaiku/pigeon-finder/commit/49b3b6c1acfaa6408f4944b0ab18d02be73fa81a))

### 📦 Build & Dependencies

- Bump the gradle group across 1 directory with 2 updates (#34)

Bumps the gradle group with 2 updates in the /android directory: com.android.application and [gradle-wrapper](https://github.com/gradle/gradle).


Updates `com.android.application` from 9.5.0 to 9.5.1

Updates `gradle-wrapper` from 9.8.2 to 9.9.0
- [Release notes](https://github.com/gradle/gradle/releases)
- [Commits](https://github.com/gradle/gradle/compare/v9.8.2...v9.9.0)

---
updated-dependencies:
- dependency-name: com.android.application
  dependency-version: 9.5.1
  dependency-type: direct:production
  update-type: version-update:semver-patch
  dependency-group: gradle
- dependency-name: gradle-wrapper
  dependency-version: 9.9.0
  dependency-type: direct:production
  update-type: version-update:semver-minor
  dependency-group: gradle
...

Signed-off-by: dependabot[bot] <support@github.com>
Co-authored-by: dependabot[bot] <49699333+dependabot[bot]@users.noreply.github.com> ([58dff47](https://github.com/swaiku/pigeon-finder/commit/58dff477bbb61f0846f065da5c1ef4b974f101c4))
- Bump the pub-minor-patch group across 1 directory with 4 updates (#35)

Bumps the pub-minor-patch group with 4 updates in the / directory: [build_runner](https://github.com/dart-lang/build), [camera](https://github.com/flutter/packages/tree/main/packages/camera), [geocoding](https://github.com/baseflow/flutter-geocoding) and [go_router](https://github.com/flutter/packages/tree/main/packages).


Updates `build_runner` from 2.16.1 to 2.17.1
- [Release notes](https://github.com/dart-lang/build/releases)
- [Commits](https://github.com/dart-lang/build/compare/build_runner-v2.16.1...build_runner-v2.17.1)

Updates `camera` from 0.12.1 to 0.12.2
- [Release notes](https://github.com/flutter/packages/releases)
- [Commits](https://github.com/flutter/packages/commits/camera-v0.12.2/packages/camera)

Updates `geocoding` from 5.0.0 to 5.0.1
- [Commits](https://github.com/baseflow/flutter-geocoding/compare/geocoding_v5.0.0...geocoding_v5.0.1)

Updates `go_router` from 18.1.0 to 18.1.4
- [Release notes](https://github.com/flutter/packages/releases)
- [Commits](https://github.com/flutter/packages/commits/go_router-v18.1.4/packages)

---
updated-dependencies:
- dependency-name: build_runner
  dependency-version: 2.17.1
  dependency-type: direct:production
  update-type: version-update:semver-minor
  dependency-group: pub-minor-patch
- dependency-name: camera
  dependency-version: 0.12.2
  dependency-type: direct:production
  update-type: version-update:semver-patch
  dependency-group: pub-minor-patch
- dependency-name: geocoding
  dependency-version: 5.0.1
  dependency-type: direct:production
  update-type: version-update:semver-patch
  dependency-group: pub-minor-patch
- dependency-name: go_router
  dependency-version: 18.1.4
  dependency-type: direct:production
  update-type: version-update:semver-patch
  dependency-group: pub-minor-patch
...

Signed-off-by: dependabot[bot] <support@github.com>
Co-authored-by: dependabot[bot] <49699333+dependabot[bot]@users.noreply.github.com> ([d1bb428](https://github.com/swaiku/pigeon-finder/commit/d1bb428aff995905cdb3e83df4973af41dc27226))
- Upgrade to Flutter 3.50.0 and migrate to material_ui ([fda1248](https://github.com/swaiku/pigeon-finder/commit/fda12482b200666f9bd796af5d2f211592af35d9))

## v0.3.2 (04-11-2026)

### 🐛 Bug Fixes

- Fix release builds hanging at startup

shared_preferences_android 2.5.0 calls Kotlin methods through JNI by name, and R8 renamed them in release builds: Supabase.initialize failed with NoSuchMethodError and the app never got past the splash screen. 2.5.2 ships the R8 keep rules; bump to 2.5.4. ([5e91ce7](https://github.com/swaiku/pigeon-finder/commit/5e91ce7f723662780a8d38808b2f0a4f1d0d781a))

## v0.3.1 (04-11-2026)

### 👷 CI

- Sign release APKs with a stable key

Release APKs were signed with the CI runner's debug key, which is new on every run, so Android refused to install a release over the previous one. The release workflow now writes the key from the repo secrets and fails if they are missing; local builds without key.properties keep the debug key. ([a22fa2c](https://github.com/swaiku/pigeon-finder/commit/a22fa2cc63b31608373aefaf62786078b2609868))

## v0.3.0 (04-11-2026)

### ♻️ Refactoring

- format code

CI/CD wasn't happy maybe it will be now ([c929f11](https://github.com/swaiku/pigeon-finder/commit/c929f111f84841c27291fae3dcc13ce4604b8749))

### ✅ Tests

- new test for map ([34ac879](https://github.com/swaiku/pigeon-finder/commit/34ac87938c6c9df6779ab6f504817eb09e4f42d4))

### ✨ Features

- fully working camera that allows posts

The posts get added to the supabase db and storage. Tested with emulator ([21cb1da](https://github.com/swaiku/pigeon-finder/commit/21cb1da489118bc1dd38ab0ac670c2829b3f9ee1))

### 🐛 Bug Fixes

- implement fixes from PR comments ([6aa9a1a](https://github.com/swaiku/pigeon-finder/commit/6aa9a1a3ef78fcc123769dbdc0f89fa8644870c5))

### 👷 CI

- Add a Prepare release workflow and fix the changelog bump

- add a manual "Prepare release" workflow: bumps the version and the
  changelog on develop through an auto-merged PR, then opens the release PR
  develop → main
- prepend only the new section in the bump hook: release tags sit on main's
  merge commits, so regenerating from develop merged past releases into the
  new one (v0.1.0 had already disappeared)
- restore the v0.1.0 section, regenerated from main's history
- allow shell hooks, now required by bump-my-version 1.8 for $BVHOOK_* ([2c70125](https://github.com/swaiku/pigeon-finder/commit/2c70125a9a6beb2786611b1209d28dd133e5d4c6))

### 🔧 Configuration

- Leave merge commits out of the changelog

GitHub may title a merge commit after its PR, gitmoji included, so the PR's commit was listed twice. ([c0f87d6](https://github.com/swaiku/pigeon-finder/commit/c0f87d6c51c93730d7a151d1b4f61d867a486cc4))

## v0.2.0 (02-11-2026)

### ♻️ Refactoring

- Refactor the map feature towards clean architecture and lighter MVVM

- split MapRepository into posts, location and region repositories
- move JSON handling out of the MapPost entity into MapPostModel
- resolve the region name with a single geocoder call
- move the clock, expiry filtering and pigeon count into the bloc
- extract the camera animation, user dot and map controls from the page
- swap the heat map / pins cross-fade for a single zoom threshold ([62f883e](https://github.com/swaiku/pigeon-finder/commit/62f883ec47e2fa9cb292ba9687b6ab10a72bc51c))
- Use Dart primary constructors for widgets, entities and events

- declare fields once in the class header instead of three times
- convert widgets, pages, failures, bloc events, MapPost, MapPostModel and
  the repository implementations
- keep MapBloc, MapState and the data sources with initializers as they are ([b2fc018](https://github.com/swaiku/pigeon-finder/commit/b2fc0182bae5ed0ec7a54e54e8acd7756b781240))

### ✨ Features

- supabase setup done ([1999679](https://github.com/swaiku/pigeon-finder/commit/1999679f8b5f13ea4a905e4bc28ce54755550680))
- Add explicit location permission request ([098bf89](https://github.com/swaiku/pigeon-finder/commit/098bf89eb4dbd4232bd463777756f816ec223224))
- Add passwordless sign-up and login flow ([1d0e6f8](https://github.com/swaiku/pigeon-finder/commit/1d0e6f815242dfb297dbe8121406d097f0095e58))

### 👷 CI

- Skip the duplicate APK build on release PRs ([75ba5c6](https://github.com/swaiku/pigeon-finder/commit/75ba5c6d6585e03a8565f5f57f0b0ce2b0348210))

### 📦 Build & Dependencies

- Bump gradle-wrapper in /android in the gradle group (#11)

Bumps the gradle group in /android with 1 update: [gradle-wrapper](https://github.com/gradle/gradle).


Updates `gradle-wrapper` from 9.8.1 to 9.8.2
- [Release notes](https://github.com/gradle/gradle/releases)
- [Commits](https://github.com/gradle/gradle/compare/v9.8.1...v9.8.2)

---
updated-dependencies:
- dependency-name: gradle-wrapper
  dependency-version: 9.8.2
  dependency-type: direct:production
  update-type: version-update:semver-patch
  dependency-group: gradle
...

Signed-off-by: dependabot[bot] <support@github.com>
Co-authored-by: dependabot[bot] <49699333+dependabot[bot]@users.noreply.github.com> ([20434ec](https://github.com/swaiku/pigeon-finder/commit/20434ece1d73081ef07b45dd765dba751b4cf1b3))
- Bump com.android.application in /android in the gradle group (#15)

Bumps the gradle group in /android with 1 update: com.android.application.


Updates `com.android.application` from 9.4.1 to 9.5.0

---
updated-dependencies:
- dependency-name: com.android.application
  dependency-version: 9.5.0
  dependency-type: direct:production
  update-type: version-update:semver-minor
  dependency-group: gradle
...

Signed-off-by: dependabot[bot] <support@github.com>
Co-authored-by: dependabot[bot] <49699333+dependabot[bot]@users.noreply.github.com> ([de60c02](https://github.com/swaiku/pigeon-finder/commit/de60c026969cc77e5df18f9ddc56b3ccbf56b347))
- Bump json_serializable (#16)

Bumps the pub-minor-patch group with 1 update: [json_serializable](https://github.com/google/json_serializable.dart).


Updates `json_serializable` from 6.15.0 to 6.15.2
- [Release notes](https://github.com/google/json_serializable.dart/releases)
- [Commits](https://github.com/google/json_serializable.dart/compare/json_serializable-v6.15.0...json_serializable-v6.15.2)

---
updated-dependencies:
- dependency-name: json_serializable
  dependency-version: 6.15.2
  dependency-type: direct:production
  update-type: version-update:semver-patch
  dependency-group: pub-minor-patch
...

Signed-off-by: dependabot[bot] <support@github.com>
Co-authored-by: dependabot[bot] <49699333+dependabot[bot]@users.noreply.github.com> ([2021734](https://github.com/swaiku/pigeon-finder/commit/20217349d346ffc75b345acee126b0e79e7aabe0))

### 🔀 Other

- Ignore AI agent files and document the ViewModel convention

- ignore .agents/, .claude/, .cursor/, .gemini/, .codex/, skills-lock.json,
  AGENTS.md, CLAUDE.md and GEMINI.md
- explain in the README when to use a Cubit and when to use a Bloc ([2923bf0](https://github.com/swaiku/pigeon-finder/commit/2923bf074e38bee19f89739ff9b845ed47a333e3))
- Merge develop into refactor/primary-constructors ([3c07852](https://github.com/swaiku/pigeon-finder/commit/3c07852b564fed647e71cf5b19f63fe75252c151))
- Harden Supabase signup, post photos, avatars and account deletion

- Generate a username when the signup one is missing, invalid or taken
- Restrict post photo_path to the author's own storage folder
- Allow only the user's own visible post photos as avatar
- Delete the account before its photos in delete-account ([9b190d6](https://github.com/swaiku/pigeon-finder/commit/9b190d6a34aa72c94ff7a9fc1fbf1f6b758b5ecd))
- Add Supabase migration files

Feat/supabase ([8df3bc1](https://github.com/swaiku/pigeon-finder/commit/8df3bc1ce59e5178f95693a6219afe0bddd083d8))
- Grant authenticated users base table access ([a9bf8d1](https://github.com/swaiku/pigeon-finder/commit/a9bf8d1008bfb15b3300e751fa05ea60b15d1419))
- Add MJML login code email template with logo ([50add2a](https://github.com/swaiku/pigeon-finder/commit/50add2a918fb006baa3587e7c38f0bf03be95bc0))
- Merge pull request #18 from swaiku/feat/auth-onboarding

✨ Add passwordless sign-up and login flow ([c5610b7](https://github.com/swaiku/pigeon-finder/commit/c5610b78da2208d4add32c009d79db885f15354f))

### 🔧 Configuration

- Fix changelog end of file before the bump commit ([f6fa97b](https://github.com/swaiku/pigeon-finder/commit/f6fa97bb4fd2c990cbb2097303b64c6eb542343d))
- Load Supabase credentials from a local .env file ([0a04475](https://github.com/swaiku/pigeon-finder/commit/0a044753ee4e4d5eec4a11fd1512734a9b1d304d))

## v0.1.0 (21-10-2026)

### ♻️ Refactoring

- Replace magic numbers with theme tokens and named constants ([1ca21f4](https://github.com/swaiku/pigeon-finder/commit/1ca21f4726aeb604456a8ff27337b720b9527a7a))

### ✨ Features

- Add routing to the app to test it ([5bb7cda](https://github.com/swaiku/pigeon-finder/commit/5bb7cdaad3d0967fe2262442360d93752bc862df))
- Add map domain: posts, region levels, repository contract ([06a05b8](https://github.com/swaiku/pigeon-finder/commit/06a05b8123ec0b6e7749183874f54aca5f1a23fe))
- Add location and region data sources with a fake repository ([d90a0b8](https://github.com/swaiku/pigeon-finder/commit/d90a0b8bad5142d1bc74fd9523ece7a83be943a1))
- Add MapBloc with region lookup and live user position ([946f847](https://github.com/swaiku/pigeon-finder/commit/946f847fc5cf9aabce665db28f4bee056f3e9c94))
- Add map widgets: header, buttons, post card, pin, OSM tiles ([1f393a5](https://github.com/swaiku/pigeon-finder/commit/1f393a5fbac9468efd9578eda40fe0f25abe8c1f))
- Cluster pins and show a heat map when zoomed out ([654447f](https://github.com/swaiku/pigeon-finder/commit/654447f7f1ea07f0a71814a5ad6d36140bcae123))
- Wire up the map page ([47f5b19](https://github.com/swaiku/pigeon-finder/commit/47f5b19779b4f3c02da092416d26d3be07958d3b))
- Add animated post detail sheet with report popup ([39ae922](https://github.com/swaiku/pigeon-finder/commit/39ae922697a4d8e9de66cc76ada4008e7276e667))
- Show the post photo in map pins and the detail sheet ([2e628d1](https://github.com/swaiku/pigeon-finder/commit/2e628d118b34738e60e8af5310e2e4f4d1696e0c))
- Count pigeons in the visible map area in the header ([676dd5c](https://github.com/swaiku/pigeon-finder/commit/676dd5c073310c0363c348989550f8db29725417))

### 👷 CI

- add build of the apk with the develop branch ([9eb3456](https://github.com/swaiku/pigeon-finder/commit/9eb34566eeffed17bde3ebbdf4d52428ec4de10c))
- Bump actions/upload-artifact

Bumps the actions group with 1 update in the / directory: [actions/upload-artifact](https://github.com/actions/upload-artifact).


Updates `actions/upload-artifact` from 6 to 7
- [Release notes](https://github.com/actions/upload-artifact/releases)
- [Commits](https://github.com/actions/upload-artifact/compare/v6...v7)

---
updated-dependencies:
- dependency-name: actions/upload-artifact
  dependency-version: '7'
  dependency-type: direct:production
  update-type: version-update:semver-major
  dependency-group: actions
...

Signed-off-by: dependabot[bot] <support@github.com> ([ddfeb50](https://github.com/swaiku/pigeon-finder/commit/ddfeb50dd7e1940e552fd48011b31bb49602f11f))

### 💄 UI & Style

- Make the user location dot red ([2c63cef](https://github.com/swaiku/pigeon-finder/commit/2c63cef67be862e0f13661fdb72bc30027f34090))

### 📝 Documentation

- Complete README with project description and features ([014fc21](https://github.com/swaiku/pigeon-finder/commit/014fc21351949f511d26669990d6e7b5fc01530b))
- Complete README with project description and features ([754f8ee](https://github.com/swaiku/pigeon-finder/commit/754f8ee66f96b53197f788d8e0f07ee0f9157b98))

### 📦 Build & Dependencies

- Add map dependencies and location permission ([960264b](https://github.com/swaiku/pigeon-finder/commit/960264bc0bec74f2ba81483570d9ef6ec60c1e44))
- Bump supabase_flutter (#7)

Bumps the pub-minor-patch group with 1 update: [supabase_flutter](https://github.com/supabase/supabase-flutter/tree/main/packages).


Updates `supabase_flutter` from 2.18.0 to 2.18.3
- [Release notes](https://github.com/supabase/supabase-flutter/releases)
- [Changelog](https://github.com/supabase/supabase-flutter/blob/supabase_flutter-v2.18.3/CHANGELOG.md)
- [Commits](https://github.com/supabase/supabase-flutter/commits/supabase_flutter-v2.18.3/packages)

---
updated-dependencies:
- dependency-name: supabase_flutter
  dependency-version: 2.18.3
  dependency-type: direct:production
  update-type: version-update:semver-patch
  dependency-group: pub-minor-patch
...

Signed-off-by: dependabot[bot] <support@github.com>
Co-authored-by: dependabot[bot] <49699333+dependabot[bot]@users.noreply.github.com> ([30ce0c8](https://github.com/swaiku/pigeon-finder/commit/30ce0c8a5ddfd056e7b37fafdea337333126c9ca))
- Bump the gradle group in /android with 2 updates (#8)

Bumps the gradle group in /android with 2 updates: [org.jetbrains.kotlin.android](https://github.com/JetBrains/kotlin) and [gradle-wrapper](https://github.com/gradle/gradle).


Updates `org.jetbrains.kotlin.android` from 2.4.20 to 2.4.21
- [Release notes](https://github.com/JetBrains/kotlin/releases)
- [Changelog](https://github.com/JetBrains/kotlin/blob/master/ChangeLog.md)
- [Commits](https://github.com/JetBrains/kotlin/compare/v2.4.20...v2.4.21)

Updates `gradle-wrapper` from 9.8.0 to 9.8.1
- [Release notes](https://github.com/gradle/gradle/releases)
- [Commits](https://github.com/gradle/gradle/compare/v9.8.0...v9.8.1)

---
updated-dependencies:
- dependency-name: org.jetbrains.kotlin.android
  dependency-version: 2.4.21
  dependency-type: direct:production
  update-type: version-update:semver-patch
  dependency-group: gradle
- dependency-name: gradle-wrapper
  dependency-version: 9.8.1
  dependency-type: direct:production
  update-type: version-update:semver-patch
  dependency-group: gradle
...

Signed-off-by: dependabot[bot] <support@github.com>
Co-authored-by: dependabot[bot] <49699333+dependabot[bot]@users.noreply.github.com> ([b12310d](https://github.com/swaiku/pigeon-finder/commit/b12310db99de34608579ec79c46db6de5fefd997))

### 🔀 Other

- Add map translations ([c43cf39](https://github.com/swaiku/pigeon-finder/commit/c43cf39756612a75febe6f9963109471311124b8))
- Merge branch 'develop' into feat/map

# Conflicts:
#	pubspec.lock ([248436f](https://github.com/swaiku/pigeon-finder/commit/248436f93fd95cb55359475d733cf686cf8fac98))
- Tighten analyzer rules and fix unhandled futures ([8602655](https://github.com/swaiku/pigeon-finder/commit/8602655dbb7f4c63ec2302c8f02cb9946ee1ba57))

### 🔧 Configuration

- Regenerate pubspec.lock ([eb7d367](https://github.com/swaiku/pigeon-finder/commit/eb7d367da0bc0617f66ce6916c4182a4dd6eb793))

## v0.0.1 (09-10-2026)

### ♻️ Refactoring

- Add extensions and structure the project with MVVM and Clean Architecture principles ([c204002](https://github.com/swaiku/pigeon-finder/commit/c2040028ef6432c74a19f8e2fab4b8e5215ef469))
- run dart format ([05b5953](https://github.com/swaiku/pigeon-finder/commit/05b59538b19550cc82c4446d77202d0a12473a1c))

### ✅ Tests

- Fix widget test to match the debug home page ([070f76f](https://github.com/swaiku/pigeon-finder/commit/070f76f907ba990a37174a83f6426dbfaa452e17))

### 🎉 Initial

- Initial commit ([f8cfef0](https://github.com/swaiku/pigeon-finder/commit/f8cfef00e6ace21cd27440b580f1ddd0fbf03abe))

### 👷 CI

- Add CI, release workflow, dependabot and pre-commit ([6b93c54](https://github.com/swaiku/pigeon-finder/commit/6b93c544a98fe251237acb1c6eb4a1d859d7048d))
- Bump the actions group across 1 directory with 7 updates

Bumps the actions group with 7 updates in the / directory:

| Package | From | To |
| --- | --- | --- |
| [actions/checkout](https://github.com/actions/checkout) | `6` | `7` |
| [actions/upload-artifact](https://github.com/actions/upload-artifact) | `4` | `6` |
| [actions/setup-java](https://github.com/actions/setup-java) | `4` | `6` |
| [dependabot/fetch-metadata](https://github.com/dependabot/fetch-metadata) | `2` | `3` |
| [actions/dependency-review-action](https://github.com/actions/dependency-review-action) | `4` | `5` |
| [astral-sh/setup-uv](https://github.com/astral-sh/setup-uv) | `5` | `7` |
| [softprops/action-gh-release](https://github.com/softprops/action-gh-release) | `2` | `3` |



Updates `actions/checkout` from 6 to 7
- [Release notes](https://github.com/actions/checkout/releases)
- [Changelog](https://github.com/actions/checkout/blob/main/CHANGELOG.md)
- [Commits](https://github.com/actions/checkout/compare/v6...v7)

Updates `actions/upload-artifact` from 4 to 6
- [Release notes](https://github.com/actions/upload-artifact/releases)
- [Commits](https://github.com/actions/upload-artifact/compare/v4...v6)

Updates `actions/setup-java` from 4 to 6
- [Release notes](https://github.com/actions/setup-java/releases)
- [Commits](https://github.com/actions/setup-java/compare/v4...v6)

Updates `dependabot/fetch-metadata` from 2 to 3
- [Release notes](https://github.com/dependabot/fetch-metadata/releases)
- [Commits](https://github.com/dependabot/fetch-metadata/compare/v2...v3)

Updates `actions/dependency-review-action` from 4 to 5
- [Release notes](https://github.com/actions/dependency-review-action/releases)
- [Commits](https://github.com/actions/dependency-review-action/compare/v4...v5)

Updates `astral-sh/setup-uv` from 5 to 7
- [Release notes](https://github.com/astral-sh/setup-uv/releases)
- [Commits](https://github.com/astral-sh/setup-uv/compare/v5...v7)

Updates `softprops/action-gh-release` from 2 to 3
- [Release notes](https://github.com/softprops/action-gh-release/releases)
- [Changelog](https://github.com/softprops/action-gh-release/blob/master/CHANGELOG.md)
- [Commits](https://github.com/softprops/action-gh-release/compare/v2...v3)

---
updated-dependencies:
- dependency-name: actions/checkout
  dependency-version: '7'
  dependency-type: direct:production
  update-type: version-update:semver-major
  dependency-group: actions
- dependency-name: actions/dependency-review-action
  dependency-version: '5'
  dependency-type: direct:production
  update-type: version-update:semver-major
  dependency-group: actions
- dependency-name: actions/setup-java
  dependency-version: '6'
  dependency-type: direct:production
  update-type: version-update:semver-major
  dependency-group: actions
- dependency-name: actions/upload-artifact
  dependency-version: '6'
  dependency-type: direct:production
  update-type: version-update:semver-major
  dependency-group: actions
- dependency-name: astral-sh/setup-uv
  dependency-version: '7'
  dependency-type: direct:production
  update-type: version-update:semver-major
  dependency-group: actions
- dependency-name: dependabot/fetch-metadata
  dependency-version: '3'
  dependency-type: direct:production
  update-type: version-update:semver-major
  dependency-group: actions
- dependency-name: softprops/action-gh-release
  dependency-version: '3'
  dependency-type: direct:production
  update-type: version-update:semver-major
  dependency-group: actions
...

Signed-off-by: dependabot[bot] <support@github.com> ([d742ba0](https://github.com/swaiku/pigeon-finder/commit/d742ba0720ce386e4cac597b4187ffa2cf0794bf))
- remove apk build on develop branch ([b72cfb0](https://github.com/swaiku/pigeon-finder/commit/b72cfb0777f57ebdabe40fe80fd2d83dee744f8b))

### 💄 UI & Style

- Add the logo of the app ([201764e](https://github.com/swaiku/pigeon-finder/commit/201764ec0fb31f4aa7175300b3b3de35e890c2cd))
- Add design system theme tokens and base UI components ([3b2d622](https://github.com/swaiku/pigeon-finder/commit/3b2d6222f3021a2cfe040bca98e90f32d366f29a))

### 📝 Documentation

- Add README ([48ed363](https://github.com/swaiku/pigeon-finder/commit/48ed363122420dd04d672e52b2053055531255f5))
- Add CHANGELOG.md ([993236d](https://github.com/swaiku/pigeon-finder/commit/993236d3a52ac1ef3e4dfdfe8e850686f324ccda))

### 📦 Build & Dependencies

- Bump the gradle group in /android with 3 updates (#2)

Bumps the gradle group in /android with 3 updates: com.android.application, [org.jetbrains.kotlin.android](https://github.com/JetBrains/kotlin) and [gradle-wrapper](https://github.com/gradle/gradle).


Updates `com.android.application` from 9.1.0 to 9.4.1

Updates `org.jetbrains.kotlin.android` from 2.4.0 to 2.4.20
- [Release notes](https://github.com/JetBrains/kotlin/releases)
- [Changelog](https://github.com/JetBrains/kotlin/blob/master/ChangeLog.md)
- [Commits](https://github.com/JetBrains/kotlin/compare/v2.4.0...v2.4.20)

Updates `gradle-wrapper` from 9.3.1 to 9.8.0
- [Release notes](https://github.com/gradle/gradle/releases)
- [Commits](https://github.com/gradle/gradle/compare/v9.3.1...v9.8.0)

---
updated-dependencies:
- dependency-name: com.android.application
  dependency-version: 9.4.1
  dependency-type: direct:production
  update-type: version-update:semver-minor
  dependency-group: gradle
- dependency-name: org.jetbrains.kotlin.android
  dependency-version: 2.4.20
  dependency-type: direct:production
  update-type: version-update:semver-patch
  dependency-group: gradle
- dependency-name: gradle-wrapper
  dependency-version: 9.8.0
  dependency-type: direct:production
  update-type: version-update:semver-minor
  dependency-group: gradle
...

Signed-off-by: dependabot[bot] <support@github.com>
Co-authored-by: dependabot[bot] <49699333+dependabot[bot]@users.noreply.github.com> ([99ef445](https://github.com/swaiku/pigeon-finder/commit/99ef445b2de3f59c0d37a524dddbe5f4b7581f55))
- Bump cupertino_icons from 1.0.9 to 2.0.0

Bumps [cupertino_icons](https://github.com/flutter/packages/tree/main/third_party/packages) from 1.0.9 to 2.0.0.
- [Release notes](https://github.com/flutter/packages/releases)
- [Commits](https://github.com/flutter/packages/commits/cupertino_icons-v2.0.0/third_party/packages)

---
updated-dependencies:
- dependency-name: cupertino_icons
  dependency-version: 2.0.0
  dependency-type: direct:production
  update-type: version-update:semver-major
...

Signed-off-by: dependabot[bot] <support@github.com> ([bf464ce](https://github.com/swaiku/pigeon-finder/commit/bf464ce7f2065d52d9d192ce86ced3a74798d7f0))

### 🔀 Other

- remove build report ([689a25e](https://github.com/swaiku/pigeon-finder/commit/689a25ea573efa222266ec7affa93d36e3c05444))
