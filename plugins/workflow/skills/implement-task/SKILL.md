---
name: implement-task
description: Implement a Kanboard issue and create a GitHub draft PR. This skill can only be used when the Kanboard MCP server is available.
---

# Kanboard → GitHub PR

Input: Kanboard issue ID.

1. **Retrieve:** Use Kanboard MCP to read the issue, comments, and acceptance criteria.
2. **Prepare:** Inspect relevant code, and create `feature/kanboard-<id>` from the default branch. Set task to in progress via kanboard MCP. Preserve existing work.
3. **Implement:** Make focused changes following repository conventions. Add relevant tests.
4. **Verify:** Run applicable tests, lint, and build. Fix introduced failures.
5. **Publish:** Review the diff, commit, push via `git`, and create a draft PR via `gh` cli.
6. **Update:** Use Kanboard MCP to comment with the PR URL and move the issue to review.

## Rules

- Use **Kanboard MCP** for issue operations.
- Use **git** for version control and **GitHub CLI (`gh`)** for PRs.
- Never overwrite unrelated changes, push to the default branch, or merge PRs.
- If worktree not clean, ask user to stash or commit changes before proceeding.
- If blocked or verification fails, report the problem without claiming completion.
- Finish with a concise summary, verification results, and PR URL.

## References

- PR template for github: [PR template](./templates/pr.md)
