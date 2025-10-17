# FlowState Project Ideas & Technical Briefs

This document outlines technical challenges and project ideas proposed by the Starknet Foundation and its partners for the Re{solve} hackathon.

**Key Links:**
- Hackathon Info: https://resolve-starknet.devpost.com/
- Workshop Calendar: https://tinyurl.com/Resolveworkshops
- Community & Mentorship: https://t.me/+jpKehQcTM_o4MjFh

---

## 1. Abstracted Bitcoin dApp (Atomiq Team)

**Tracks:** Bitcoin Unleashed, Mobile-First dApps

**Problem:** Starknet dApps require Starknet wallets and STRK/ETH for gas; Bitcoin users won't do that.

**Proposal:** Wrap a top Starknet dApp (Vesu, Troves, Nostra) behind a Bitcoin-first interface. Users sign in with passkeys or social login and fund actions in BTC. No seed phrases. Gas is paid invisibly via a reserved USDC balance.

**Key Technologies:**
- Atomiq SDK for cross-chain swaps
- Starknet account abstraction for sign-in and recovery
- Target protocols: Vesu, Troves
- AVNU paymaster for invisible gas fees in USDC

**Implementation Components:**
1. **Account creation:** Social-login gateway using Starknet.js, ArgentX/Braavos smart accounts, WebAuthn
2. **Gas abstraction:** Invisible fees in USDC via AVNU paymaster, BTC→USDC reservation
3. **Cross-chain transfer:** Atomiq SDK with built-in Lightning (no LND)
4. **Strategy engine:** Protocol integration with Cairo proxy
5. **Mobile experience:** Bitcoin-native UI in React Native with @starknet-react/core

**Differentiators:**
- Bitcoin-only UX with zero Starknet cognitive load
- Lightning support via simple SDK calls (no infrastructure)
- Invisible gas paid in USDC, shown as BTC equivalents
- Mobile-first with passkey/social recovery

---

## 2. Starknet Lightning Privacy Mixer (Starknet Foundation)

**Tracks:** Privacy & Identity, Bitcoin Unleashed

**Problem:** On‑chain privacy on Starknet is immature; CEX "mixing" is slow and trust‑based.

**Proposal:** Use Lightning to break the on‑chain link: STRK (Account A) → Lightning BTC → STRK (Account B).

**Key Technologies:**
- Atomiq SDK for swaps
- Lightning and Cashu for privacy
- Cairo for contracts

**Technical Guide:**
Swap Starknet asset (STRK on Account A) to BTC on Lightning invoice, route BTC through Cashu e‑cash wallet to break linkability, then swap back into Starknet asset on different account (Account B). Add time delays or split outputs across multiple destination wallets for stronger privacy.

---

## 3. Delta-Neutral BTC Vault (StarkWare)

**Tracks:** Bitcoin Unleashed, Open Innovation

**Problem:** Most DeFi strategies carry price risk users don't want.

**Proposal:** BTC vault that earns funding while hedging price with spot‑versus‑perp delta‑neutral structure on Starknet.

**Key Technologies:**
- Starknet perpetuals DEX (Extended)
- Vesu or Troves for collateral management

**Core Logic:**
1. Accept WBTC deposits
2. Use WBTC as collateral for 1x long position
3. Open 1x short BTC perp position (same size)
4. Combined position = delta-neutral exposure
5. Yield from funding rate payments
6. Auto-rebalancing logic in Cairo
7. Issue tokenized yield-bearing receipt (dnBTC)

---

## 4. One-Click Bitcoin Yield Shuttle

**Track:** Bitcoin Unleashed

**Problem:** Most BTC sits idle; moving it to DeFi is multi‑step, high‑friction.

**Proposal:** "One‑click" app that accepts native BTC (L1 or Lightning), bridges to Starknet, deploys into yield protocol automatically.

**Key Sponsors:** Starkware, Starknet Foundation, Xverse, Atomiq, Troves, Endur, Vesu

**Technical Components:**
1. **UI & Wallet:** Xverse integration
2. **Bridge:** Atomiq SDK (BTC → WBTC)
3. **Yield Engine (Cairo):**
   - Option A: Troves/Endur yield vault
   - Option B: Vesu lending supply

---

## 5. Invisible Crypto Payments

**Track:** Next‑Gen Payments

**Problem:** Self‑custody payments still feel worse than Venmo; addresses, gas, seed phrases block adoption.

**Proposal:** Mobile‑first payments app where users sign up with email, send to username, never see blockchain internals while retaining self‑custody on Starknet.

**Key Sponsors:** Starknet Foundation, Chipi Pay, Starkware

**Technical Components:**
1. **Backend:** Chipi Pay SDK for "invisible wallets"
2. **Account Abstraction:** Starknet AA for social login/recovery, paymasters
3. **Frontend:** Mobile-first web app with Starknet.js

---

## 6. Cross-Chain Bitcoin Yield Vault with Instant Payments (Advanced)

**Tracks:** Bitcoin Unleashed, Next‑Gen Payments

**Problem:** Users want yield and instant spendability at once.

**Proposal:** Combine Starknet yield with Lightning payments to create liquid Bitcoin savings account.

**Key Sponsors:** Starkware, Xverse, Atomiq, Chipi Pay

**Technical Stack:**
- Cairo smart contracts for vault management
- Atomiq SDK for Lightning payments (built-in)
- Xverse wallet connector
- Chipi Pay SDK for invisible wallets
- Troves/Vesu for yield sources

---

## 7. Private Micropayments for Digital Content (Advanced)

**Tracks:** Privacy & Identity, Next‑Gen Payments

**Problem:** Creators face high fees and poor UX for small payments.

**Proposal:** Private Lightning micropayments with Starknet ZK proofs for access control.

**Key Sponsors:** Starkware, Fat Solutions, Wootzapp, Starknet Foundation

**Technical Components:**
1. **Privacy Layer:** Starknet zk-STARKs in Cairo contracts (shielded pool)
2. **Payments:** Atomiq SDK for instant Lightning micropayments
3. **Identity:** Fat Solutions ZK identity
4. **Added Value:** Wootzapp DePIN model for passive income
5. **Backend:** Node.js with Cairo contracts, Atomiq SDK

---

## 8. Universal On-Chain Gaming Hub (Advanced)

**Tracks:** On‑Chain Worlds & Gaming, Bitcoin Unleashed

**Problem:** Assets and achievements siloed per game, no unified marketplace or cross‑game identity.

**Proposal:** Aggregate on‑chain data from Dojo‑powered games, provide unified marketplace using Bitcoin as primary currency.

**Key Technologies:**
- Dojo for game frameworks
- Cartridge for identity
- Xverse/Atomiq for Bitcoin payments

**Implementation:**
1. **Aggregation Engine:** Read/normalize data from different Dojo games
2. **Player Identity:** Cartridge Controller for multi-game identity
3. **Bitcoin Marketplace:** Cairo marketplace logic, Xverse wallet, Atomiq SDK

---

## 9. Native Bitcoin Collateral Perps Trading (Xverse Team)

**Track:** Bitcoin Unleashed

**Problem:** Bitcoin holders want to trade perpetuals without selling BTC or using CEXs with KYC.

**Proposal:** Build native Bitcoin perps trading interface connecting to Extended via Xverse wallet, using BTC/Lightning BTC as direct collateral without bridging.

**Key Technologies:**
- Extended protocol for perpetuals
- Xverse wallet (native Starknet support since July 2025)
- Starknet account abstraction for gasless trading
- AVNU paymaster for invisible fees

**Architecture:**
1. **Wallet Integration:** Direct Xverse connection with Starknet support
2. **Bitcoin Collateral:** Asset Runes and Bitcoin staking integration (Q4 2025)
3. **Gasless Trading:** AVNU paymaster (fees paid in USDC/USDT/DOG/ETH/STRK)
4. **Extended Integration:** 50+ perps markets, unified margin system

**AVNU Paymaster Features (Sept 2025):**
- Supported tokens: USDC, USDT, DOG (Bitcoin Runes), ETH, STRK
- Full SNIP-29 compatibility with starknet.js v7.6.4+
- Docs: starknetjs.com/docs/guides/paymaster
- Open source: github.com/avnu-labs/paymaster

**Differentiators:**
- No KYC or CEX accounts
- Native Bitcoin collateral without bridging
- Gasless execution with BTC-equivalent fees
- 50+ markets including TradFi assets
- Self-custody throughout
- Lightning-fast 6-second blocks

---

## 10. Fractionalized Bitcoin Ordinals DeFi Platform (Xverse Team)

**Tracks:** Bitcoin Unleashed, Open Innovation

**Problem:** Valuable Bitcoin Ordinals becoming expensive, pricing out smaller investors. No fractional exposure or DeFi use.

**Proposal:** Platform where users vault Ordinals on Bitcoin L1, issue tokenized shares on Starknet, enable fractional trading, lending, borrowing.

**Key Technologies:**
- Xverse wallet for Ordinals management
- Starknet Asset Runes for tokenization
- Vesu protocol for lending/borrowing
- Ekubo for fractional trading

**Architecture:**
1. **Ordinals Vaulting:** Secure Bitcoin L1 multi-sig vault
2. **Starknet Tokenization:** ERC-20 shares representing fractional ownership
3. **DeFi Integration:** Vesu lending + Ekubo DEX trading
4. **Price Oracle:** Magic Eden API, OrdinalHub, Gamma.io

**Differentiators:**
- First fractionalized Ordinals with DeFi integration
- Native Bitcoin L1 security
- Fractional AMM trading
- Lending/borrowing against Ordinal collateral
- Community governance
- Gasless transactions via AVNU

---

## 11. Bitcoin Runes DAO Governance Platform (Xverse Team)

**Tracks:** Bitcoin Unleashed, Open Innovation

**Problem:** Runes projects lack governance infrastructure. No way for holders to vote, coordinate, or manage treasuries transparently.

**Proposal:** Comprehensive DAO governance platform for Bitcoin Runes projects: proposals, voting, treasury management, transparent decisions.

**Key Technologies:**
- Starknet Asset Runes bridge
- Xverse wallet for Bitcoin authentication
- Starknet account abstraction for gasless voting
- Cairo smart contracts for governance logic
- AVNU paymaster for sponsored voting

**Architecture:**
1. **Runes Authentication:** Verify ownership on Bitcoin L1 via Xverse
2. **DAO Governance Contracts:** Proposals, voting, member management
3. **Cross-Chain Voting:** Bitcoin wallets → Starknet governance
4. **Treasury Management:** Multi-sig treasury with automated execution
5. **Gasless Voting:** AVNU paymaster sponsors DAO operations

**Differentiators:**
- First governance platform for Bitcoin Runes
- Cross-chain voting (Bitcoin auth + Starknet execution)
- Gasless voting powered by AVNU
- Multi-asset treasury management
- Transparent proposal/voting history
- Automated execution of approved proposals

---

## Additional Ideas from Sponsors

### From Troves and Endur Team

1. **LST-Based Stablecoin:** Use Starknet Liquid Staking Tokens (xSTRK, xBTCs from Endur) as collateral
2. **Automated Yield Strategies:** Build and automate novel yield strategies for Troves (potential fee cut)
3. **Yield Strategy NFT Visualizer:** Dynamic NFTs showing vault performance
4. **Cross-Chain Investment App:** Invest on L1 (ETH/BTC), auto-route to Troves/Endur
5. **Consumer Apps Using Endur/Troves:** Internally invest user funds
6. **xSTRK Re-Staking Plans:** Design and implement re-staking around xSTRK
7. **LLM-Powered Yield TG Bot:** Chat about Starknet yield opportunities

### From Wootzapp Team

1. **PrivaPay Bitcoin Subscriptions:** Recurring payments; browser ZK subscription token; BTC settlement
2. **Satoshi Streams:** Pay-per-view/read/listen with ZK proofs; sats micropayments
3. **ZK‑Verified B2B Invoicing:** Cross-border invoices with ZK-TLS proofs; BTC settlement
4. **Proof‑of‑Solvency BTC Escrow:** High-value P2P with ZK-TLS proof of funds
5. **Programmable Logistics Payments:** Automated supply-chain payments; ZK-TLS milestone proofs
6. **Confidential Bitcoin Payroll:** Global payroll with ZK proofs; BTC salaries
7. **Compliant Bitcoin Crowdfunding:** Regulated raises with ZK proof of accreditation
8. **ZK‑Gated Bitcoin Commerce:** E-commerce with ZK access control; BTC settlement
9. **Bitcoin‑Native Gaming Economy:** In-game economies settled in BTC with ZK proofs
10. **Decentralized Bitcoin Insurance:** P2P insurance pools; ZK-TLS claim proofs; BTC premiums/payouts

---

## Selection Criteria

When choosing a project idea, consider:

1. **Track Alignment:** Which prizes are you targeting?
2. **Technical Feasibility:** Can you build an MVP in the timeframe?
3. **Team Skills:** Does it match your strengths (Cairo, frontend, Bitcoin, etc.)?
4. **Innovation Level:** Simple builds vs. advanced experimental projects
5. **Sponsor Integration:** More sponsor tools = more prize eligibility
6. **Post-Hackathon Potential:** Could this become a startup or grant-funded project?

---

## Next Steps

1. Review all ideas and rank by interest/feasibility
2. Check which workshops cover your chosen idea's tech stack
3. Join the Telegram support channel for mentor access
4. Start with the simplest version (MVP) and iterate
5. Document everything for the demo video and README
