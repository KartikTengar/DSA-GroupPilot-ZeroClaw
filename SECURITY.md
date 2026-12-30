# Security and public-repository policy

This repository is public. Treat every committed byte as visible to everyone.

- Never commit API keys, Telegram bot tokens, connection strings, cookies, or other credentials.
- Never commit real Telegram admin IDs, group IDs, student records, chat exports, or user data.
- Keep the Telegram IDs as placeholders in the tracked configuration. Use a private deployment-specific configuration to set real IDs.
- Use a brand-new Telegram test bot. Never reuse the production bot token.
- Add provider and bot-token secrets directly to the Render service environment.
- The Hermes-specific DSA learning-tools MCP bridge is intentionally excluded until a safe per-turn identity adapter is implemented and tested.
- The agent's locked risk profile denies all tools. Do not widen permissions without a separate security review.
- Render Free has ephemeral storage. Do not store long-lived session data or student records on its local filesystem.
- Do not deploy the optional keepalive worker to the existing production Cloudflare Worker.
