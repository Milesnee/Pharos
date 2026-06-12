# Glossary — DeFi & Capital Cycle Terminology

## Capital Cycle Framework

**Capital Cycle**: The flow of capital through sectors/assets driven by over/under-investment. When capital floods a sector → overcapacity → declining returns → capital exits → underinvestment → opportunity.

**Cycle Phases** (Wyckoff-inspired):
| Phase | Description | Smart Money Behavior |
|-------|-------------|---------------------|
| **Accumulation** | Price bottom, low volume, range-bound | Institutional buying |
| **Markup** | Price breakout, increasing volume | Trend followers enter |
| **Distribution** | Price plateau, high volume, divergences | Institutional selling |
| **Markdown** | Price decline, panic selling | Retail capitulation |

## Catalyst Events

Events that can trigger or accelerate cycle phase transitions:

| Category | Examples | Typical Impact |
|----------|---------|----------------|
| **Macro** | Fed decisions, GDP data, inflation reports | High (3) |
| **Regulation** | SEC rulings, policy changes, compliance | Medium-High (2-3) |
| **Earnings** | Quarterly results, guidance revisions | Medium (2) |
| **Technical** | Breakdowns/breakouts, volume anomalies | Low-Medium (1-2) |
| **Black Swan** | Bank failures, wars, pandemics | High (3) |

## Signal Concepts

**Direction**: +1 (bullish), -1 (bearish), 0 (neutral)

**Confidence** (0-100): How strongly the agent believes in the signal direction
- 80-100: High conviction (multiple confirmations)
- 50-79: Moderate conviction (single confirmation)
- 20-49: Low conviction (weak signal, needs validation)
- 0-19: Speculative (hunch, use with caution)

**Signal Strength**: Cumulative weighted sum of all signals for an asset
- Formula: `Σ(direction_i × confidence_i)`
- Use for trend analysis, not single-point decisions

## DeFi / Blockchain Terms

| Term | Definition |
|------|-----------|
| **RPC** | Remote Procedure Call — endpoint for blockchain communication |
| **cast** | Foundry CLI tool for interacting with smart contracts |
| **forge** | Foundry CLI tool for building and testing Solidity contracts |
| **Mainnet** | Production blockchain with real economic value |
| **Testnet** | Sandbox blockchain for development (no real money) |
| **Gas** | Computational cost of executing a transaction |
| **PHRS** | Native token of Pharos blockchain |
| **Skill Engine** | Pharos platform for AI agent knowledge packages |
| **SKILL.md** | Instruction file that teaches AI agents how to use a skill |
| **Faucet** | Service providing free testnet tokens for development |
| **Phase 1** | First stage of Pharos hackathon — contract + docs submission |
