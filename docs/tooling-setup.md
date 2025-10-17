# Tooling Integration Guide

## 1. Starknet Building Assistant
1. Install the browser extension from https://agent.starknet.io/.
2. Sign in with your hackathon account to unlock guided prompts.
3. Pin the extension and enable the in-page command palette for quick queries.

## 2. Cairo Coder MCP
1. Clone the MCP repo locally: `git clone https://github.com/kasarlabs/cairo-coder-mcp`.
2. Follow the README to install dependencies (`npm install` or `pnpm install`).
3. Copy your API key into `.env` (see `.env.example` for the variable name).
4. Configure your editor (Cursor, VS Code MCP extension, or CLI) to point at the running MCP server.
5. Run a smoke test: request a simple counter contract and ensure the completion finishes without errors.

## 3. OpenZeppelin Contracts MCP
1. Install the MCP extension via the instructions in the launch blog post.
2. Authenticate with the service and store any keys in `.env`.
3. Test-generate a minimal ERC20 implementation for Starknet to verify connectivity.

## 4. Starknet Foundry
1. Install via cargo: `cargo install --locked snfoundry`.
2. Initialize a project under `src/contracts` when ready: `snforge init`.
3. Run `snforge test` to validate the toolchain.

## 5. Frontend Stack
- If using Scaffold-Stark, clone the template into `src/frontend` and follow its `README`.
- Alternatively bootstrap Next.js: `npx create-next-app@latest` (remember to add env vars for Starknet RPC URLs).

## 6. Sponsor SDKs
- Install relevant SDKs only after picking a track to keep dependencies focused.
- Add usage notes and quickstart snippets to `docs/resources.md` as integrations evolve.

## 7. VS Code Workspace
- Follow `docs/vscode-setup.md` for extension recommendations, MCP wiring, and convenient tasks.
- Store your MCP API keys and RPC URLs in `.env`; VS Code tasks will pick them up automatically.

## 8. Secrets Management
- Never commit `.env` files.
- For collaborative work, share secrets via secure channels and update `.env.example` when a new variable is required.
