# Contributing

## Branches

- `main` is the delivered version. It must always build and pass the tests;
  nobody commits a feature directly on it.
- Work happens on a branch made from `main`, one per feature or phase:
  - `V2/phase1` … `V2/phase4` for the phases of version 2,
  - `feat/<topic>` for a feature, `fix/<topic>` for a bug,
    `docs/<topic>` for documentation only.
- A branch comes back to `main` through a pull request, read by the other
  member before it is merged. The CI (analysis, app tests, integration test
  and API tests) must be green.
- A change that turns out wrong is undone with `git revert`, never by
  rewriting `main`'s history. A round that was tried and withdrawn stays
  on its branch (for example `V2/improvements`).

## Commit messages

New commits follow [Conventional Commits](https://www.conventionalcommits.org/):

```
<type>(<scope>): <what the commit does, in the imperative>
```

| Type | For |
|---|---|
| `feat` | a new feature for the learner |
| `fix` | a bug fix |
| `test` | tests only |
| `docs` | documentation only |
| `ci` | the CI workflow |
| `build` | Gradle, signing, dependencies |
| `refactor` | code changed without changing behaviour |
| `chore` | anything else (tooling, assets) |

Scopes in use: `app`, `api`, `content`, `sync`, `auth`, `ui`, `l10n`.

Examples:

```
feat(app): offer a 10-minute daily session
fix(auth): show Google set-up errors reported as a cancellation
test(app): add an integration test of the first-launch journey
docs(api): document the endpoints and their errors
```

The first commits of the project predate this rule and use plain sentences.

## Before opening a pull request

```sh
dart format lib test integration_test
flutter analyze
flutter test
flutter test integration_test/app_test.dart -d flutter-tester
cd backend && .venv/bin/pytest   # when the API changed
```

- Keep `pubspec.yaml` tidy: add a dependency only with a reason, and say it
  in the pull request.
- Interface text goes in `lib/l10n/app_en.arb` (and `app_fr.arb`), never in
  the code.
- No secret in the repository: keys, `key.properties`, keystores and
  `google-services.json` stay out of Git (see `.gitignore`).
