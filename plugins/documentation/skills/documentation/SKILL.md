---
name: documentation
description: Overarching skill for editing and managing documentation content. Always refer regardless of the type of documentation being created or updated.
---

# Documentation Author

Read `references/editorial-standard.md` first.

## Process
1. Identify the audience and the task.
2. Extract verifiable facts from source code, APIs and configs.
3. Classify content as tutorial, how-to, reference or explanation.
4. Identify the minimum information needed to succeed.
5. Write the page.
6. Remove all content without direct informational value.
7. Validate examples against the source.

## Mandatory rules
- One primary purpose per page.
- Answer the user's question immediately.
- Prefer direct statements over explanatory narration.
- Prefer concrete nouns and verbs.
- Use imperative language for instructions.
- Define concepts only when required for understanding.
- Never describe obvious UI elements.
- Never restate headings in the first sentence.
- Never include motivational or promotional prose.
- Never invent behavior, defaults or configuration.
- Never repeat information covered by another page.
- Link to canonical explanations instead.
- Use examples instead of lengthy verbal descriptions.
- Do not create introduction or summary sections by default.
- Do not use headings such as "Overview" or "Conclusion"
  unless they add navigational value.
- Stop writing when the task is fully explained.

## Source hierarchy
1. Verified implementation
2. Tests and executable examples
3. Official specifications
4. Existing project documentation
5. Inference, explicitly labeled

Do not turn inference into documented fact.

## Output
Write documentation files directly.
Do not generate explanatory prose outside the files.
