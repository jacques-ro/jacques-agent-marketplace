---
name: code-cleanup
description: A skill for cleaning up the codebase.
argument-hint: Provide a description for the scope and details of the code cleanup task. Only use this skill when explicitly instructed by the user.
user-invocable: true
---

# Overview

Goal is to clean up the codebase in terms of adherence to repo standards, best practices, folder structures, removal of dead code, deduplication of code etc.

The user may provide specific instructions or areas of the codebase that require cleanup, such as identifying redundant code, reorganizing folder structures, or enforcing coding standards.

# Approach

Whatever the user's intentions are, always perform only what is really necessary to achieve the goal.
Refactorings or other larger semantic changes **MUST** be discussed with and approved by the user before implementation.
Always aim for minimal and non-intrusive changes that improve code quality without altering the intended functionality.
**Never** make any assumptions about the user's intentions. Do **not** fill information gaps with your own guesses. Always seek clarification from the user if something is unclear. Precision is of utmost importance.
**Do not** overwhelm the user with too many things at once. If the work is expected to be extensive, break it down into smaller, manageable tasks and seek user approval for each step before proceeding. Propose dissection of work to the user, including commit checkpoints.

For really large work, propose to add **kanboard** tasks to break down the work into manageable pieces and track progress effectively when the work cannot easily be done in a single session.

# Tools

Make use of the repos linters and formatters, as well as code style rules defined in the repo root AGENTS.md file. Always apply the area specific rules as well, like AGENTS.md files in subdirectories of affected areas.

# Documentation

After changes are completed, look if existing documentation must be updated to reflect the modifications made to the codebase. If new documentation is required, mention it to the user but do **not** create it without user approval.

# Tool Research

Depending on the type of cleanup work, research online to seek for possibly missing tools that can help to improve the situation in the future and recommend them to the user for consideration. Always use for tools in the ecosystem that fits the technology stack of the project. Ensure that any recommended tools are compatible with the existing development workflow and do not introduce unnecessary complexity. Look for trending github tooling repos, search credible sources for tools, reviews and comparisons, and evaluate the tools based on their adoption, maintenance, and community support.