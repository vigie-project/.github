# Working a ticket: branches, commits, follow-up, parent tickets, checks (agent playbook)

Audience: any agent (or person) who works a GitHub ticket of a Vigie repository. The rules of the code and of the specs live
in the `AGENTS.md` of each repository and in `docs/specs/`; this file says **how** a ticket is worked from start to finish.

Status: **active**. It is the organization-wide workflow, kept in the `.github` repository. Names below (`Vigie roadmap`,
the statuses, the fields) are those of the organization board.

## Tickets and numbers

- A ticket is a **GitHub issue** of one repository of the organization. Its number is the one GitHub gives (`#123`). There is **no custom ticket ID**: GitHub does not link them, so a commit, a PR and a comment cite `#123` (or `owner/repo#123` across repositories) and the PR body says `Closes #123`.
- The **requirement ID** of the spec (`CORE-061`...) is carried by the ticket, not by its number: the project field `Requirement`, the first line of the body, and the tests (`AGENTS.md`, step 3 of the method).
- Tickets are created from the templates of `.github/ISSUE_TEMPLATE/` (the requirement template carries: Requirement ID, acceptance criterion given / when / then, module, priority, size).
- Labels: one `module:<name>` per module, plus `bug`, `spec`, `tests`, `security`, `docs`, `good first issue`.
- Project board `Vigie roadmap`: fields **Status** (Backlog, Specified, Ready, In progress, In review, Done, Dropped), **Priority** (P0 to P3), **Size** (XS to XL), **Requirement**, **Module**, **Level** (MUST, SHOULD, COULD), **Offer** (free, paid).

| Status | Meaning |
| --- | --- |
| **Backlog** | Added to the board, nothing more. Automatic for every new issue or PR. |
| **Specified** | The requirement is written in its spec with an acceptance criterion; the spec of the module is `validée`. |
| **Ready** | Can be picked up: no open question, its dependencies are Done. **Only a ticket in Ready is picked up.** |
| **In progress** | An agent or the author works on it, on its branch. |
| **In review** | The PR is ready and waits for the review and the merge. |
| **Done** | Merged and closed (automatic on merge or close). |
| **Dropped** | Abandoned, with a comment that says why. The requirement is then marked `abandonnée` in its spec. |

An issue closed as "not planned" is moved to **Dropped** by hand: the board workflow would otherwise put it in Done.

## The workflow in ten steps

1. **Pick up the ticket**: it must be in **Ready**. Post a comment "Picked up" with a human readable date and time, read what has to be done. If something is vague or a real choice is open, ask the author (a question or a numbered list), never invent. **Write the answers as a comment on the ticket.** A change of scope the author dictates goes in the body of the ticket.
2. **Start of the dev**: Status **In progress**, branch `<type>/<number>` in its own worktree, PR opened as a **draft**.
3. **Follow-up**: at every step, a short comment on the ticket and the Status up to date (see "Real-time follow-up").
4. **Commits**: see "Commits". Docs and tests only when something has to be updated, added or deleted, and justified.
5. **Before the push**: the checks of "Before any push".
6. **Draft PR to ready**: the PR is filled with the template (every section, real check results, `Closes #N`), set to ready, and the Status goes to **In review**. The author only gets the link.
7. **Review agent**: a separate agent checks that the docs update was useful (and whether something is missing), that the tests update was useful, and that the code is correct and reuses what already exists. A new agent applies its corrections: **two iterations at most**, then the author is told about the problem.
8. **The author reads the PR** and comments; the comments are relayed to the agent.
9. **The author tests** when possible (demo mode or a test installation).
10. **Merge and clean-up**: when the author says it is OK and the CI is green, merge with **rebase**, check that the ticket is closed and the Status is **Done**, then clean up.

Nothing triggers by itself: no comment, label or Status launches an agent or a merge. An agent **never merges** and never sets **Done** on its own.

**Who does what**: the author is there for two things only, **unblocking what an agent cannot do** (a missing right, a refused command, a real product choice) and **reading the PRs to say whether they can be merged**. Everything else is the agent's work, the follow-up of the ticket and its Status included.

## Blockers: report at once, never work around

When something stops the agent (a command refused by the environment, a token without the right scope, a Status that cannot be written, a CI that does not start, a missing tool or access, a test that cannot run), the agent:

1. **Tells the author at the moment it happens**, not in the final report: what it tried, the exact error, and what the author has to do.
2. **Does not work around it** (no other token, no other path to the same effect, no weaker check) and does not mark the step as done or the box as ticked.
3. **Keeps going on what does not depend on it**, and writes in the PR and in a comment on the ticket what was not done and why.
4. **A Status that cannot be set is a blocker too**: say it, do not skip it silently.

## Parent tickets

A parent ticket is an issue with **sub-issues** (GitHub native feature). It groups the tickets of one feature or one group of requirements (for example `CORE-060` to `CORE-063`), and its children may live in **different repositories of the organization** (for example the code in the core repository and a template or tool in another one). A parent has **no PR and no branch of its own**: the ten steps apply to its children.

Rules for the parent:

- **Create it first**, with the list of its children, the requirement range in the field `Requirement`, and the order of the children (see below). A child is linked to it as a sub-issue the moment it is created, in whichever repository it is.
- **Statuses**: only **Backlog**, **Specified**, **Ready**, **In progress**, **Done** and **Dropped** apply. Never **In review**: it has no PR to review.
- **In progress with its children**: as soon as one child goes to **In progress**, the parent goes to **In progress** too, with a short comment on the parent that names the child (`owner/repo#N`).
- **Done once every child is Done or Dropped** (a Dropped child needs its comment). The parent is then closed, by whoever merges the last child, with a comment that lists the children and their PRs. An agent does not close a parent whose children are not all merged.
- **Size and priority**: the parent carries the Priority; its Size is the sum of the children, not set by hand once the children exist.
- **A child is never bigger than XL**, and a child of size XL is split further into sub-issues of its own (a parent of a parent is allowed, two levels at most).
- **No work in the parent**: decisions, answers and scope changes go in a comment on the parent when they concern all the children, on the child otherwise.
- **Order of the children** (spec first): the child that writes or changes the spec (requirement, acceptance criterion, decisions journal) is merged **before** the children that write tests and code, because the code never does what is not in a validated spec. The parent lists this order; a child waits in **Specified** until the child before it is Done, then goes to **Ready**.
- **One repository, one PR**: when a feature touches several repositories, each repository has its own child and its own PR. The PR bodies cite each other (`owner/repo#N`) and say which one is merged first.

## One ticket, one PR

- A ticket is **one requirement or one bug or one task**, handled by **one single PR**.
- Before coding: look for conflicts with the decisions (`docs/decisions/README.md`) and the requirements. A real product choice is asked to the author, never decided by default.

## Commits

Format: `[#NNN] type(scope): title`, **in English**, and the title is **short**.

- `#NNN`: the number of the ticket in the repository of the commit, **first**, in square brackets.
- `type`: the conventional commit type (`feat`, `fix`, `docs`, `test`, `chore`, `refactor`, `style`).
- `scope`: the area touched (`core`, `fleet`, `web`, `agent`, a module name...).
- Example: `[#42] feat(fleet): refuse an expired signed action`.
- A **description** (a blank line, then a few lines, in English) is **optional and short**: only when the title does not say enough. When a commit implements a requirement, the description names it (`Requirement: FLT-031`).
- End with the `Co-Authored-By: ...` line of the tool in use.
- **Up to three layer commits per ticket (plus one or two fix commits), in this order, so the review can go one layer at a time**:
  1. **docs**: the spec (requirement, acceptance criterion, status), the decision (the journal `docs/decisions/README.md`, or a `NNNN-slug.md` file when detailed) and any other doc. Type `docs`.
  2. **tests**: every test written or changed, each citing its requirement ID. Type `test`.
  3. **code**: the code itself and everything that is neither a doc nor a test. Type `feat`, `fix`, `refactor` or `chore`.
  - The docs and tests commits exist **only if something has to be updated, added or deleted**: a trivial change has no new rule or test just to fill the layer. The agent **justifies** each of them, in a comment on the ticket or in the description of the commit.
  - The tests commit comes before the code: it may not pass on its own. The **last commit must pass the whole checklist** below.
  - **One or two "fix" commits are allowed after a review comment or a failed check** (type `fix`, a short title that says what was corrected). **Beyond two, squash** the changes back into the commit of the layer concerned and push with `--force-with-lease`. A branch with more than three layers plus two fixes is squashed before the PR is set to ready. The merge is a rebase and keeps the commits one by one, so the squash is done on the branch, never at merge time. Interactive rebase (`-i`) is not available to agents: rebuild the commits with `git reset --soft origin/main` and commit again by layer, then check that the final tree is identical (`git diff <old head> HEAD` is empty).
- Add **your own files by path**, never `git add -A` or `git commit -a`: other uncommitted work may sit in the same folder. No `git stash`. No secret file.

## Branches and worktrees

- Branch: `<type>/<number>`, for example `feat/42` or `docs/57`, created from an up to date `main`. **Never commit or push straight to `main`**.
- Worktree: folder `<repo-name>-<type>-<number>` next to the repository, for example `vigie-core-feat-42`. Do not touch the worktrees of others.
- Rebasing a branch rewrites its history: push it with `git push --force-with-lease origin <branch>`, only for **your own** branch.
- When two PRs change the same spec file, say in the PR which one is merged first. The IDs of new requirements are the next free ones on `origin/main` at the time of writing, check again before the push: IDs are never reused.
- A session that runs in a cloud environment may be told to use a branch of its own: that instruction wins for the branch name, the rest of this file still applies.

## Cleaning up after yourself

- **End of your dev (PR opened, checks done):** drop what **you created** (throwaway databases, containers, temporary files outside the repository). Only what you created yourself. Keep your branch and worktree while the PR is open: a review may ask for a fix.
- **After the merge**: remove the worktree (`git worktree remove --force <folder>`, then `git worktree prune`), delete the local branch after checking that its tip is the head commit of the merged PR, and delete the **remote branch** if GitHub did not.
- **Production servers and customers' machines are never part of the cleanup** or of any test: leave them, say it in the report, and let the author decide.

## Real-time follow-up of the ticket

The ticket must say where the work stands without anyone asking.

1. **Picked up**: comment "Picked up" with the date and time (the ticket was in **Ready**).
2. **Start of the dev**: Status **In progress**.
3. **At every step** (spec written, tests written, code done, result of the checks, PR ready): a short factual comment on the ticket, one or two lines.
4. **PR ready**: Status **In review**. This is the "to be reviewed" signal.
5. **Done**: only after the merge, by whoever merges. The board workflows move a closed issue and a merged PR to Done; check it.

Commands (the ids of the Status options **change** whenever the field is edited: always read them again before writing):

```bash
gh project field-list 2 --owner vigie-project --format json
gh project item-list 2 --owner vigie-project --limit 100 --format json
gh project item-edit --id <item> --project-id <project-id> --field-id <status> --single-select-option-id <option>
gh issue comment <number> --body "..."
```

`gh pr edit` can fail (the Projects classic API is gone): to edit a PR use `gh api -X PATCH repos/<owner>/<repo>/pulls/<n> -F body=@file`. To create it, `gh pr create --draft`, otherwise `gh api -X POST repos/<owner>/<repo>/pulls`; to set it ready, `gh pr ready <n>`.

## Before any push

In this order, fixing what fails (the defect may be in the code or in the test):

1. `python3 -I tools/spec_coverage.py docs/specs` (and `--tests <folder>` once tests exist).
2. Lint, format and typecheck of the side touched, then the build and the tests concerned.

The tooling of step 2 is chosen (journal of `vigie-core`): `npx dprint check` (format), `cd web && npm run lint && npm test` (oxlint with the house rules, rule tests), `golangci-lint run ./...` and `go test ./...` once there is Go code, and `vue-tsc` for a Vue front. The `lefthook` hooks run the same checks. A check that does not apply yet (no Go code, no front app) is written as not run in the PR.

Rules for these runs:

- **One test run at a time**: before a build or test run, check that no other one is going, and never kill the process of another agent.
- **Tick in the PR only what was really run**, and write what was not.

## The PR

- Opened as a **draft** at the start of the dev, set to **ready** when the checks passed. Title `[#NNN] type(scope): title`, **the same format as a commit**. Description **as the template** of the repository: `Closes #<number>`, the requirement ID, a quick review guide, breaking change, checks with their real results. A PR that touches a non-negotiable security rule of `AGENTS.md` says so in its first line.
- **Review commit by commit**: docs first (if any), then tests (if any), then code.
- **A PR does not merge itself**: it is merged only on the explicit go of the author, with **rebase** (`gh pr merge <n> --rebase`), once **every job of the CI is green on the head commit**. The commits stay one by one on `main`, a linear history. Never `--admin`, never `--squash`. After the merge, check that the ticket is closed and that the Status is **Done**.

## Writing

- English for tickets, PRs, commits, comments and templates (the specs and the decisions journal stay in French for now).
- No emoji.
- No personal data (email, name, address) in a ticket, a PR, a comment, a log or a test. Technical ids and public handles are enough.
