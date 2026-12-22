# @agentic-workflow-kit/orchestrator

## 0.7.1

### Patch Changes

- 33fbc87: Refresh the orchestrator runtime dependencies, including the MCP SDK, CLI parser, and retry and timeout utilities.

## 0.7.0

### Minor Changes

- 38bd0e5: Add detached run-event subscriptions across the CLI and MCP product API. Hosts can now create durable
  subscription records with stored filters and cursor state, watch wake signal artifacts, poll with
  acknowledged `events.ndjson:<lineCount>` cursors, and close subscriptions without changing the
  workflow config schema.
- 37b72a7: Add an `orchestrator` pre-PR review mode. In this mode the implementing Codex child stops at the pre-PR checkpoint, writes a review-request packet, and ends its turn with an `awaiting_review` marker instead of self-reviewing or opening the PR. The supervising orchestrator session reviews the diff and replies a canonical `PASS`/`BLOCK` verdict (friendly aliases accepted) via `workflow_child_reply`, which the supervisor uses to resume the same Codex thread — opening the PR on `PASS` or applying findings and re-verifying on `BLOCK`, bounded by `maxLoops`. The review wait is exempt from the no-progress/max-runtime timeouts and instead bounded by the new `orchestrator.childReviewWaitTimeoutMs`; it is fail-closed (`pre_pr_review_blocked`) unless `implement.review.prePr.downgradeTo` (`subagent`/`inline`) is set. Additive and backward-compatible: the default mode stays `auto`, and the external Codex PR review remains the independent final gate. Gated to the `codex-mcp` driver in v1.
- 9f79ae8: Add runtime and workflow config schema version surfaces across the CLI and MCP runtime. The CLI now reports package/runtime metadata and can inspect or explicitly upgrade workflow config schema versions, while the MCP server advertises the package version and exposes runtime/config status and upgrade tools. Legacy `version: 1` workflow configs remain readable and can be upgraded to the semver schema version `0.6.0`; unsupported older or newer semver configs now fail with actionable compatibility messages.

## 0.6.0

### Minor Changes

- 2093dc9: Add configurable agent profiles (model, reasoning, approval policy, sandbox, prompt template, and structured-output contract) with per-dimension budget policy (`wallMs`, `tokens`, `toolCalls`, `failedToolCalls`) and per-task profile bindings. Resolved config reports per-dimension budget enforceability so unsupported controls are visible rather than silently inert.
- 2093dc9: Make autonomous launch defaults conservative and remove a non-functional control:

  - Non-dry-run story launches now require explicit `--yes` / `confirmNonDryRun` approval.
  - `workflow-init` defaults new repos to the conservative `push-only` preset; auto-merge presets are an explicit opt-in.
  - Repo-relative path validation is hardened (absolute and `..`-escaping paths are rejected).
  - The inert `costUsd` budget dimension is removed; configs that set `budget.costUsd` are now rejected by the strict schema.

- 2093dc9: Add contract-backed tracker validation and a tracker migration tool, both surfaced through the CLI/MCP facade with actionable diagnostics. Tracker state remains the single source of truth for story completion.
- 2093dc9: Add a product-first CLI and MCP API facade with a shared result envelope (`ok`, `operation`, `apiVersion`, `project`, `result`, `artifacts`, `warnings`, `next`) and structured error codes. New `workflow_*` operations cover project inspection, run preview, run status/stream/inspect, run report/export, and run control/abort, exposed as both MCP tools and `agentic-workflow-kit` CLI subcommands. Existing tool names are preserved for compatibility.
- 2093dc9: Add a provider-neutral child-session driver boundary: a `childSession` config namespace, neutral child-control MCP tool aliases (`workflow_child_reply`, `workflow_child_interrupt`, `workflow_driver_check`), driver-owned error classification and capability downgrades, and a normalized child-session speed policy (`derive` | `fast` | `standard`). Codex MCP is the single shipped V1 driver; existing `codex_*` aliases and the Codex artifact layout are preserved.

### Patch Changes

- 2093dc9: Harden collaboration and runtime durability:

  - GitHub auto-merge completion requires parent-verified PR, check, review, merge, and branch-cleanup evidence, with recovery driven by real git/`gh` state.
  - Run-state writes are atomic and safe under concurrent tracker claims; malformed artifacts are tolerated on read.
  - API errors carry typed, structured error codes.

  Two intentional limitations are recorded in run evidence rather than hidden: live token telemetry is off (`tokenTelemetryLive: false`), and the structured-output contract is recorded but not enforced (`structuredOutputEnforced: false`).

## 0.5.14

### Patch Changes

- de701da: Improve autopilot supervision observability with nonblocking watch cursors, live session-log metrics, Codex child reply/interrupt MCP controls, safer reply journaling, and worktree tracker ownership fixes.

## 0.5.13

### Patch Changes

- e1fa010: Avoid attaching compatibility merge evidence from an unrelated story when the current story and PR identity come from structured child evidence.

## 0.5.12

### Patch Changes

- 46926ad: Harden autopilot completion evidence parsing, PR-policy blocking, run analysis diagnostics, tracker claim cleanup, live metrics, sparse watch supervision, workflow-configurable watch defaults, and explicit watch override handling.

## 0.5.11

### Patch Changes

- ed8febf: Supervise Codex MCP child sessions through Codex `codex/event` notifications and launch worktree-strategy children from parent-prepared story worktrees.

## 0.5.10

### Patch Changes

- b817ea6: Add Codex plugin smoke coverage and runbook steps for reinstalling over stale plugin caches.

## 0.5.9

### Patch Changes

- dcc3826: Harden workflow-autopilot child startup supervision with a short startup acknowledgement timeout, explicit requested/launched/startup-failed launch states, stale startup duplicate recovery, tracker claim release for unacknowledged startup failures, and analyzer reporting for startup-pending and startup-stale children.

## 0.5.8

### Patch Changes

- a381679: Fix autopilot supervision and analysis for merged child runs by separating supervisor polls from child progress, refreshing completion authority from the base tracker after merged PR evidence, returning MCP run_eligible launch receipts quickly, and reporting stale parent snapshots with per-story merge/review/verification evidence.

## 0.5.7

### Patch Changes

- 9f492bc: Harden workflow-autopilot child supervision and diagnostics by adding split no-progress/wall-clock timeout config, early child lifecycle metadata persistence, completion authority reporting, recovery guard evidence, richer analyze-run child details, and updated child prompt/docs contracts for preflight, review, PR fix batches, and rendered verification fallback.

## 0.5.6

### Patch Changes

- 1ac6358: Remove the redundant Codex fixture root MCP config and keep MCP wiring on the explicit Claude and Codex plugin manifests.
- eb96cd6: Move plugin MCP startup to the published orchestrator package executable and remove checked-in generated MCP bundles.
- 1a97bfd: Harden autopilot recovery analysis, auto-merge completion evidence, runtime artifact dirty checks, and child-session review loop extraction.

## 0.5.5

### Patch Changes

- 9f944ea: Fix Codex plugin MCP startup from consumer repositories by pinning the bundled server command to the installed plugin root and expanding installed-plugin smoke coverage.

## 0.5.4

### Patch Changes

- 8c08549: Use the `mcpServers` manifest shape that Codex Desktop accepts for plugin-bundled MCP servers.

## 0.5.3

### Patch Changes

- 056d62d: Align Codex plugin MCP packaging with current Codex plugin guidance, preserve the active target repo
  cwd for plugin-bundled MCP sessions, and add server-wide MCP instructions for workflow-tool
  selection and launch safety.

## 0.5.2

### Patch Changes

- 3992148: Fix implement-next run analysis telemetry for review loops, PR follow-up, session log paths, and journal timestamps.

## 0.5.1

### Patch Changes

- 36432a8: Harden interactive implement-next review policy docs and extend analyze-run to reconstruct review,
  verification, merge, cleanup, and deterministic timeline summaries from event journals.

## 0.5.0

### Minor Changes

- 01bee94: Add durable child launch records, supervision-lost run analysis, duplicate launch blocking, parent-owned tracker claims, and configurable repo-local worktree directories for orchestrated story runs.

## 0.4.0

### Minor Changes

- dd900f4: Add configurable interactive implement-next review/subagent policy and make analyze-run understand
  compatible interactive implement-next journals.

## 0.3.0

### Minor Changes

- 4aba549: Clarify the planning artifact model and rename the public planning skills.

  BREAKING (plugin surface): the public planning skills are renamed — `plan-product` →
  `define-product`, `plan-architecture` → `design-technical-solution`, and `plan-track` →
  `plan-delivery-track`. The old slash-command names no longer resolve; update any saved prompts or
  automation that invoked them. The execution skills (`workflow-init`, `implement-next`,
  `workflow-autopilot`) are unchanged.

  New artifact model with one owner per altitude:
  `PRD → technical solution (when complex) → delivery tracker + story briefs → detailed story spec →
implementation plan → code`. `define-product` writes the PRD, `design-technical-solution` adds a
  high-level technical solution gate for complex work, `plan-delivery-track` emits the tracker plus
  lightweight story briefs, and `implement-next` now expands a brief into a detailed technical story
  spec (blocking on unresolved technical questions) and an implementation plan before writing code.
  Adds story-brief, detailed-story-spec, and technical-solution contracts and templates.

  Detailed specs and implementation plans now resolve from the configured `paths.specsDir` /
  `paths.plansDir` (defaults `docs/specs` / `docs/plans`) instead of a hardcoded directory, keeping
  per-repo artifact locations declarative.

  BREAKING (templates): the `standalone-spec` and `delta-spec` templates are removed; new trackers
  link story briefs. Existing trackers that link a detailed spec directly — including legacy
  `see <ID> + [delta](path)` rows — remain valid and are read as the detailed spec by `implement-next`.

  The `@agentic-workflow-kit/orchestrator` runtime and CLI are functionally unchanged; this minor
  bump versions the shared release so the Claude/Codex plugin surface and the published CLI stay in
  lockstep.

## 0.2.1

### Patch Changes

- 7f40c06: Clarify Codex PR review gates as reaction/comment based signals and pass the resolved PR policy into child-session prompts.

## 0.2.0

### Minor Changes

- f7edcb5: Add a bundled MCP runtime for plugin installs, exposing orchestrator operations as MCP tools while preserving the standalone CLI.
