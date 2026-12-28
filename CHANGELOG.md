# Changelog

All notable changes to asc-swift will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

---

## [0.19.4] - 2026-12-28

### Changed
- **Breaking (library):** `ScreenshotDisplayType` is a string-backed struct, not an enum, so it can hold a device asc doesn't know yet. A `switch` over it needs a `default`; plugins that use it need a rebuild. ([#50](https://github.com/tddworks/asc-cli/pull/50))

### Fixed
- `asc versions check-readiness`, `screenshot-sets list` and `screenshots import` no longer fail on an app with iPhone Duo screenshots; a device asc doesn't know yet shows under Apple's own name, over CLI and REST. → [docs](docs/features/screenshots/README.md) ([#50](https://github.com/tddworks/asc-cli/pull/50))

---

## [0.19.3] - 2026-12-16

### Fixed
- `asc versions check-readiness` no longer reports a version ready while the Shared Location or Dating and Relationships age-rating question is unanswered. → [docs](docs/features/age-rating/README.md) ([#49](https://github.com/tddworks/asc-cli/pull/49))
- `asc asset-placement-groups list` shows size ranges in full (e.g. `1920x1280-3840x2560`), not just the smallest, and which sizes take images or videos (`imageSizes`, `videoSizes`); CLI and REST. → [docs](docs/features/asset-library/README.md) ([#48](https://github.com/tddworks/asc-cli/pull/48))

---

## [0.19.2] - 2026-11-28

### Fixed
- `asc age-rating get` and `update` show and answer the Shared Location and Dating and Relationships questions (`--shared-location`, `--dating-and-relationships`), over CLI and REST. → [docs](docs/features/age-rating/README.md)

---

## [0.19.1] - 2026-11-24

### Added
- `asc iris app-privacy get`, `declare` and `publish` show, replace and publish an app's App Privacy label (Data Not Collected or the data it collects), so a submission is no longer refused over unpublished data usages; over CLI and REST. → [docs](docs/features/app-privacy/README.md) ([#46](https://github.com/tddworks/asc-cli/pull/46))

---

## [0.19.0] - 2026-11-19

### Added
- `asc iris app-compliance list` and `declare` answer an app's App Compliance page (China mainland Security Assessment, AI generated content), No or Yes with its evidence, over CLI and REST. → [docs](docs/features/app-compliance/README.md)

### Changed
- `asc versions submit` and `POST /api/v1/versions/:id/submit` refuse a version that can't be edited (e.g. Ready for Sale) before calling Apple, saying which states can go to review.
- **Breaking (library):** one `ASCKit` module (`import ASCKit`); 7 non-CRUD repositories take role names (`IrisAuthRepository` → `IrisSignIn`, …); `SubmissionRepository.submitVersion` → `AppStoreVersion.submitForReview(to:)`. → [design](docs/features/concept-folders/design.md)

### Fixed
- Command Center's Submit for Review no longer reports success when `versions submit` fails; it says the submission didn't go and points to the command log.

## Older releases

[0.18](docs/changelog/0.18.md) · [0.17](docs/changelog/0.17.md) · [0.16](docs/changelog/0.16.md) · [0.1](docs/changelog/0.1.md)

[Unreleased]: https://github.com/tddworks/asc-cli/compare/v0.19.4...HEAD
[0.19.4]: https://github.com/tddworks/asc-cli/compare/v0.19.3...v0.19.4
[0.19.3]: https://github.com/tddworks/asc-cli/compare/v0.19.2...v0.19.3
[0.19.2]: https://github.com/tddworks/asc-cli/compare/v0.19.1...v0.19.2
[0.19.1]: https://github.com/tddworks/asc-cli/compare/v0.19.0...v0.19.1
[0.19.0]: https://github.com/tddworks/asc-cli/compare/v0.18.9...v0.19.0
