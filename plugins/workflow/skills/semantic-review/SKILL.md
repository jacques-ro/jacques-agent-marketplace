---
name: semantic-review
description: A skill for performing semantic review of code changes. Use when user asks for a code review.
user-invocable: true
---

# Semantic Review Skill

Goal of this skill is to provide semantic context for code changes based on a diff the user describes.

# Approach

Review the code changes thoroughly based on the targeted diff provided by the user. Help the user understand which changes were made and provide context for each code modification so the user can judge a change without having to navigate the entire set of changes or the surrounding code.

Provide architectural context and reasoning behind the code changes if applicable, highlighting potential impacts on the overall system design and any dependencies that may be affected.

For simple changes, provide a concise summary of what was modified and why, without delving into extensive architectural details.

Always aim to make the review actionable, highlighting potential issues, improvements, or considerations that the user should be aware of when evaluating the code changes.

Additionally, provide suggestions for best practices, code quality improvements, and potential refactoring opportunities where relevant, ensuring that the user can make informed decisions.

# Report Structure

Create an markdown report in .review/review.md. If any already exists, save it to review.backup.md and create a new report file for the current review.

Changes should be grouped by topic and below topic, by risk level, such as high, medium, or low, to help prioritize the review and focus on the most critical modifications first.

Within each risk level, provide a breakdown of changes by file to give a clear view of where the most significant modifications have occurred.

Report Template:

```markdown
# Review Report

<begin for each topic>
## Topic 1: <topic description>

Provide a concise summary of the code changes and their purpose, the overall quality and implications of the code changes.

## Risk Level: <high|medium|low>
### File: <clickable code file line ref>
#### Changes
Describe the specific changes made in this file.
#### Context and Impact
Provide context for the changes and discuss potential impacts on the system.
#### Recommendations
Offer suggestions for improvements, best practices, or refactoring opportunities if applicable.
<end for each topic>
```