# DSA GroupPilot — ZeroClaw Render pilot

This is a **public, non-production pilot repository** for evaluating ZeroClaw as an alternative agent runtime. No production services or credentials are connected.

## Included

- ZeroClaw v0.9.1 Linux x86_64 musl release, fetched and checksum-verified during the Docker build.
- Six DSA skills carried over from the Hermes-based project: DSA tutor, problem solver, code reviewer, revision coach, contest coach, and learning analyst.
- NVIDIA NIM provider configuration.
- A separate Telegram channel alias named `pilot`, initially **disabled**.
- A locked, read-only risk profile with all agent tools denied.
- Group mention-only handling and per-user sessions, with administrator and group IDs retained as placeholders.

## Security — important for this public repository

Do not commit API keys, Telegram bot tokens, database URLs, real Telegram user/group IDs, student data, chat history, or runtime state. The tracked configuration contains replacement placeholders for the Telegram administrator and authorized group. Configure real IDs only in a private deployment-specific copy; never make them part of this public repository.

Set secrets directly in Render's Environment page, not in Git:

| Variable | Purpose |
| --- | --- |
| `ZEROCLAW_providers__models__custom__nvidia__api_key` | Newly rotated NVIDIA NIM API key |
| `ZEROCLAW_channels__telegram__pilot__bot_token` | Token for a new, separate BotFather test bot |
| `ZEROCLAW_channels__telegram__pilot__enabled` | Keep `false` until both secrets and access controls are reviewed |

Never reuse the existing production Telegram bot token.

## Known limitations

1. **Render Free has no persistent disk.** Local session history and memory files can be lost when Render restarts, spins down, or replaces the instance. This is not a production data store.
2. Hermes `state.db` conversation history is not imported automatically.
3. The Hermes-specific DSA learning-tools MCP bridge is intentionally not migrated: its trusted per-turn session identity mechanism has no verified equivalent in this pilot.
4. Agent tool execution is disabled by the locked risk profile. Do not loosen it until a separate threat-model and authorization review is complete.
5. The Telegram channel is disabled by default. Do not enable it until the admin/group placeholders are set in a private deployment copy and a new test bot has been configured.
6. The optional Cloudflare keepalive source is not deployed. Do not deploy it to the existing production Worker.

## Deployment

The root `render.yaml` defines one Render **Free** web service in Singapore. The Docker build fetches the official pinned ZeroClaw release, verifies its SHA-256, and copies the tracked config and six skills into the image. Automatic deploys are disabled; start deployments manually after reviewing changes.

## Verification status

- Configuration and six skill files are tracked directly in this repository.
- ZeroClaw release checksum is pinned in the Dockerfile.
- First Render build failed because the initial source-bundle transport did not match the checked ZIP checksum; that transport has been removed from the corrected branch.
- Corrected Docker image build, live Render deploy, RAM benchmark, Telegram end-to-end test, and restart-recovery test remain unverified.
