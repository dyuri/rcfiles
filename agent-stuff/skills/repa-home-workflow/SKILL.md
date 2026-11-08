---
name: repa-home-workflow
description: Use only for the user's private projects when working with home Gitea, authentication, or agent-specific remotes.
---

# Home Gitea workflow

- Activate this skill only for the user's private projects. If unsure whether a project is private, ask.
- Use Jujutsu (`jj`) for version control, not Git directly. Activate the `jujutsu` skill before VCS operations.
- Work on a feature branch. Preserve unrelated working-copy changes and verify the commit author before pushing. Multiple commits are fine; do not squash them just to make one commit. When the whole feature is ready, push the branch and open a pull request, subject to applicable approval requirements.
- When starting a new project that uses Gitea, ask the user whether to set up CI for simple checks: static analysis appropriate to the language (such as `go vet`) and basic tests. Explain that blocking merges on failed checks requires branch protection and a required status check.
- The agent's Gitea user is `a_smith`. Use the `gt` skill for Gitea operations.
- The server URL is in `GITEA_SERVER` and the agent token is in `GITEA_TOKEN_AGENT_SMITH`. For `gt` commands, set `GITEA_CLI_HOST="$GITEA_SERVER"` and `GITEA_TOKEN="$GITEA_TOKEN_AGENT_SMITH"` in the command environment. Never print or commit the token.
- Use the `agent-smith` Git remote for agent pushes, not the user's SSH remote. Verify the remote and its credentials target the agent account before pushing; a remote name alone does not guarantee identity. Ask before pushing.
- Use `Agent Smith <dyuri+agentsmith@horak.hu>` as the jj commit identity for agent work. Preserve the user's default identity: pass `--config 'user.name="Agent Smith"' --config 'user.email="dyuri+agentsmith@horak.hu"'` to jj commands that create or modify commits. Existing commits and working-copy authors are not automatically updated; verify authors and use `jj metaedit --update-author` with those overrides only for the agent's own changes when needed.
- Follow each project's instructions and the applicable VCS skill.
