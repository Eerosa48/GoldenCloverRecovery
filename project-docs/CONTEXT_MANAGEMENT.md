# Context management and recovery

Golden Clover Recovery 2.0 · Windows Codex desktop · 2026-12-14

**Decision on 2026-12-14 · Recovery-first workflow adopted.** The project owner and ChatGPT agreed to close this initiative after the [initial assessment](https://github.com/Eerosa48/GoldenCloverRecovery/blob/873e24872590dde66d57ef414f59a866f5023426/project-docs/CONTEXT_MANAGEMENT.md) and local pilot. Retain native automatic compaction, permanent milestone and handoff procedures, and the optional project recovery reminder. The owner authorized publication to `develop` for ChatGPT's independent review. The [website roadmap](ROADMAP.md) remains at Phase 1, Step 1.3.

**Numerical monitoring remains experimental and disabled.** Further development of context measurement, threshold notifications and unattended thread creation is deferred indefinitely. There is no scheduled follow-up. The offline helper is retained for synthetic tests only. No monitoring, notification or thread-creation hook is registered. The owner controls any thread transition.

| Component | Project files | Result |
|---|---|---|
| 1. Permanent procedures | [AGENTS.md](../AGENTS.md) | Added milestone, handoff, recovery and measurement rules. They apply even if the hook is unavailable. |
| 2. Recovery | [Project hook](../.codex/hooks.json) and [PowerShell handler](../scripts/context/Restore-ProjectContext.ps1) | One synchronous `SessionStart` handler for `compact`. Synthetic tests passed. Owner trust and live checks remain outstanding. |
| 3. Closed measurement pilot | [Offline comparison](../scripts/context/Compare-ContextSample.ps1) | The manual test suite uses synthetic samples in memory. No telemetry hook, event subscription, percentage output or alert. No eligible live pairs. |
| Repeatable validation | [Local tests](../scripts/context/Test-ContextManagement.ps1) | Exercises configuration, recovery and comparison logic using synthetic inputs. Never registered as a hook. |

## Milestone procedure

| When | Action |
|---|---|
| A task or validation milestone is reached | Document the result, checks, gaps and next safe step. Keep [project status](PROJECT_STATUS.md) current during authorized documentation work. Use the conversation for read-only tasks. |
| Manual or automatic compaction occurs | Follow [AGENTS.md](../AGENTS.md) and recheck the instructions, Git state, pending operations and owner authorization before resuming. This applies even when the hook is unavailable. |
| A transition would help, especially between major phases | Prepare the concise handoff described below and recommend a fresh thread in the same local project. The owner decides when to open it. |
| The next action needs approval | Record the boundary and stop. A new thread or phase never grants authority. |

No percentage reading or regular owner monitoring is required. Never estimate utilization or substitute cumulative consumption.

## Evidence and limits

### Verified on the installed system

The baseline predates the local implementation. The CLI version, hooks feature and absence of usage fields in the current desktop metadata were checked again during the pilot.

| Read-only check | Result | Limit of the finding |
|---|---|---|
| Windows package manifest and bundled executable | Codex desktop `26.1209.5187.0` (x64), Codex CLI `0.177.4`, PowerShell `7.7.0` | A desktop version and a CLI version identify different components. Recheck after upgrades. |
| CLI feature listing and help | Hooks reported stable and enabled. App Server tooling present. | Tested the handler outside Codex only. No server was started or attached. |
| Project configuration paths | The project had no `.codex/hooks.json` or `.codex/config.toml` at baseline. Only the hooks file was added there. | No global configuration or trust changes. |
| Current desktop thread metadata, with turns and outputs excluded | The thread can be identified. The response provided no context count, capacity or percentage. | No trustworthy numerical utilization was obtained through this interface. |
| Automatic compaction | The assessment resumed after compaction. Codex rechecked [contributor instructions](../AGENTS.md), [project status](PROJECT_STATUS.md), branch, working tree and production comparison. | The trigger percentage and execution of any recovery hooks were unobserved. |
| Desktop thread creation interface | The available tool accepts a project target, local environment, title and opening prompt. Its use requires an explicit user request. | Interface inspected only. No thread was created and no transfer of permissions was tested. |

### Documented mechanisms

The following capabilities come from OpenAI documentation and the bundled CLI version's published source. End-to-end behavior in this desktop installation still requires live verification.

| Mechanism | What it provides | Practical limit |
|---|---|---|
| [Desktop commands](https://learn.chatgpt.com/docs/reference/slash-commands) | `/status` shows context usage where available. `/compact` requests manual compaction. | Account usage, billing and rate limits measure different things. The workflow does not depend on the display. |
| [Automatic compaction settings](https://learn.chatgpt.com/docs/config-file/config-reference) | `model_auto_compact_token_limit` sets a token limit. `model_post_turn_compact_threshold_percent` can compact after a final response at one percentage of usable context. Zero or unset disables that extra check. | Ordinary automatic limits still apply, including mid-turn. A configured 90% would trigger compaction and could preempt a handoff. Leave both settings unchanged. |
| [App Server](https://learn.chatgpt.com/docs/app-server) | A connected client can receive `thread/tokenUsage/updated` events for an active thread. | A metadata read does not subscribe to events. No supported passive connection to the running desktop conversation was established. Starting another server would not establish access by itself. |
| [Hooks and local metadata](https://learn.chatgpt.com/docs/hooks) | Structured event, working directory, model and session fields, with event-specific thread, turn or request fields. | A session can include subagents. A transcript path may be absent and the transcript format is unstable. Avoid history files, private databases and screen scraping. |
| [Desktop notifications](https://learn.chatgpt.com/docs/notifications) | Native alerts cover events such as task completion, questions and approval requests. | No configurable three-level context alert was identified. Delivery of a hook warning as a Windows notification remains unverified. |

## Measurement pilot findings (closed)

**Unverified.** A fresh metadata-only read matched the current desktop thread and returned no token usage or window capacity. The request hook schema has no usable window field. There was no trustworthy request count and native reading for the same checkpoint. **Zero eligible pairs means accuracy cannot be measured.** A desktop display alone would provide no independent candidate to compare. The pilot did not inspect transcripts, start a competing client or collect live traffic.

1. **Request hook evaluated offline.** The [0.177.4 request schema](https://github.com/openai/codex/blob/rust-v0.177.4/codex-rs/hooks/schema/generated/model-request.command.input.schema.json) provides optional usage per attempt through `PostModelRequest`. Consider only completed, ordinary `sampling` for the intended root thread. Exclude failed or cancelled attempts, retries, subagents and compaction work. A request count alone supplies no usable window capacity. Never sum attempts or assume a model's advertised maximum.
2. **App Server evaluated from its protocol only.** The [event schema](https://github.com/openai/codex/blob/rust-v0.177.4/codex-rs/app-server-protocol/schema/json/v2/ThreadTokenUsageUpdatedNotification.json) distinguishes the latest count from cumulative consumption. A usable window can be absent. The project has no connection to this event stream.

The [engine can populate the latest count with an estimate](https://github.com/openai/codex/blob/rust-v0.177.4/codex-rs/core/src/session/mod.rs#L6368-L6397). The [terminal display adjusts for a baseline](https://github.com/openai/codex/blob/rust-v0.177.4/codex-rs/tui/src/token_usage.rs#L58-L65). The desktop calculation remains unverified. If the measurement's origin, freshness, thread, model or usable capacity is uncertain, report **unknown**. A sample may skip levels or arrive after compaction. No guaranteed advance warning is possible.

### Offline diagnostic pilot

`Compare-ContextSample.ps1` accepts a sanitized request, an independent checkpoint, a cycle label and an in-memory set of seen request aliases. The tests use synthetic aliases throughout. No files are written. Never feed transcripts, raw hook payloads or credentials into the test. A live source for the following inputs is still missing.

- The checkpoint must establish the expected root thread, turn, request and model separately. A shared session identifier is insufficient. Reject subagent markers, retries, non-sampling requests, failed attempts and mismatches.
- A caller must establish freshness and the compaction cycle. The hook schema supplies no cycle label or guarantee of recency. Invalidate previous references on compaction or a model change. Maintain a separate seen set for each thread and cycle. Reject stale, duplicate or unpaired samples. The helper cannot identify a stale pair if both inputs incorrectly assert the same checkpoint.
- Only compare an eligible request total to an independently verified usable window and a simultaneous **used** percentage displayed as a whole number. Missing, invalid or ambiguous inputs yield `Unknown`. The helper returns `Duplicate`, `WithinRounding` or `Different` for other cases. Agreement means strictly less than half a percentage point of difference. Exact ties are inconclusive. A match cannot prove that the desktop counts the same tokens.
- Synthetic comparisons validate these rules only. The pilot made no measurement of real desktop utilization, model switches or post-compaction accuracy. The historical 70%, 80% and 90% proposals have no operational effect.

## Project recovery hook

The [Codex hook contract](https://learn.chatgpt.com/docs/hooks) delivers `SessionStart` with source `compact` before the next root request, including a mid-turn continuation. The handler provides instructions. Codex must actually perform the checks. No hook can establish that an owner approved an action.

1. The only registration uses `^compact$`, a five-second timeout and a synchronous Windows override. It runs `pwsh.exe` without a profile or interactive input. The non-Windows command is a no-op. Use a trusted local checkout opened at its root with a normal `.git` directory. Starting in a subdirectory or a linked worktree skips this launcher.
2. The launcher checks for `.git/HEAD` and the expected script. It compares the script's SHA-256 with the two reviewed variants for LF and CRLF checkouts before invoking it. Missing or mismatched files skip execution. This check does not replace trusting the project, executables and hook definition.
3. The script reads a single bounded UTF-8 JSON input from stdin (maximum 8,192 characters). It checks the exact event, source, session presence, process and event directories, and `refs/heads/develop` through read-only Git. It skips ambiguous Git overrides, duplicate keys, subagent markers and invalid input. The [input schema](https://github.com/openai/codex/blob/rust-v0.177.4/codex-rs/hooks/schema/generated/session-start.command.input.schema.json) lacks a separate root thread ID. Routing relies on Codex's root compaction event and this hook never associates state with an identity.
4. On success it emits one [structured response](https://github.com/openai/codex/blob/rust-v0.177.4/codex-rs/hooks/schema/generated/session-start.command.output.schema.json) with fixed `additionalContext`. It never opens the supplied transcript path, includes input in the reminder, records user content, requests another turn, edits files, grants approvals or changes Git state. Invalid input produces no reminder. Missing executables, timeouts or trust failures may produce a host warning. Follow the permanent instructions regardless.

**Deliberately unregistered.** `PreCompact` and `PostCompact` distinguish manual and automatic triggers. There is no stored measurement to invalidate. `Stop` may be missed on interruption. `PostModelRequest` is diagnostic, and `UserPromptSubmit` would receive user text. None is needed for the fixed reminder. Startup, resume, clear and fork events are excluded.

### Enable, disable and roll back

1. **Review before enabling.** Inspect the command and its script together, including the paths, hashes, and resolution of `pwsh.exe` and `git.exe`. Run the synthetic checklist below. Open the intended root on `develop`. Keep existing sandbox and approval settings.
2. **Enable only after owner review.** Use Codex's hook review interface for the project. Look for **Settings > Hooks** if offered, or use [`/hooks` in the CLI](https://learn.chatgpt.com/docs/hooks) for a CLI session. Verify the exact source, `SessionStart` matcher and command before trusting that single entry. Confirm discovery in the target client. CLI trust alone does not demonstrate desktop delivery. Reload the project or start a fresh same-project chat manually if needed.
3. **Disable.** Leave the entry untrusted or disable just this project hook in the same interface. Reload and verify that the entry is inactive. Milestone handoffs and native compaction continue. No background process or state directory needs cleanup.
4. **Rollback.** Disable first. For an authorized removal, remove only this registration and its three dedicated scripts, preserving any later changes. Remove the hook reference from the instructions and update the workflow documentation. The milestone rules can stand alone. For a full reversal, compare against [873e248](https://github.com/Eerosa48/GoldenCloverRecovery/commit/873e24872590dde66d57ef414f59a866f5023426) and reverse only the reviewed workflow edits on `develop`. Never reset the checkout or discard unrelated changes. Publication requires explicit authorization.

**Maintenance and portability.** Recheck the hook contract, trust, delivery and timing after desktop or CLI updates. For a deliberate script change, review the code first. The test checks both UTF-8 line endings and reports the recomputed hashes on mismatch. Update the pins only for approved content, rerun validation and review the changed hook definition again. Another project would need its own root, branch, instruction paths, script review and trust. No other project inherits this configuration.

## Handoff and recovery

At a safe milestone, Codex records progress in the active conversation. Before a transition, prepare a concise handoff. The hook cannot reconstruct a narrative after an interruption. Include only information needed to resume.

- Current phase and step, last authorized objective, remaining boundaries and approvals still needed.
- Branch and commit, staged and unstaged work, relevant untracked changes and any operation whose result is uncertain.
- Completed work, checks and results, untested paths, blockers, outstanding decisions and next safe action.
- Links to the reviewed revision and relevant shared documents. Clearly label local work that ChatGPT cannot yet see.

After compaction or a fresh start, reread [AGENTS.md](../AGENTS.md) and the required project documents. Verify the checkout, `develop`, working tree and applicable authorization. Resolve partial results before retrying any consequential action. Pause if scope or ownership is ambiguous. Keep one active writer in the checkout.

**Owner-led transition.** Give the owner a short continuation prompt for a fresh chat in the same project and local checkout. [Desktop commands](https://learn.chatgpt.com/docs/reference/slash-commands) offer `/new` where available. Keep private content out of [deep links](https://learn.chatgpt.com/docs/reference/commands). The new thread begins with read-only verification of the handoff. Preserve the current branch and any local work. Never create a thread, branch or worktree automatically.

Keep [PROJECT_STATUS.md](PROJECT_STATUS.md) as the shared progress record. Update it only during authorized documentation work. ChatGPT independently reviews published revisions, Codex validates authorized changes and the owner controls scope and release. No automatic Git writes, pushes, production changes or approval overrides.

## Security, costs and alternatives

| Consideration | Safeguard or trade-off |
|---|---|
| Data minimization | Validate the exact project, branch and root thread. Ignore ambiguous events. Never log raw hook input, transcripts, user text, assistant output, credentials or customer data. Follow [SECURITY.md](SECURITY.md). |
| Local state | The reminder is stateless. Synthetic measurement aliases exist only in the test process. No logs, raw payloads or persistent monitoring state are needed. |
| Command safety | Use fixed reviewed commands, bounded execution and predefined messages. Never execute input as code or insert untrusted text into developer instructions. Monitoring failures must leave native recovery and approval controls intact. |
| Estimated incremental cost | Assuming the existing tools and subscription, expect **$0 in additional software purchases and $0 in fixed monthly infrastructure**. No paid service or external monitoring endpoint. Review time, model usage for summaries and validation effort remain unpriced. Any new charge requires approval. |
| Resource use | One short-lived launch per matching event. No polling, scheduled task or resident service. Per-request PowerShell startup could add latency, another reason to leave measurement unregistered. |
| Alternatives | Native checkpoints alone have the lowest overhead and remain the fallback. Defer a custom App Server client due to connection, permission and maintenance risks. Avoid transcript parsing and continuous monitoring. |
| Maintenance and rollback | Recheck schemas, hook trust and delivery after relevant desktop, CLI or model changes. Disable the hook if behavior drifts and return to milestone checkpoints. |

## Verification record — 2026-12-14

From the reviewed project root on Windows `develop`, run the following command with the tested PowerShell 7.7 and Git available. It checks the registration and hashes, invokes the handler directly with synthetic inputs and runs the offline comparisons. It does not start Codex or require hook trust.

```powershell
pwsh.exe -NoLogo -NoProfile -NonInteractive -File ./scripts/context/Test-ContextManagement.ps1
```

| Check | Observed result |
|---|---|
| Repeatable recovery tests | 18 passed. Two valid payloads returned the same reminder without echoing fixture values. Sixteen silent cases covered invalid, oversized and duplicate-key input, other sources, wrong event, wrong directory, missing session value and a subagent marker. |
| Repeatable diagnostic tests | 21 passed. Synthetic cases covered agreement, disagreement, rounding ties, missing or invalid data, duplicates, stale turns and requests, thread and model changes, retries, cancellation, failure, compaction and a cycle change. |
| Additional schema checks | All three PowerShell files parsed. The registration's `hooks` object passed the [0.177.4 HooksToml schema](https://github.com/openai/codex/blob/rust-v0.177.4/codex-rs/core/config.schema.json). A synthetic input and actual handler response passed the corresponding versioned SessionStart schemas. |
| Additional launcher checks | The reviewed command passed five positive launches each through Command Prompt and PowerShell. Both skipped an unrelated trigger, a subdirectory launch and a deliberately mismatched digest. Five isolated checks covered a simulated wrong branch, detached HEAD, Git failure and two Git environment overrides. No branch switches. |
| Local timing sample | At final validation, Command Prompt launches took 405–448 ms and PowerShell launches 581–612 ms, within the five-second timeout. An earlier batch of 100 synthetic in-process comparisons took 357 ms. These timings exclude desktop dispatch and live measurement. |
| Environment warning | Sandboxed PowerShell printed an `InitializeDefaultDrives` warning on stderr even with an empty command. Direct recovery tests checked for any additional stderr. No additional errors or unexpected stdout were observed. |

### Outstanding review and optional desktop checks

- **Independent review.** ChatGPT should review the published eight-file revision on `develop`, confirm that only the recovery reminder is registered and verify production preservation.
- **Owner interaction required for the reminder.** To use the optional hook, trust only the reviewed project entry. In a harmless read-only task, note a completed check and a pending approval. Use `/compact` where available, then request a status recap. Verify hook delivery separately from the quality of the recap. The recap should identify scope, branch, changes and the pending approval without repeating completed actions.
- **New conversation may be needed.** If the client requires it for discovery, manually open a fresh chat in the same local project. Verify that startup and resume do not trigger the compact reminder. Observe the next natural automatic compaction, including a mid-turn continuation when possible. Do not consume context deliberately to force it.
- **Fallback.** Disable the entry, reload and confirm that the permanent checklist still works. A forced host timeout, real hook trust, automatic delivery and a desktop rollback have not been tested here.
- **Closure.** These checks concern the optional recovery reminder. The milestone procedure stands independently. No measurement calibration, threshold notification or unattended thread work is pending.
