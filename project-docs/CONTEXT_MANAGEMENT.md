# Context management assessment

Golden Clover Recovery 2.0 · Windows Codex desktop · 2026-12-14

**Assessment complete. Implementation awaits review and approval by ChatGPT and the project owner.** This document records findings and a proposed pilot. It grants no permission to install hooks, edit instructions or configuration, create a thread, or advance the [website roadmap](ROADMAP.md).

**Recommendation.** Keep native automatic compaction. First make it easy to resume safely after any interruption. Use short handoffs at natural checkpoints and test one recovery hook. Consider percentage alerts separately, only if a supported measurement agrees with the desktop for the active conversation. The owner should be able to rely on checkpoints even when no percentage is available.

## Evidence and limits

### Verified on the installed system

| Read-only check | Result | Limit of the finding |
|---|---|---|
| Windows package manifest and bundled executable | Codex desktop `26.1209.5187.0` (x64), Codex CLI `0.177.4`, PowerShell `7.7.0` | A desktop version and a CLI version identify different components. Recheck after upgrades. |
| CLI feature listing and help | Hooks reported stable and enabled. App Server tooling present. | No custom hook ran and no server was started or attached. |
| Project configuration paths | No project `.codex/hooks.json` or `.codex/config.toml` found. | No conclusions about personal or system configuration. |
| Current desktop thread metadata, with turns and outputs excluded | The thread can be identified. The response provided no context count, capacity or percentage. | No trustworthy numerical utilization was obtained through this interface. |
| Automatic compaction | The assessment resumed after compaction. Codex rechecked [contributor instructions](../AGENTS.md), [project status](PROJECT_STATUS.md), branch, working tree and production comparison. | The trigger percentage and execution of any recovery hooks were unobserved. |
| Desktop thread creation interface | The available tool accepts a project target, local environment, title and opening prompt. Its use requires an explicit user request. | Interface inspected only. No thread was created and no transfer of permissions was tested. |

### Documented mechanisms

The following capabilities come from OpenAI documentation and the bundled CLI version's published source. End-to-end behavior in this desktop installation still requires a pilot.

| Mechanism | What it provides | Practical limit |
|---|---|---|
| [Desktop commands](https://learn.chatgpt.com/docs/reference/slash-commands) | `/status` shows context usage where available. `/compact` requests manual compaction. | Use the display for spot checks during calibration. Account usage, billing and rate limits measure different things. |
| [Automatic compaction settings](https://learn.chatgpt.com/docs/config-file/config-reference) | `model_auto_compact_token_limit` sets a token limit. `model_post_turn_compact_threshold_percent` can compact after a final response at one percentage of usable context. Zero or unset disables that extra check. | Ordinary automatic limits still apply, including mid-turn. A configured 90% would trigger compaction and could preempt a handoff. Leave both settings unchanged. |
| [App Server](https://learn.chatgpt.com/docs/app-server) | A connected client can receive `thread/tokenUsage/updated` events for an active thread. | A metadata read does not subscribe to events. No supported passive connection to the running desktop conversation was established. Starting another server would not establish access by itself. |
| [Hooks and local metadata](https://learn.chatgpt.com/docs/hooks) | Structured event, working directory, model and session fields, with event-specific thread, turn or request fields. | A session can include subagents. A transcript path may be absent and the transcript format is unstable. Avoid history files, private databases and screen scraping. |
| [Desktop notifications](https://learn.chatgpt.com/docs/notifications) | Native alerts cover events such as task completion, questions and approval requests. | No configurable three-level context alert was identified. Delivery of a hook warning as a Windows notification remains unverified. |

## Can the thresholds be measured automatically?

**Possibly, at discrete events.** Two official sources merit evaluation. Neither has demonstrated an exact, continuous desktop percentage here.

1. **Try the request hook first.** The [0.177.4 request schema](https://github.com/openai/codex/blob/rust-v0.177.4/codex-rs/hooks/schema/generated/model-request.command.input.schema.json) provides optional usage per attempt through `PostModelRequest`. Consider only completed, ordinary `sampling` for the intended root thread. Exclude failed or cancelled attempts, duplicate retries, subagents and compaction work. A request count alone supplies no usable window capacity. Never sum attempts or assume a model's advertised maximum.
2. **Consider App Server only if safe access is demonstrated.** The [event schema](https://github.com/openai/codex/blob/rust-v0.177.4/codex-rs/app-server-protocol/schema/json/v2/ThreadTokenUsageUpdatedNotification.json) gives a candidate raw ratio of `100 × tokenUsage.last.totalTokens / tokenUsage.modelContextWindow` for a fresh, matching event with a positive window. Exclude cumulative `tokenUsage.total.totalTokens`. Do not add cached tokens again. Keep request and server samples separate.

The [engine can populate the latest count with an estimate](https://github.com/openai/codex/blob/rust-v0.177.4/codex-rs/core/src/session/mod.rs#L6368-L6397). The [terminal display adjusts for a baseline](https://github.com/openai/codex/blob/rust-v0.177.4/codex-rs/tui/src/token_usage.rs#L58-L65). The desktop calculation remains unverified. If the measurement's origin, freshness, thread, model or usable capacity is uncertain, report **unknown**. A sample may skip levels or arrive after compaction. No guaranteed advance warning is possible.

### Proposed responses, pending approval

| Latest validated utilization or event | Codex action |
|---|---|
| Below 70% | Continue authorized work normally. |
| 70% to below 80% | Assess remaining complexity and choose a safe stopping point. |
| 80% to below 90% | Prepare the handoff at the next safe checkpoint. |
| 90% or higher | Preserve progress, avoid starting lengthy work and recommend a fresh thread. Check the outcome of any operation already in progress. |
| Unknown | Use task milestones and completed validation steps. Omit numerical claims. |
| Manual or automatic compaction | Discard stale readings, revalidate instructions and unfinished work, and wait for a fresh sample. |
| Phase completion | Recommend a fresh thread for the next phase. Further work still requires authorization. |

Issue only the highest applicable advisory when several levels are crossed at once. Suppress repeats within the same thread and compaction cycle. After a model change, suspend numerical warnings until the new window and measurement have been validated.

## Proposed configuration and scripts

These names describe a possible implementation for review. No files have been created for the pilot. Prefer a trusted project-only `.codex/hooks.json`. For the first pilot, register only `SessionStart` with the `compact` matcher. Use `commandWindows` to invoke a fixed script with `pwsh -NoProfile -NonInteractive`, a short timeout and structured JSON input and output. Review the hook definition and the referenced script separately before trusting either. Avoid global settings.

| Proposed component | Event | Intended behavior |
|---|---|---|
| `Restore-ProjectContext.ps1` — first pilot | `SessionStart` with source `compact` | Return a short, fixed `additionalContext` reminder before the next root request, even during a turn. Codex rechecks the project and scope. Consider startup and resume separately. |
| Optional checkpoint handling | `PreCompact` and `PostCompact` with trigger `manual` or `auto` | Before compaction, mark any saved reading as unusable. Afterward, reset alert levels for the new cycle. Never delay compaction to generate a summary. Omit these hooks if recovery alone suffices. |
| `Measure-ContextUsage.ps1` — separate pilot | `PostModelRequest` | Examine only eligible numeric samples and record minimal local state. This hook is diagnostic and cannot inject instructions or block a request. |
| `Show-ContextAdvisory.ps1` — only after calibration | `Stop`, optionally `UserPromptSubmit` | Surface one fixed warning through `systemMessage` at an eligible event. A pending reminder could reach Codex on the next prompt. Never force another turn or parse the user's text or last response. |

The [hook contract](https://learn.chatgpt.com/docs/hooks) defines the supported inputs and outputs. The four recovery and end-of-turn events alone supply no context percentage. An interrupted turn might never reach `Stop`.

## Handoff and recovery

At a safe milestone, Codex would draft a concise handoff in the active conversation. A script can flag a checkpoint but cannot guarantee a complete narrative before an interruption. Include only information needed to resume.

- Current phase and step, last authorized objective, remaining boundaries and approvals still needed.
- Branch and commit, staged and unstaged work, relevant untracked changes and any operation whose result is uncertain.
- Completed work, checks and results, untested paths, blockers, outstanding decisions and next safe action.
- Links to the reviewed revision and relevant shared documents. Clearly label local work that ChatGPT cannot yet see.

After compaction or a fresh start, reread [AGENTS.md](../AGENTS.md) and the required project documents. Verify the checkout, `develop`, working tree and applicable authorization. Resolve partial results before retrying any consequential action. Pause if scope or ownership is ambiguous. Keep one active writer in the checkout.

**Thread creation is feasible on explicit request.** Target the same project and local checkout. The opening prompt should restore context, verify safeguards and stop for authorization if needed. [Desktop commands](https://learn.chatgpt.com/docs/reference/slash-commands) offer `/new` where available, and a [local chat deep link](https://learn.chatgpt.com/docs/reference/commands) can prefill a prompt. Avoid private content in URLs. A fork retains history. App Server `thread/start` alone does not establish desktop project placement. No unattended creation, new branch or worktree is proposed.

Keep [PROJECT_STATUS.md](PROJECT_STATUS.md) as the shared progress record. Update it only during authorized documentation work. ChatGPT independently reviews published revisions, Codex validates authorized changes and the owner controls scope and release. No automatic Git writes, pushes, production changes or approval overrides.

## Security, costs and alternatives

| Consideration | Proposed safeguard or trade-off |
|---|---|
| Data minimization | Validate the exact project, branch and root thread. Ignore ambiguous events. Never log raw hook input, transcripts, user text, assistant output, credentials or customer data. Follow [SECURITY.md](SECURITY.md). |
| Local state | Start with a stateless reminder. If necessary, isolate short-lived numerical state and warning flags by thread outside Git with user-only access. Expire stale state and discard corrupt or mismatched records. |
| Command safety | Use fixed reviewed commands, bounded execution and predefined messages. Never execute input as code or insert untrusted text into developer instructions. Monitoring failures must leave native recovery and approval controls intact. |
| Estimated incremental cost | Assuming the existing tools and subscription, expect **$0 in additional software purchases and $0 in fixed monthly infrastructure**. No paid service or external monitoring endpoint. Review time, model usage for summaries and validation effort remain unpriced. Any new charge requires approval. |
| Resource use | Short-lived local processes only. No polling, scheduled task or resident service. PowerShell startup on every request could add latency. Measure it before retaining that hook. |
| Alternatives | Native checkpoints alone have the lowest overhead and remain the fallback. Defer a custom App Server client due to connection, permission and maintenance risks. Avoid transcript parsing and continuous monitoring. |
| Maintenance and rollback | Recheck schemas, hook trust, calibration and delivery after relevant desktop, CLI or model changes. Disable the pilot if behavior drifts, remove only its approved local state and return to native checkpoints. |

## Implementation and validation plan

Each stage is proposed. ChatGPT and the project owner must review and approve the approach before implementation. Use synthetic inputs and an explicitly authorized test conversation. Keep the existing [approved decisions](DECISIONS.md) in force.

1. **Recovery first.** Review the handoff format and one project-scoped recovery hook. Test manual and automatic compaction, including a mid-turn continuation. Verify that instructions, unfinished changes, approval limits and outstanding checks survive without replaying operations.
2. **Measurement pilot.** Compare fresh request samples and a verified usable window against native context readings at matching checkpoints before and after compaction. Check model changes, retries, stale data and missing counts. If provenance or agreement within the display's rounding cannot be demonstrated, keep numerical alerts disabled.
3. **Alert tests.** Exercise synthetic values just below, at and above 70%, 80% and 90%, jumps across levels, repeated samples, concurrent threads and interruptions. Require only the highest applicable warning, at most once per level per cycle, with no cross-thread leakage, invented percentages or extra model turns. Verify visible delivery and record actual overhead.
4. **Recovery and rollback drill.** Simulate invalid input, a timeout and unavailable state. Verify normal operation without the hooks. With a separate explicit request, check that a fresh thread opens in the same project on `develop`, preserves existing work and waits at the authorization boundary.

**Review decision requested.** Consider the recovery pilot first. Decide separately whether the benefit of automatic alerts justifies a measurement pilot. No pilot, threshold policy, configuration change or script is approved by this assessment.
