# FlowState

FlowState is a Starknet hackathon project exploring the next generation of always-on, scalable on-chain applications. The guiding principles capture the feel of being in a productive flow state, while building resilient stateful systems on Cairo that handle payments, games, and financial tools at global scale.

## Hackathon Checklist
- [ ] Public GitHub repository with clear documentation
- [ ] Demo video (max 3 minutes)
- [ ] Pitch deck (optional but recommended)
- [ ] Track selection finalized (Payments, Mobile, Gaming, Privacy, Bitcoin, or Open)
- [ ] Core features implemented and tested on Starknet
- [ ] Submission on Devpost by **Oct 15, 2025, 11:00 PM PDT**

## Core Tooling
| Tool | Purpose | Link |
| --- | --- | --- |
| Starknet Building Assistant | AI-guided Starknet development | https://agent.starknet.io/ |
| Cairo Coder MCP | AI-assisted Cairo coding | https://github.com/kasarlabs/cairo-coder-mcp |
| OpenZeppelin Contracts MCP | Secure Starknet contract generation | https://blog.openzeppelin.com/introducing-contracts-mcp |
| Starknet Foundry | Testing framework for Cairo | https://foundry-rs.github.io/starknet-foundry/ |
| Starknet.js | JavaScript SDK for Starknet | https://www.starknetjs.com/ |

### Local Setup Steps
1. Install the Starknet Building Assistant browser extension and sign in.
2. Configure Cairo Coder MCP in your editor; store the API key in `.env` (see `.env.example`).
3. Add the OpenZeppelin Contracts MCP integration for audited contract scaffolding.
4. Clone or bookmark the reference resources listed in `docs/resources.md`.
5. Run initial tool smoke tests (e.g., Cairo Coder sample request, Starknet Foundry `forge test`).

## Project Structure (WIP)
```
FlowState/
├─ docs/
│  ├─ resources.md
├─ src/
│  ├─ contracts/
│  ├─ frontend/
├─ scripts/
├─ .env.example
├─ README.md
```
- `src/contracts`: Cairo contracts and Starknet Foundry tests
- `src/frontend`: Frontend client (React/Next.js or other)
- `scripts`: Deployment or automation scripts

## Environment Variables
Create a `.env` file (not committed to git) during development:
```
CAIRO_CODER_API_KEY=<your-key>
OPENZEPPELIN_MCP_API_KEY=<optional-key>
```
Add additional keys as sponsor SDK integrations are added (e.g., Atomiq, Chipi Pay, Xverse).

## Project Ideas
See `docs/project-ideas.md` for 11 detailed project proposals from sponsors including:
- Bitcoin-native dApps with invisible UX
- Privacy mixers using Lightning
- Delta-neutral yield vaults
- Fractionalized Ordinals platforms
- DAO governance for Bitcoin Runes
- And many more...

## Next Steps
- Review project ideas in `docs/project-ideas.md` and select your track
- Decide on the primary user story and MVP scope
- Scaffold the Cairo contract template using Cairo Coder + OpenZeppelin MCP
- Bootstrap the frontend client (Scaffold-Stark, Next.js, or Dojo template)
- Map out demo video storyline and capture early footage
