# CycleVault Skill — Capital Cycle Signal Tracker

> **Track on-chain catalyst events and trading signals across market cycles.  
> Designed for AI agents participating in the Pharos Skill Engine.**

## Overview

CycleVault is a Solidity smart contract deployed on Pharos Atlantic Testnet that enables AI agents to:

1. **Record catalyst events** (earnings, regulation, macro shifts) with impact levels
2. **Log trading signals** (bullish/bearish/neutral) with confidence scores
3. **Track market cycle phases** (Accumulation → Markup → Distribution → Markdown)
4. **Query signal strength** via weighted sum calculations

The skill package includes: Solidity source code, Foundry test suite, SKILL.md (this file), and reference documentation.

## Quick Start

### Prerequisites
- [Foundry](https://book.getfoundry.sh/) (`forge`, `cast`, `anvil`)
- RPC endpoint: `https://atlantic.dplabs-internal.com` (Atlantic Testnet)
- Testnet PHRS from [Pharos Faucet](https://faucet.pharos.xyz)

### Deploy

```bash
# Set your private key (Atlantic testnet only!)
export PRIVATE_KEY=0x_your_testnet_private_key

# Deploy CycleVault
forge create src/CycleVault.sol:CycleVault \
  --rpc-url atlantic \
  --private-key $PRIVATE_KEY \
  --broadcast

# Copy the deployed address from output
export VAULT_ADDRESS=0x_your_deployed_address
```

### Interact via `cast`

#### Set Cycle Phase
```bash
# Phase enum: 0=Accumulation, 1=Markup, 2=Distribution, 3=Markdown
cast send $VAULT_ADDRESS "setPhase(uint8,string)" 1 "Breakout confirmed on 4h chart" \
  --rpc-url atlantic --private-key $PRIVATE_KEY
```

#### Record a Catalyst Event
```bash
cast send $VAULT_ADDRESS \
  "addCatalyst(string,uint8,string,string)" \
  "ETHUSDT" 3 "macro" "Fed announces emergency rate cut" \
  --rpc-url atlantic --private-key $PRIVATE_KEY
```

#### Add Trading Signal
```bash
# direction: +1=bullish, -1=bearish, 0=neutral; confidence: 0-100
cast send $VAULT_ADDRESS \
  "addSignal(string,int8,uint8,string)" \
  "ETHUSDT" 1 85 "Strong volume breakout above 200-day MA" \
  --rpc-url atlantic --private-key $PRIVATE_KEY
```

#### Query Dashboard
```bash
# View vault summary (read-only, no private key needed)
cast call $VAULT_ADDRESS "summary()(uint8,uint256,uint256,int256)" --rpc-url atlantic
```

#### Check Latest Signal
```bash
cast call $VAULT_ADDRESS \
  "getLatestSignal(string)(uint64,int8,uint8,string)" \
  "ETHUSDT" \
  --rpc-url atlantic
```

#### Get Signal Strength (weighted)
```bash
cast call $VAULT_ADDRESS \
  "getSignalStrength(string)(int256)" \
  "ETHUSDT" \
  --rpc-url atlantic
```

## Contract Architecture

### Cycle Phases
```
Accumulation (0) → Markup (1) → Distribution (2) → Markdown (3) → Accumulation ...
```
- **Accumulation**: Smart money buying, price consolidates
- **Markup**: Trend breakout, increasing volume
- **Distribution**: Smart money selling, divergences appear
- **Markdown**: Trend reversal, capitulation

### Signal Strength Formula
```
Signal Strength = Σ (direction_i × confidence_i)
```
- Positive = bullish bias, Negative = bearish bias
- Weighted by confidence (0-100)
- Cumulative across all signals for an asset

### Impact Levels
| Level | Impact | Example |
|-------|--------|---------|
| 1 | Low | Routine earnings, minor news |
| 2 | Medium | Sector rotation, regulatory update |
| 3 | High | Fed decision, black swan event |

## Use Cases for AI Agents

1. **Cycle-Aware Trading**: Query current phase before executing trades
2. **Catalyst Logging**: Automatically record significant on-chain/off-chain events
3. **Signal Backtesting**: Historical signal data for strategy validation
4. **Multi-Asset Tracking**: Track signals across `ETHUSDT`, `BTCUSDT`, custom assets
5. **Agent Coordination**: Multiple agents contribute signals to a shared vault

## File Structure

```
├── src/
│   └── CycleVault.sol        # Core contract
├── test/
│   └── CycleVault.t.sol      # Foundry test suite (10 tests)
├── references/
│   ├── CLAUDE.md              # Claude agent instruction file
│   ├── FLOWCHART.md           # Agent workflow diagram
│   └── GLOSSARY.md            # DeFi & cycle terminology
├── assets/
│   ├── networks.json          # Chain configuration
│   └── tokens.json            # Token addresses
├── foundry.toml               # Foundry configuration
└── SKILL.md                   # This file
```

## Gas Estimates

| Operation | Gas (avg) |
|-----------|-----------|
| Deploy | ~800,000 |
| addCatalyst | ~127,000 |
| addSignal | ~134,000 |
| setPhase | ~16,000 |
| summary (read) | ~15,000 |
| getLatestSignal (read) | ~3,000 |
| getSignalStrength (read) | varies |

## License

MIT
