---
name: repa-home-workflow
description: Use for the user's private projects when they request the home project workflow or when working with home Gitea, authentication, or agent-specific remotes.
---

# Home project workflow

Use only for the user's private projects. If unsure whether a project is private, ask. Follow each project's instructions and the applicable skills; the home-specific VCS, authentication, and approval rules below apply throughout.

## From idea to delivery

When the user asks to work on an idea using the home project workflow:

1. **Orient.** Inspect the project and its existing instructions. Agree on the scope, tracking source, and an appropriate workflow for the size and risk of the work. For a small change, propose a lightweight path; don't silently skip stages the user expects. Record the review base before implementation.
2. **Explore and plan.** Use `grill-with-docs` to develop a shared understanding. Confirm the outcome with the user before proceeding.
3. **Specify.** Use `to-spec`, providing the selected tracker and its label vocabulary. Agree on test seams and retain a reference to the resulting spec for implementation and review.
4. **Break down if useful.** For work that benefits from independently verifiable slices or has dependencies, use `to-tickets`. Get the user's approval of the breakdown before publishing it. For smaller work, implement the spec directly.
5. **Implement and review.** Use `implement` for the selected spec or tickets. Provide it with the spec, tracker, agreed test seams, and fixed review base. Its workflow includes `code-review`; don't run a duplicate review by default. For multi-ticket work, agree whether an additional feature-wide review is needed. Address findings or report what remains unresolved, and run relevant checks after fixes.
6. **Deliver.** Confirm acceptance criteria, report checks and unresolved issues, and update the tracker subject to approval requirements. When the whole feature is ready, push the branch and open a pull request, subject to applicable approval requirements. Do not merge without approval.

Scale artifacts and stages to the work, with the user's agreement. If a skill cannot be used as written, explain the limitation and agree on an alternative rather than silently skipping it.

## Tracking

- Prefer the project's established tracker. Otherwise propose Gitea issues for an appropriate repository on `git.horak.hu`, or Planka for an appropriate board. Ask when the choice is unclear.
- If neither is available, confirm with the user whether local tracking is sufficient. Agree whether a simple todo list or local Markdown spec and tickets are needed; keep the spec and review reference accessible even if no tickets are created.
- Provide the selected tracker workflow and label vocabulary to skills that need them. Link specs, tickets, and pull requests where appropriate; avoid maintaining duplicate sources of truth.
- Use the `gt` skill for Gitea and the `planka` skill for Planka. Confirm before tracker writes, including creating or updating issues or cards. Follow any stricter approval requirements in those skills.
- When you start working on a ticket, assign it to the agent account so the user can see it is in progress (Gitea: `gt issue edit N --add-assignee @me`; Planka: assign the card to the agent user). The user has approved this step as part of the workflow, so it needs no extra confirmation. Leave the assignment in place until the pull request is merged or the ticket is dropped; only assign tickets you actually work on.

## Version control and home Gitea

- Use Jujutsu (`jj`) for version control, not Git directly (if not explicitly stated otherwise). Activate the `jujutsu` skill before VCS operations.
- Work on a feature branch. Preserve unrelated working-copy changes and verify the commit author before pushing. Multiple commits are fine; do not squash them just to make one commit.
- When starting a new project that uses Gitea, ask the user whether to set up CI for simple checks: static analysis appropriate to the language (such as `go vet`) and basic tests. Explain that blocking merges on failed checks requires branch protection and a required status check.
- The agent's Gitea user is `a_smith`. The server URL is in `GITEA_SERVER` and the agent token is in `GITEA_TOKEN_AGENT_SMITH`. For `gt` commands, set `GITEA_CLI_HOST="$GITEA_SERVER"` and `GITEA_TOKEN="$GITEA_TOKEN_AGENT_SMITH"` in the command environment. Never print or commit the token.
- Use the `agent-smith` Git remote for agent pushes, not the user's SSH remote. Verify the remote and its credentials target the agent account before pushing; a remote name alone does not guarantee identity. Ask before pushing.
- Open pull requests through the API, not with `gt pr create`. `gt pr create` only knows the repository's Git remotes and, when the branch is not on `origin`, asks to push it there, which would use the user's SSH identity. Push the branch to `agent-smith` first (after asking), then create the PR as the agent: `gt api -X POST 'repos/OWNER/REPO/pulls' --input pr.json` with `{"title", "head", "base", "body"}`, keeping the JSON and body in the scratchpad. Never pass `--yes` to `gt pr create` to get around the confirmation. End the PR body with the attribution line from the session's commit and PR instructions. Report the PR URL and check its CI with `gt pr checks N`; do not merge without approval.
- Use `Agent Smith <dyuri+agentsmith@horak.hu>` as the jj commit identity for agent work. Preserve the user's default identity: pass `--config 'user.name="Agent Smith"' --config 'user.email="dyuri+agentsmith@horak.hu"'` to jj commands that create or modify commits. Existing commits and working-copy authors are not automatically updated; verify authors and use `jj metaedit --update-author` with those overrides only for the agent's own changes when needed.
