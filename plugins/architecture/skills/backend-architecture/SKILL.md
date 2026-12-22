---
name: backend-architecture
description: Apply cohesive, feature-oriented architecture when implementing or reviewing backend application and library code. Covers behavioral ownership, dependency injection, feature boundaries, transport and persistence separation, and readable organization.
---

# Backend architecture

Use repository instructions for concrete contracts, framework configuration, deployment constraints,
and tooling. Optimize for clear ownership, observable behavior, and maintainable dependencies.

## Behavioral ownership

- Give business behavior and application orchestration cohesive owners. Keep algorithms, data,
  policies, and invariants together.
- Extend an existing owner when behavior belongs to it. Introduce a class or function for a distinct
  responsibility, not merely to shorten a file or simplify testing. Use composition to collaborate.
- Keep implementation details private and public APIs limited to consumer needs. Do not expose
  methods solely for tests or duplicate behavior owned elsewhere.
- Decompose complex operations into focused methods or functions at a consistent abstraction level.
- Avoid generic utility, helper, or manager classes without a specific responsibility. Do not use
  static methods to bypass dependency injection.
- Keep code in the smallest scope that owns its behavior: method, class, route/feature, application
  or library core, then a reusable library. Promote code only for actual shared use or independent
  cohesive responsibility, not speculative reuse.
- Keep behavior used only by one class as a private method when it belongs to that class. Extract
  a separate class or function only for an independent responsibility. A repository, client or
  domain calculation can have a single consumer and still own a distinct responsibility.
- Use standalone functions for cohesive pure calculations or other operations with no meaningful
  class owner. Extract general pure helper functions into `utilities/` only when multiple classes
  actually need them, at the smallest common scope. Do not create injectable wrappers around
  constants or functions merely to introduce a service. Make time, randomness and I/O explicit.
- Framework callbacks, schema declarations, infrastructure scripts, and test setup may use functions.

## Dependencies and composition

- Inject managed dependencies through constructors. Make required collaborators explicit and
  assemble them at composition boundaries.
- Use interfaces for shared polymorphic behavior and contracts, not a duplicate interface for every
  concrete implementation. Preserve contracts serving independent consumers or implementations.
- Keep pure calculations free of framework, HTTP, database, and network dependencies. Compose them
  within their feature owners; pure calculation classes are not Nest providers.
- Declare module dependencies explicitly. Export only providers consumers need. Feature modules
  are not global.
- Use separate composition boundaries when consumers require different dependency graphs. A feature
  may have multiple Nest modules, such as read-only and writer modules.
- Validate required configuration at startup and expose typed settings to consumers. Keep raw
  environment access at the configuration boundary.
- Release managed resources at defined lifecycle boundaries.

## Feature and import boundaries

- Organize code around cohesive business capabilities or infrastructure responsibilities. Keep
  related models, calculations, repositories, services, controllers, and composition together.
- Share contracts and mechanisms where multiple features actually need them. Give shared
  infrastructure a clear responsibility and owner; keep feature-specific policy out of it.
- Keep each application's dependency graph within its declared responsibilities. Read-only
  boundaries must not acquire write or refresh behavior through transitive dependencies.
- Keep pure models and calculations dependent only on pure contracts and calculations.
- Avoid circular imports and circular Nest dependencies. Resolve them by reviewing ownership and
  dependency direction rather than hiding them behind indirection.
- Routes may depend on their application's core and supported library APIs, never on another
  route. Application core must not depend on routes. Libraries must not depend on applications.
  Application composition imports route and core modules explicitly. A composition-only API
  response registry may aggregate route response types through type-only imports from supported
  route contracts; it must not introduce runtime dependencies or be used by core services.
- Keep feature-private implementations private. Cross-feature and cross-library consumers use
  explicit, consumer-oriented entry points, exposed through supported path aliases where appropriate.
  Use `public-api.ts` for the general feature/library API; use separate entry points such as
  `read-api.ts` and `write-api.ts` when consumers require different runtime dependency graphs.
  Never expose writer providers or modules through a read-only or pure entry point.
- Export only declarations needed by actual consumers. Do not introduce an empty entry point or an
  alias without a consumer. Explicit public entry points may export Nest modules and providers as
  needed; these are not internal directory barrels.
- Use direct relative implementation imports within the same owning feature or core capability.
  Do not create internal directory barrels or import through an entry point that directly or
  transitively re-exports the importing file. Do not use wildcard or deep implementation imports
  to bypass a migrated feature boundary.
- A public entry point does not override architectural dependency restrictions. Keep compilation,
  bundling, testing, runtime resolution, and architecture checks consistent when changing aliases.
  New dependencies must respect the target boundaries and must not introduce deep imports.
- Follow repository ESM and type-import conventions.

## Transport and persistence boundaries

- Controllers validate untrusted HTTP input, map transport data, and delegate to application services.
  Keep HTTP exceptions at this boundary; use domain errors or results below it.
- Add concise field-level descriptions to Zod request schemas used as API documentation sources.
- Use Zod to validate foreign data (requests, upstream replies, configuration), not for responses. A
  response contract is a plain type, defined in the same file as its pure `create<Name>Dto` mapper,
  in the route's `dtos/` directory, one DTO per file. Nested types stay in the file of the DTO that owns them.
- Application services coordinate use cases. Domain owners implement business rules and calculations.
  Repositories own persistence queries and data conversion; external adapters own transport details.
- Keep HTTP-specific contracts and mappings at the HTTP boundary and transport-independent contracts
  with their owning capability. Backend capabilities must remain reusable by HTTP and other consumers.

## File and directory organization

Use the following layouts for new and deliberately restructured code. Group first by ownership,
then by responsibility. Do not organize application or library features in workspace-wide
technical-layer buckets.

- HTTP applications: `src/core/<responsibility>/` for application-wide mechanisms and
  `src/routes/<route>/<responsibility>/` for route-owned code. A route is a cohesive HTTP capability
  (for example `ohlcv`), not necessarily an individual endpoint or HTTP verb.
- Feature-oriented libraries: `src/core/<responsibility>/` for common mechanisms and
  `src/features/<feature>/<responsibility>/` for each cohesive domain capability. Keep read and
  write implementations of the same capability together, with separate composition and APIs
  wherever runtime dependencies differ.
- Small headless applications and single-responsibility infrastructure libraries:
  `src/<responsibility>/`. Introduce feature containers only when multiple independent
  capabilities justify them.
- Use `core/<capability>/<responsibility>/` when a shared mechanism has its own meaningful
  composition boundary or multiple responsibility categories (for example `core/cache/services/`,
  `core/database/repositories/`). Do not use `core/` as a dumping ground.
- Route and feature roots contain only composition modules and supported public entry points as
  needed, apart from local documentation/instructions. Keep app bootstrapping (`main.ts`,
  `app.module.ts`) and library-level public entry points and composition modules at their
  appropriate source root. Composition-only API response registries belong in application-level
  `core/models/`, subject to the type-only exception above; startup configuration such as OpenAPI
  setup belongs in `core/config/` rather than `utilities/`.
  A route normally has its own Nest module; a feature may have no module for pure code, or separate
  modules for distinct dependency graphs. Do not introduce a module solely to fill a directory.
- Responsibility directories are mandatory for implementation files, even in small features.
  Create only directories that contain actual artifacts. Keep responsibility directories flat;
  do not create extra layers or arbitrary subdirectories. Keep unit tests beside their subjects;
  cross-component tests, generated files, scripts and framework/tool configuration follow their
  existing dedicated locations.

### Responsibility directory whitelist

| Directory | Contents |
| --- | --- |
| `controllers/` | Nest HTTP controllers and controller-specific implementation artifacts |
| `services/` | Injectable services and application/use-case orchestration |
| `repositories/` | Persistence implementations and persistence-specific collaborators |
| `clients/` | External or internal API clients |
| `models/` | Contracts, interfaces and types shared by independent consumers |
| `dtos/` | HTTP response contracts: one file per DTO, holding the plain type and its pure `create<Name>Dto` mapper |
| `schemas/` | Validation and persistence schemas |
| `calculations/` | Cohesive framework-independent domain calculations |
| `catalogs/` | Domain catalogs and field definitions |
| `utilities/` | Pure helper functions actually used by multiple classes |
| `config/` | Configuration, validation and startup configuration functions |
| `errors/` | Independently needed error classes |
| `guards/` | Nest guards |
| `interceptors/` | Nest interceptors |
| `pipes/` | Nest pipes |
| `filters/` | Nest exception filters |

- `core/`, `routes/` and `features/` are ownership containers, not responsibility directories.
  Do not create generic `common/`, `shared/`, `helpers/` or `misc/` buckets. Do not invent new
  responsibility categories per feature; changes to this whitelist require explicit agreement.
- Keep private types, schemas, mappings, constants, errors and factories with their owner when
  they are implementation details; extract files only for independent responsibility or actual
  shared use. Use descriptive names and conventional architectural/test suffixes; avoid generic
  filenames such as `utils.ts`, `helpers.ts` and `manager.ts`.
- Do not create empty directories, speculative layers, trivial wrapper files or split cohesive
  implementations merely to reduce file length.

## Class organization and readability

- Follow class member ordering enforced by repository tooling, if configured.
- Group public operations by responsibility and importance. Arrange private methods to support the
  reader, generally progressing from orchestration to implementation details.
- Place related methods near their primary callers where practical. Keep shared helpers near their
  consumers without sacrificing cohesion. Do not sort methods alphabetically merely for consistency.
- Prefer conventional class methods over function-valued properties unless lexical binding is
  required. Preserve field initialization order, decorator semantics, and runtime behavior when
  reorganizing classes.
- Mechanical ordering supports readability but does not replace judgment.

## Execution and external I/O

- Match coordination and persistence guarantees to actual deployment and failure-recovery
  requirements. Add queues or distributed coordination only when those requirements justify them.
- Bound external calls with configured timeouts and cancellation, and classify failures. Retry only
  idempotent operations, with bounded backoff and jitter.
- Bound request rates and concurrency; avoid unbounded fan-out over input collections.

## Enforcement and review

- Use existing lint and architecture tools to enforce supported mechanical rules, including declared
  dependency boundaries and import cycles.
- Review behavioral ownership, feature cohesion, dependency direction, public API scope, semantic
  method ordering, and overall readability.
- Prefer existing tooling over custom checks. Add custom enforcement only when it protects an agreed
  convention and existing tools cannot enforce it adequately. Do not claim a rule is enforced unless
  a repository check actually enforces it.
- Keep architecture checks aligned with file locations, supported entry points, and dependency graphs.

## Implement and review changes

1. Inspect the existing owner, its consumers, and the relevant dependency and module graphs.
2. Make only the restructuring required for the requested behavior or an affected invariant.
   Difficulty alone does not justify broad refactoring or new dependency layers.
3. Apply the target structure to new and restructured code; do not move unrelated files merely to
   comply. When migrating a boundary, update its consumers, supported entry points, aliases, build/generator/test paths,
   local instructions and architecture rules in the same change. Preserve read/write isolation,
   API contracts and shared provider instances. Do not update tooling paths before moving code.
4. Verify observable behavior through public APIs without exposing implementation details for tests.
5. Run affected tests and applicable repository checks. For architecture changes, verify dependency
   boundaries, composition, and resource ownership with available tools.
