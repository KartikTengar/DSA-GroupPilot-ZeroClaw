# DSA GroupPilot — ZeroClaw Render pilot

This is a **public, non-production pilot repository** for evaluating ZeroClaw as an alternative agent runtime. No production services or credentials are connected.

## Included

- ZeroClaw v0.9.1 Linux x86_64 musl release, fetched and checksum-verified during the Docker build.
- Six DSA skills carried over from the Hermes-based project: DSA tutor, problem solver, code reviewer, revision coach, contest coach, and learning analyst.
- NVIDIA NIM provider configuration.
- A separate Telegram channel alias named `pilot`, initially **disabled**.
- A locked, read-only risk profile with all agent tools denied.
- Group mention-only handling and per-user sessions, with administrator and group IDs retained as placeholders.

The source bundle is stored as base64 text segments (`source-bundle.zip.b64.01` through `.10`) because the GitHub upload path used for this pilot accepts text blobs. The Dockerfile reconstructs the archive and verifies its SHA-256 before extracting it.

To reconstruct the original ZIP locally:

```sh
cat source-bundle.zip.b64.* | base64 -d > dsa-grouppilot-zeroclaw-render-free.zip
sha256sum dsa-grouppilot-zeroclaw-render-free.zip
```

Expected SHA-256:

```
1255604a00c2c90e85abb260af9474d6c12577058b6fb8c88fbc5dc16aa8e0b2
```

## Security — important for this public repository

Do not commit API keys, Telegram bot tokens, database URLs, real Telegram user/group IDs, student data, chat history, or runtime state. The config contains explicit replacement placeholders for the Telegram administrator and authorized group. Configure real IDs only in a private deployment-specific copy; never make them part of this public repository.

Set secrets directly in Render's Environment page, not in Git:

| Variable | Purpose |
| --- | --- |
| `ZEROCLAW_providers__models__custom__nvidia__api_key` | Newly rotated NVIDIA NIM API key |
| `ZEROCLAW_channels__telegram__pilot__bot_token` | Token for a new, separate BotFather test bot |
| `ZEROCLAW_channels__telegram__pilot__enabled` | Keep `false` until both secrets and access controls are reviewed |

Never reuse the existing production Telegram bot token.

## Known limitations

1. **Render Free has no persistent disk.** Local session history and memory files can be lost on spin-down, restart, or redeploy. This is not a production data store.
2. Hermes `state.db` conversation history is not imported automatically.
3. The Hermes-specific DSA learning-tools MCP bridge is intentionally not migrated: its trusted per-turn session identity mechanism has no verified equivalent in this pilot.
4. Agent tool execution is disabled by the locked risk profile. Do not loosen it until a separate threat-model and authorization review is complete.
5. The Telegram channel is disabled by default. Do not enable it until the admin/group placeholders are set in a private deployment copy and a new test bot has been configured.
6. The optional Cloudflare keepalive source under `cloudflare-keepalive/` is a separate experiment. Do not deploy it to the existing production Worker.

## Deployment

The root `render.yaml` defines one Render **Free** web service in Singapore. The Docker build is self-contained and builds the pinned ZeroClaw release. Automatic deploys are disabled. A Render Blueprint preview should be reviewed before any resources are created.

## Verification status

- Public-safe source bundle: SHA-256 verified.
- Segment lengths and hashes: verified before upload.
- Source-level checks: performed when the package was generated.
- Docker image build, Render deploy, Telegram end-to-end test, memory persistence test, and RAM benchmark: **not yet run**.
