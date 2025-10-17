# VS Code Integration Checklist

Follow these steps to wire the FlowState workspace into VS Code with all of the Starknet tooling you plan to use during the hackathon.

## 1. Recommended Extensions
1. Install **MCP Support** (search `Model Context Protocol` in the VS Code marketplace) so Cairo Coder and OpenZeppelin MCP servers can register with VS Code.
2. Install **Cairo Language Support** for syntax highlighting and snippets (`starkware.cairo-lang` or latest community fork).
3. Install **Rust Analyzer** (`rust-lang.rust-analyzer`) to help with Starknet Foundry tooling.
4. Optional: **GitHub Copilot** for inline suggestions.

After installation open the command palette (`Ctrl+Shift+P`) and run `Developer: Reload Window` to ensure the extensions activate.

## 2. Workspace Settings
Create `.env` in the workspace root by copying `.env.example` and filling your keys:
```
cp .env.example .env
```
Populate the values:
```
CAIRO_CODER_API_KEY=bdc01777dd33ea1260011ca46deafe605f049cc41638e3abb057be17bdb51107
OPENZEPPELIN_MCP_API_KEY=<if provided>
STARKNET_RPC_URL=<alchemy_or_infura_or_avnu_endpoint>
```
> Never commit `.env` to source control. VS Code will pick it up via the MCP server launch scripts.

## 3. Register MCP Servers
1. Clone the Cairo Coder MCP repository somewhere convenient.
2. From that folder run `npm install` (or `pnpm install`).
3. Launch the server: `npm run start` (keep the terminal running).
4. In VS Code open the command palette and choose `MCP: Add Server`.
5. Provide a name (e.g., `Cairo Coder`) and point it at the server URL (default `http://localhost:8080`).
6. Repeat for the OpenZeppelin Contracts MCP server using its instructions.

## 4. Configure Tasks
Create `.vscode/tasks.json` with convenient commands (example below). VS Code will prompt you the first time to trust the authors.
```json
{
  "version": "2.0.0",
  "tasks": [
    {
      "label": "Run Starknet Foundry Tests",
      "type": "shell",
      "command": "snforge test",
      "options": {
        "cwd": "${workspaceFolder}/src/contracts"
      },
      "problemMatcher": []
    },
    {
      "label": "Start Cairo Coder MCP",
      "type": "shell",
      "command": "npm run start",
      "options": {
        "cwd": "${env:CAIRO_CODER_MCP_PATH}"
      },
      "problemMatcher": []
    }
  ]
}
```
Set an environment variable `CAIRO_CODER_MCP_PATH` to the cloned server path (System Properties → Environment Variables on Windows) so the second task can run the server.

## 5. Workspace Trust & Settings Sync
- Ensure folder trust is enabled so tasks/extensions can execute.
- Turn on Settings Sync if you want the setup to roam between machines (File → Preferences → Turn on Settings Sync).

## 6. Smoke Tests
1. Run the `Start Cairo Coder MCP` task and confirm VS Code reports the server is available.
2. In the MCP sidebar, send a prompt like “Generate a Starknet counter contract” and verify the response.
3. In a terminal run `snforge test` (task or manual) to confirm Starknet Foundry is installed.
4. Open `docs/resources.md` and verify the sidebar shows link previews from the Cairo extension.

Log any quirks or errors in `docs/tooling-setup.md` so the team stays aligned.
