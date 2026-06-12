# CycleVault — Capital Cycle Signal Tracker

**Pharos Skill Engine Hackathon Phase 1 Submission**

> Track catalyst events and trading signals on-chain.  
> Built for AI agents, powered by Foundry + Solidity.

## What is this?

CycleVault is a **Skill** for the [Pharos Skill Engine](https://docs.pharos.xyz) — a knowledge package that enables Claude (or any AI agent) to:

- 🔄 **Track market cycle phases** (Accumulation → Markup → Distribution → Markdown)
- 📊 **Record catalyst events** with categorized impact levels
- 📈 **Log trading signals** with directional confidence scores
- 🧮 **Calculate signal strength** via weighted cumulative analysis

Think of it as a **chain-based trading journal** — but for AI agents managing multiple assets simultaneously.

## Architecture

```
┌─────────────┐     ┌─────────────┐     ┌─────────────┐
│  Claude/LLM  │────▶│    cast     │────▶│  CycleVault  │
│  (reads SKILL│     │    CLI      │     │  (on-chain) │
│   + refs)    │◀────│    (Forge)  │◀────│  (Solidity) │
└─────────────┘     └─────────────┘     └─────────────┘
```

## Quick Deploy

```bash
# Install Foundry
curl -L https://foundry.paradigm.xyz | bash && foundryup

# Clone and build
git clone <repo-url> && cd pharos-skill-cycletracker
forge build

# Test (10 tests, 100% pass)
forge test -vv

# Deploy to Atlantic Testnet
forge create src/CycleVault.sol:CycleVault \
  --rpc-url https://atlantic.dplabs-internal.com \
  --private-key $YOUR_KEY \
  --broadcast
```

## Key Features

| Feature | Function | Gas |
|---------|----------|-----|
| Cycle Phase Management | `setPhase(uint8, string)` | ~16K |
| Catalyst Recording | `addCatalyst(string, uint8, string, string)` | ~127K |
| Signal Logging | `addSignal(string, int8, uint8, string)` | ~134K |
| Signal Strength Query | `getSignalStrength(string)` | read |
| Dashboard Summary | `summary()` | ~15K |

## Files

| File | Purpose |
|------|---------|
| `src/CycleVault.sol` | Core Solidity contract |
| `test/CycleVault.t.sol` | 10 Foundry tests |
| `SKILL.md` | Agent instruction file (required) |
| `references/CLAUDE.md` | Claude-specific agent guide |
| `references/FLOWCHART.md` | Agent workflow & decision tree |
| `references/GLOSSARY.md` | Domain terminology |
| `assets/networks.json` | Chain configuration |
| `assets/tokens.json` | Token addresses |

## Design Philosophy

This skill embodies three principles from capital cycle theory:

1. **Signal > Noise**: Only high-impact catalysts and confidence-scored signals get recorded
2. **Cumulative Edge**: Individual signals may be weak, but weighted accumulation reveals true bias
3. **Phase Awareness**: Context matters — the same signal means different things in different cycle phases

## Hackathon Details

- **Platform**: [Pharos Skill Engine](https://pharos.xyz)
- **Chain**: Pharos Atlantic Testnet (Chain ID: 688689)
- **Toolchain**: Foundry (Solidity + cast + forge)
- **Hackathon**: [DoraHacks — Pharos Phase 1](https://dorahacks.io/hackathon/pharos-phase1)

## License

MIT
