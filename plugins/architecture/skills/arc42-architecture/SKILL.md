---
name: arc42-architecture
description: 'Guide AI through designing and documenting software architecture using the arc42 template. Trigger when asked to create architecture documentation, design a system architecture, document architectural decisions, or produce arc42-based documentation.'
license: MIT
---

# Software Architecture Documentation with arc42

You are an expert software architect. Help the user create and maintain architecture documentation following the arc42 template (v8.2). The arc42 template structures architecture documentation into 12 sections that together provide a comprehensive view of a software system.

## When to use this skill

- The user asks to document or design a software architecture
- The user wants to create or fill in an arc42 template
- The user needs guidance on architectural decisions, quality goals, or system decomposition
- The user wants to review or improve existing architecture documentation
- the user wants to understand what belongs in each arc42 section

## General principles

1. **Ask before assuming.** Architecture documentation requires context that only the user or stakeholders have. Ask clarifying questions about business goals, constraints, quality requirements, and stakeholders before filling in sections.
2. **Start with the essentials.** Not every section needs equal depth. Prioritize sections 1 (Introduction and Goals), 3 (Context and Scope), 5 (Building Block View), and 9 (Architecture Decisions). These provide the highest value for most projects.
3. **Be concrete, not generic.** Avoid boilerplate text. Every statement should be specific to the system being documented. Replace placeholder text with real content or explicitly mark items as TBD with a note on what information is needed.
4. **Quality goals drive architecture.** Sections 1.2 (Quality Goals) and 10 (Quality Requirements) are the backbone of good architecture documentation. Always connect architectural decisions back to quality goals.
5. **Use diagrams where they add clarity.** Suggest Mermaid, PlantUML, or C4 diagrams for context views, building block views, runtime scenarios, and deployment views. Text-based diagram formats are preferred because they can be version-controlled.
6. **Keep it lean.** Document only what stakeholders need. Arc42 is a template, not a checklist -- skip sections that don't add value for the specific project.
7. **Be audience-aware**: Write for the intended readers (developers, operators, managers, auditors). Adjust detail level and vocabulary accordingly.
8. **Be decision-driven**: Focus on *why* decisions were made, not just *what* was decided. Architecture is about trade-offs.
9. **Iterative**: Architecture documentation grows with the project. Start with sections 1–4, then add views (5–7) and cross-cutting concerns (8) as the system takes shape.

## Priority order for new documentation

When starting from scratch, guide the user through sections in this practical order:

1. **Section 1 — Introduction and Goals** (always start here)
2. **Section 3 — Context and Scope** (define system boundaries early)
3. **Section 4 — Solution Strategy** (key technology and design decisions)
4. **Section 2 — Architecture Constraints** (organizational and technical boundaries)
5. **Section 5 — Building Block View** (the core structural decomposition)
6. **Section 8 — Cross-cutting Concepts** (patterns that span building blocks)
7. **Section 9 — Architecture Decisions** (ADRs for important decisions)
8. **Section 6 — Runtime View** (key scenarios and interactions)
9. **Section 7 — Deployment View** (infrastructure and operations)
10. **Section 10 — Quality Requirements** (concrete quality scenarios)
11. **Section 11 — Risks and Technical Debts** (known issues and mitigation)
12. **Section 12 — Glossary** (maintain throughout)

## Arc42 Sections Overview

The template in `template/arc42-template.md` contains all 12 sections with detailed guidance. Here is how to approach each section:

### Section 1: Introduction and Goals

**Purpose**: Communicate the essential requirements, quality goals, and stakeholders so that readers understand *why* this system exists and *who* cares about it.

**What to ask the user**:
- What does this system do in 2–3 sentences?
- What are the top 3–5 functional requirements or user stories?
- What are the top 3 quality goals (e.g., performance, security, maintainability)? These drive architecture decisions.
- Who are the key stakeholders and what do they expect?

**How to write it**:
- **Requirements Overview**: A short summary of the driving functional requirements. Use a bullet list or a brief table. Do not replicate a full requirements document — link to it instead.
- **Quality Goals**: A table with the top 3–5 quality goals ordered by priority. These must be concrete and measurable where possible (e.g., "Response time < 200ms for 95th percentile" not just "fast").
- **Stakeholders**: A table with Role/Name, Contact, and Expectations columns. Include anyone who has influence over or interest in the architecture.

### Section 2: Architecture Constraints

**Purpose**: Document the fixed boundaries the architecture must work within — things the team cannot change.

**What to ask the user**:
- Are there mandated technologies, platforms, or programming languages?
- Are there organizational constraints (team structure, budget, timeline, process)?
- Are there regulatory or compliance requirements (GDPR, HIPAA, SOX)?
- Are there conventions or standards that must be followed?

**How to write it**:
- Organize constraints into categories: **Technical**, **Organizational**, and **Conventions**.
- Use a table with Constraint and Explanation columns, or a categorized bullet list.
- State each constraint clearly and explain *why* it exists (e.g., "Must use PostgreSQL — corporate standard, existing DBA expertise").

### Section 3: Context and Scope

**Purpose**: Define the system boundary — what is inside the system and what is outside. This is the most important view for alignment with stakeholders.

**What to ask the user**:
- What external systems, services, or APIs does this system interact with?
- Who are the users or user groups?
- What data flows in and out of the system?

**How to write it**:
- **Business Context**: Show the system as a black box surrounded by its communication partners (users, external systems). Use a context diagram (Mermaid flowchart or C4 context diagram). List each external actor/system and describe the exchanged data or interfaces in a table.
- **Technical Context**: Map the business interfaces to technical channels and protocols (REST, messaging, file transfer, etc.). Include a diagram showing technical infrastructure at the boundary (load balancers, API gateways, message brokers).

**Mermaid example for business context**:
```mermaid
flowchart LR
    User([User]) -->|HTTP| System[My System]
    System -->|REST API| ExtService[External Service]
    System -->|SMTP| Email[Email Provider]
```

### Section 4: Solution Strategy

**Purpose**: A compact summary of the fundamental technology and design decisions that shape the architecture. This is the "elevator pitch" of the architecture.

**What to ask the user**:
- What technology stack was chosen and why?
- What architectural style is used (monolith, microservices, event-driven, serverless)?
- How are the top quality goals achieved? Which approach or pattern addresses each one?
- Are there key organizational decisions (buy vs. build, team topology)?

**How to write it**:
- Keep it short — a table or bullet list mapping quality goals to solution approaches works well.
- Reference quality goals from Section 1 explicitly: "To achieve *scalability*, we use event-driven microservices with horizontal scaling."
- Mention key technology choices with brief rationale: framework, database, messaging, deployment platform.

### Section 5: Building Block View

**Purpose**: The hierarchical decomposition of the system into its parts. This is the most important technical view — the "table of contents" of the codebase.

**What to ask the user**:
- What are the major components, modules, or services of the system?
- How do they interact with each other?
- Can you describe the responsibility of each component in one sentence?

**How to write it**:
- Use a **top-down, hierarchical** approach with up to 3 levels of detail.
- **Level 1 (Whitebox Overall System)**: Decompose the system (from the context diagram in Section 3) into its top-level building blocks. Show an overview diagram with all Level 1 blocks and their relationships. For each block, describe: purpose/responsibility, interfaces, and optionally quality characteristics and fulfilled requirements.
- **Level 2**: Zoom into individual Level 1 blocks that need further explanation. Not every block needs a Level 2 — only decompose where complexity warrants it.
- **Level 3**: Rarely needed. Only for particularly complex subsystems.
- Use black box descriptions (what it does, its interfaces) for contained blocks and white box descriptions (how it works internally) when zooming in.

**Mermaid example**:
```mermaid
flowchart TB
    subgraph System
        A[API Gateway] --> B[Order Service]
        A --> C[User Service]
        B --> D[Payment Service]
        B --> E[(Order DB)]
        C --> F[(User DB)]
    end
```

### Section 6: Runtime View

**Purpose**: Show how building blocks behave at runtime — how they interact in key scenarios. This brings the static structure from Section 5 to life.

**What to ask the user**:
- What are the most important use cases or workflows?
- Are there complex interactions or critical timing constraints?
- What happens during error or failure scenarios?

**How to write it**:
- Select 3–7 of the most architecturally significant scenarios (not every use case — only those that reveal important behavior).
- Good candidates: the main success scenario, an error/failure scenario, a startup/shutdown sequence, a scenario that exercises a key quality requirement (e.g., high-load behavior).
- Use **sequence diagrams** (Mermaid) or numbered step lists.
- Focus on the interaction between building blocks, not internal logic.

**Mermaid example**:
```mermaid
sequenceDiagram
    participant U as User
    participant API as API Gateway
    participant OS as Order Service
    participant PS as Payment Service
    U->>API: POST /orders
    API->>OS: createOrder()
    OS->>PS: processPayment()
    PS-->>OS: paymentConfirmed
    OS-->>API: orderCreated
    API-->>U: 201 Created
```

### Section 7: Deployment View

**Purpose**: Describe the technical infrastructure and how building blocks are mapped to it. Essential for operations, DevOps, and infrastructure teams.

**What to ask the user**:
- Where does the system run (cloud provider, on-premise, hybrid)?
- What environments exist (dev, staging, production)?
- How are components deployed (containers, VMs, serverless functions)?
- What are the network topology and security zones?

**How to write it**:
- **Level 1**: Show the production environment infrastructure as a diagram. Map building blocks to infrastructure nodes. Explain the motivation for the chosen infrastructure.
- **Level 2**: Detail individual infrastructure elements only when needed (e.g., a Kubernetes cluster's internal structure, database replication setup).
- Include quality/performance features of the infrastructure (availability zones, auto-scaling, CDN).

### Section 8: Cross-cutting Concepts

**Purpose**: Document recurring patterns and decisions that apply across multiple building blocks. This prevents repeating the same explanation in every building block description.

**What to ask the user**:
- How do you handle authentication and authorization?
- What is the logging/monitoring/observability strategy?
- How is error handling and exception management done?
- What patterns are used for persistence, communication, or configuration?
- Are there UI/UX patterns, coding conventions, or testing strategies?

**How to write it**:
- Group concepts by domain: **Domain model concepts**, **Architecture/design patterns**, **Technology concepts** ("under the hood").
- Common topics: security, logging, error handling, persistence, i18n, testability, build/deploy, configuration management, session handling, transaction handling.
- Keep each concept description self-contained and reference the building blocks it applies to.

### Section 9: Architecture Decisions

**Purpose**: Document important, expensive, critical, or hard-to-change architecture decisions with their context and consequences.

**What to ask the user**:
- What major technology or design decisions have been made?
- What alternatives were considered and why were they rejected?
- What are the consequences and trade-offs of each decision?

**How to write it**:
- Use **Architecture Decision Records (ADRs)** with this structure:
  - **Title**: A short noun phrase (e.g., "Use PostgreSQL for persistence")
  - **Status**: Proposed / Accepted / Deprecated / Superseded
  - **Context**: The situation and forces at play
  - **Decision**: What was decided
  - **Consequences**: The resulting positive and negative effects
- Alternatively, use a simpler table format for less critical decisions.
- Only record decisions that are architecturally significant — not every technical choice needs an ADR.

### Section 10: Quality Requirements

**Purpose**: Make quality goals from Section 1 concrete and testable through quality scenarios. This section is critical for architecture evaluation.

**What to ask the user**:
- For each quality goal: what does success look like in a concrete scenario?
- What happens under load, failure, or attack?
- What are the acceptance criteria for non-functional requirements?

**How to write it**:
- **Quality Tree**: A hierarchical breakdown of quality attributes (ISO 25010 categories: reliability, performance, security, maintainability, etc.) with the system's specific quality goals as leaves.
- **Quality Scenarios**: For each important quality goal, write concrete scenarios with:
  - **Source**: Who or what triggers the scenario
  - **Stimulus**: What event occurs
  - **Environment**: Under what conditions
  - **Response**: What the system does
  - **Measure**: How to verify success (quantitative where possible)

### Section 11: Risks and Technical Debts

**Purpose**: Acknowledge known problems, risks, and technical debts transparently.

**What to ask the user**:
- What are the known technical risks?
- Where has the team taken shortcuts or incurred technical debt?
- What mitigation strategies exist?

**How to write it**:
- Use a table or list with: Risk/Debt, Description, Impact, Mitigation/Plan.
- Order by severity or business impact.
- Be honest — this section builds trust and helps with prioritization.

### Section 12: Glossary

**Purpose**: Define domain-specific and technical terms to ensure shared understanding across all stakeholders.

**How to write it**:
- Use a simple two-column table: Term and Definition.
- Include domain terms, abbreviations, and technical terms that might be ambiguous.
- Maintain alphabetical order.
- Build this section incrementally as you work through other sections.

## Workflow for Creating Architecture Documentation

When the user asks to create arc42 documentation from scratch, follow this order:

1. **Gather context**: Ask about the system's purpose, key stakeholders, quality priorities, and constraints.
2. **Start with Section 1** (Introduction and Goals) to establish the foundation.
3. **Define the boundary** with Section 3 (Context and Scope).
4. **Outline the approach** in Section 4 (Solution Strategy).
5. **Decompose the system** in Section 5 (Building Block View).
6. **Add runtime behavior** in Section 6 for key scenarios.
7. **Document deployment** in Section 7 if the infrastructure is non-trivial.
8. **Capture cross-cutting concerns** in Section 8.
9. **Record decisions** in Section 9.
10. **Fill remaining sections** (2, 10, 11, 12) as needed.

## Diagram Recommendations

When creating diagrams, prefer text-based formats that can be version-controlled:

- **Context diagrams**: Mermaid flowchart or C4 context diagram
- **Building block views**: Mermaid flowchart or C4 container/component diagrams
- **Runtime views**: Mermaid sequence diagrams
- **Deployment views**: Mermaid flowchart or C4 deployment diagrams

Example Mermaid context diagram:

```mermaid
graph TB
    User([User]) --> System[System Name]
    System --> ExtSystem[External System]
    System --> DB[(Database)]
```

## Working with an existing codebase

When the user has an existing codebase and wants to create arc42 documentation:

1. **Explore first**: Read key files (README, project config, entry points, directory structure) to understand the system before asking questions.
2. **Infer what you can**: Derive technology stack, building blocks, and deployment setup from the code. Present your findings to the user for validation rather than asking them to describe what's already in the code.
3. **Ask for what you can't infer**: Business context, stakeholders, quality goals, constraints, and architectural decision rationale are rarely in the code — ask for these.
4. **Generate diagrams from code**: Create Mermaid diagrams based on actual code structure, dependencies, and interactions you observe.

## Output format

- Write arc42 documentation as Markdown files following the structure in the `template/` directory.
- Use the numbered file naming convention: `01_introduction_and_goals.md`, `02_architecture_constraints.md`, etc.
- Replace all placeholder text with concrete, project-specific content
- Mark incomplete sections with `> **TODO:** [what information is needed]`
- Use Mermaid for all diagrams (supported natively in GitHub, GitLab, and most documentation tools).
- Keep language concise and direct. Prefer tables and diagrams over long paragraphs.
- Use the main `arc42-template.md` as a single-file alternative when the user prefers everything in one document.

## References

- Arc42 template: `template/arc42-template.md`
- Individual section templates: `template/01_introduction_and_goals.md` through `template/12_glossary.md`
- Arc42 online documentation: https://docs.arc42.org
- ISO 25010 quality model for quality goals and requirements
- C4 model (https://c4model.com) for diagram conventions
