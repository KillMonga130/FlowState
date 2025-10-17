# FlowState: Invisible Crypto Payments

**Track:** Next-Gen Payments  
**Hackathon:** Starknet Re{solve} 2025

Send crypto like Venmo - with usernames, not addresses. Zero blockchain complexity. Full self-custody.

## The Problem

Crypto payments suck for normal users:
- Need to know what a "wallet address" is
- Must understand gas fees and native tokens
- Seed phrases are scary and easy to lose
- Feels nothing like Venmo, Cash App, or PayPal

## Our Solution

**FlowState** makes Starknet payments invisible:
1. Sign up with just your email (no seed phrase)
2. Send money to @username (not 0x1234abcd...)
3. Gas fees? What gas fees? (paid automatically)
4. Still YOUR money in YOUR wallet (self-custody via account abstraction)

## Tech Stack

- **Frontend:** Next.js + TailwindCSS + Starknet React
- **Smart Contracts:** Cairo 2.0 on Starknet
- **Account Abstraction:** Starknet native AA with social recovery
- **Invisible Wallets:** Chipi Pay SDK integration
- **Testing:** Starknet Foundry

## Demo Flow

1. **Alice signs up** with alice@email.com → gets @alice username
2. **Alice receives** testnet tokens to her invisible wallet
3. **Bob signs up** with bob@email.com → gets @bob username  
4. **Alice sends 10 STRK to @bob** (one click, no addresses visible)
5. **Bob receives payment** and sees it in his balance

## Quick Start

### Prerequisites
- Node.js 18+
- Git

### Installation

```bash
# Clone the repo
git clone <your-repo-url>
cd FlowState

# Install dependencies
npm install

# Set up environment variables
cp .env.example .env
# Add your Chipi Pay API key and Starknet RPC URL

# Run development server
npm run dev
```

Visit `http://localhost:3000`

### Smart Contracts

```bash
cd src/contracts

# Install Cairo/Starknet Foundry
curl -L https://raw.githubusercontent.com/foundry-rs/starknet-foundry/master/scripts/install.sh | sh

# Build contracts
snforge build

# Run tests
snforge test
```

## Project Structure

```
FlowState/
├── src/
│   ├── contracts/          # Cairo smart contracts
│   │   ├── payment.cairo   # Main payment logic
│   │   └── tests/          # Contract tests
│   └── frontend/           # Next.js application
│       ├── app/            # App router pages
│       ├── components/     # React components
│       └── lib/            # Utilities & Starknet integration
├── docs/                   # Documentation
└── scripts/                # Deployment scripts
```

## Key Features

✅ **Email-based signup** - no seed phrases to manage  
✅ **Username payments** - send to @alice not 0xabc123  
✅ **Invisible gas** - fees handled behind the scenes  
✅ **Self-custody** - your keys, your coins (via AA)  
✅ **Social recovery** - never lose access to your funds  
✅ **Mobile-first UI** - works great on phones  

## Roadmap

**Hackathon MVP:**
- [x] Project scaffolding
- [ ] Basic payment contract
- [ ] Username registry
- [ ] Frontend with wallet connection
- [ ] Chipi Pay integration
- [ ] Testnet deployment
- [ ] Demo video

**Post-Hackathon:**
- [ ] Gasless transactions with paymaster
- [ ] Request payment feature
- [ ] Transaction history
- [ ] Push notifications
- [ ] Fiat on/off ramp
- [ ] Multi-token support

## Sponsor Integration

- **Starknet Foundation:** Account abstraction & infrastructure
- **Chipi Pay:** Invisible wallet SDK
- **Starkware:** Mobile-first dApp guidance

## Team

[Your name/team info]

## License

MIT

## Resources

- [Starknet Docs](https://docs.starknet.io/)
- [Cairo Book](https://book.cairo-lang.org/)
- [Chipi Pay Docs](https://docs.chipipay.com/)
- [Starknet React](https://starknet-react.com/)

---

Built for Starknet Re{solve} Hackathon 2025
