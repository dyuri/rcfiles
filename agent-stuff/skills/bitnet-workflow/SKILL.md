---
name: bitnet-workflow
description: Use for bitnet corporate projects when they request the bitnet project workflow or when working with git/jj repository pointing at gitlab.bitnet.hu, or agent-specific remotes.
---

# Bitnet project workflow

Use for bitnet corporate projects. If unsure whether a project is bitnet related, ask. Follow each project's instructions and the applicable skills; VCS (gitlab, glab), authentication, and approval rules below apply throughout.

## From idea to delivery

When the user asks to work on an idea using the bitnet project workflow:

1. **Orient.** Inspect the project and its existing instructions. Agree on the scope, tracking source, and an appropriate workflow for the size and risk of the work. For a small change, propose a lightweight path; don't silently skip stages the user expects. Record the review base before implementation.
2. **Explore and plan.** Use `grill-with-docs` to develop a shared understanding. Confirm the outcome with the user before proceeding.
3. **Specify.** Use `to-spec`, providing the selected tracker and its label vocabulary. Agree on test seams and retain a reference to the resulting spec for implementation and review.
4. **Break down if useful.** For work that benefits from independently verifiable slices or has dependencies, use `to-tickets`. Get the user's approval of the breakdown before publishing it. For smaller work, implement the spec directly.
5. **Implement and review.** Use `implement` for the selected spec or tickets. Provide it with the spec, tracker, agreed test seams, and fixed review base. Its workflow includes `code-review`; don't run a duplicate review by default. For multi-ticket work, agree whether an additional feature-wide review is needed. Address findings or report what remains unresolved, and run relevant checks after fixes.
6. **Deliver.** Confirm acceptance criteria, report checks and unresolved issues, and update the tracker subject to approval requirements. When the whole feature is ready, push the branch and open a merge request, subject to applicable approval requirements. Do not merge without approval.

Scale artifacts and stages to the work, with the user's agreement. If a named skill is unavailable or cannot be used as written, explain the limitation and agree on an alternative (such as doing the stage directly) rather than silently skipping it.

## Tracking

- Prefer GitLab issues when an appropriate `gitlab.bitnet.hu` repository and issue tracker are available, even if a Planka board also exists. Use Planka when GitLab issues are unavailable or the user explicitly chooses Planka. Follow project instructions and ask the user to resolve any conflict in tracker requirements.
- If neither is available, confirm with the user whether local tracking is sufficient. Agree whether a simple todo list or local Markdown spec and tickets are needed; keep the spec and review reference accessible even if no tickets are created.
- Provide the selected tracker workflow and label vocabulary to skills that need them. Link specs, tickets, and merge requests where appropriate; avoid maintaining duplicate sources of truth.
- Use the `glab` skill for GitLab and the `planka` skill for Planka. Confirm before tracker writes, including creating or updating issues or cards, except for the pre-approved self-assignment below. Follow any stricter approval requirements in those skills or project instructions.
- When starting a ticket, assign it to the agent account so others can see who is working on it. The user has pre-approved this assignment; no extra confirmation is needed unless a skill or project instruction requires it. Only assign tickets the agent actually works on. Leave the assignment in place until the merge request is merged or the ticket is dropped, unless the user or project instructions say otherwise.

## Version control and GitLab

- Activate the `jujutsu` skill before VCS operations. Use Jujutsu (`jj`) if the repository supports it, unless explicitly instructed otherwise. Use Git for a Git-only repository; if jj is unavailable for a jj repository, stop and ask rather than risking its state.
- Work on a feature branch. Preserve unrelated working-copy changes and verify the commit author before pushing. Multiple commits are fine; do not squash them just to make one commit.
- When starting a new project that uses GitLab, ask the user whether to set up CI for simple checks: static analysis appropriate to the language (such as `go vet`) and basic tests. Explain that preventing merges after failed pipelines requires the appropriate GitLab merge checks and protected branch permissions.
- The agent's GitLab user is `a_smith`. Require non-empty `GITLAB_HOST` and `GITLAB_AGENT_TOKEN`; if missing, stop and ask, never fall back to stored credentials. Before GitLab operations, confirm the host is the intended `gitlab.bitnet.hu` instance, and verify `GITLAB_TOKEN="$GITLAB_AGENT_TOKEN" glab api --hostname gitlab.bitnet.hu user` returns username `a_smith`; stop on failure or mismatch. Set `GITLAB_TOKEN="$GITLAB_AGENT_TOKEN"` for every `glab` command and explicitly select the intended GitLab host and project (for example with a full `--repo` URL, or `--hostname` for `glab api`). Never print or commit the token.
- Use the `agent-smith` Git remote for agent pushes, not the user's SSH remote. Verify the remote and its credentials target the agent account before pushing; a remote name alone does not guarantee identity. Ask before pushing. After pushing explicitly to `agent-smith`, create the merge request with an explicit project and source branch, without `glab mr create --push` or `--fill`; those flags can push through the wrong remote. This overrides the general `glab` skill's `--push` advice.
- Use `Agent Smith <dyuri+a_smith@bitnet.hu>` as the commit identity for agent work. Preserve the user's defaults: pass `--config 'user.name="Agent Smith"' --config 'user.email="dyuri+a_smith@bitnet.hu"'` to jj commands that create or modify commits. Existing commits and working-copy authors are not automatically updated; verify authors and use `jj metaedit --update-author` with those overrides only for the agent's own changes when needed. For Git, set `GIT_AUTHOR_NAME`, `GIT_AUTHOR_EMAIL`, `GIT_COMMITTER_NAME`, and `GIT_COMMITTER_EMAIL` to the same agent identity in the environment of commands that create or rewrite commits; do not change global or repository defaults.
