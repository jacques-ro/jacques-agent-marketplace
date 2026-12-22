---
name: documentation-review
description: Review documentation against repository implementation and choose proportionate checks after Markdown or Starlight documentation edits. Use for documentation reviews and documentation validation; interactive Starlight page validation requires an explicit user request.
---

# Documentation Review

Review documentation as source. A Markdown edit does not require proving that its text appears in a rendered page.

## Review scope

- Compare behavioral claims, examples, defaults, identifiers, and failure semantics with the relevant implementation, schemas, tests, and configuration.
- Check that links and references identify the intended source; inspect files directly when needed.
- Apply the [documentation editorial standard](../documentation/references/editorial-standard.md).
- Report concrete inaccuracies or contradictions. Do not expand a content review into a website audit.

## Starlight validation boundary

For documentation writing, editing, or review:

- Do not verify documentation presence through rendered pages. Verify starlight compatibility through static markdown checks.

Interactive Starlight validation is allowed only when the user explicitly requests that validation.

When Astro configuration, routing logic, dependencies, or components change, use the smallest relevant noninteractive check if needed. Such changes do not automatically authorize browser validation. A user-requested static build may run without opening the resulting site.

## Completion

Stop after the requested content work and source review. Report changed documents and any concrete unresolved accuracy concerns. For review-only requests, return findings with document locations and supporting source references; do not modify documents or create a review report file unless requested.
