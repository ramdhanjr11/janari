# Workflow

Every change starts from an issue and reaches users through `development` and then `main`.

## Branches

| Branch | Purpose | Merges from |
|---|---|---|
| `main` | Main branch. Always releasable; every release is tagged here | `development`, `hotfix/*` |
| `development` | Work on all issues; source of SIT builds | `feat/*`, `fix/*`, `docs/*`, `chore/*` |
| `feat/12-qada-tracker` | One issue; number and short name | Created from `development` |
| `hotfix/31-wrong-imsak` | Urgent production fix | Created from `main` |

Nobody pushes directly to `main` or `development`.

## From issue to merge

1. Pick an issue from the current [milestone](https://github.com/ramdhanjr11/janari/milestones) and assign it to yourself.
2. Create a branch from `development`: `git switch -c feat/12-qada-tracker origin/development`.
3. Commit in small steps using [Conventional Commits](https://www.conventionalcommits.org): `feat(qada): record repaid days`.
4. Run `sh tool/check.sh`. The `pre-push` hook also runs it before each push.
5. Open a pull request to `development` and fill in the template. Draft pull requests are welcome.
6. After review, squash and merge, then delete the branch.
7. Close the issue by hand. GitHub closes issues automatically only when a pull request reaches `main`, the default branch.

## Local quality gate

There is no CI, so the author runs the checks and confirms the result in the pull request. The reviewer checks out the branch and runs `sh tool/check.sh` again before merging. See [local checks](code-guidelines.md#local-checks) for the setup.

## Definition of done

- The acceptance criteria of the issue are met on every platform it names.
- Tests cover the new behavior and `sh tool/check.sh` passes.
- The [code](code-guidelines.md), [design](design-guidelines.md), and [security](security.md) rules are followed.
- Text exists in Indonesian and English.
- Documentation is updated in both languages when behavior or rules change.

## Review

- Review within two working days. Comment on the code, not the person.
- Mark optional remarks with `nit:`.
- Fiqh, tajwid, or Quran text changes also need confirmation from a competent teacher, with the source written in the pull request.

## Releases

1. When a milestone is finished, test the SIT build on real phones.
2. Update the version in `pubspec.yaml` using [semantic versioning](https://semver.org).
3. Open a pull request from `development` to `main` and list the issues it contains.
4. Merge with a merge commit, not a squash, so both branches share history.
5. Tag `main`, for example `v0.1.0`, build production from that tag, and publish release notes.

For a hotfix, merge the branch into `main`, tag it, and then merge `main` back into `development`.

## Labels

| Group | Labels |
|---|---|
| Type | `feature`, `bug`, `docs`, `chore`, `research` |
| Area | `area: foundation`, `area: ramadan`, `area: recitation`, `area: murajaah`, `area: tajwid`, `area: design` |
| Platform | `android`, `ios` |
| Status | `needs decision`, `blocked` |
