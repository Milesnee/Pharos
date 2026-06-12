# CycleVault Agent Workflow

## Workflow Diagram

```
┌─────────────────────────────────────────────────────────┐
│                  CYCLEVAULT AGENT WORKFLOW                │
└─────────────────────────────────────────────────────────┘

    User Request
         │
         ▼
    ┌─────────────┐
    │ Parse Intent │  "What's the cycle status?" / 
    │             │  "Record this catalyst" / 
    │             │  "Add a signal"
    └──────┬──────┘
           │
    ┌──────▼──────┐     ┌──────────────────────────┐
    │ Classify    │────▶│ READ: summary(), signals │
    │ Operation   │     │ WRITE: addCatalyst(), etc│
    └──────┬──────┘     └──────────────────────────┘
           │
    ┌──────▼──────┐
    │ Execute     │
    │ via cast    │
    └──────┬──────┘
           │
    ┌──────▼──────┐
    │ Interpret   │  Map on-chain data to
    │ Results     │  cycle analysis narrative
    └──────┬──────┘
           │
    ┌──────▼──────┐
    │ Respond     │  Phase + Signal + Catalyst
    │ to User     │  → Actionable recommendation
    └─────────────┘

## Decision Tree for Write Operations

    User wants to record data
           │
           ▼
    Is this a catalyst event?
      YES → addCatalyst(assetId, impact[1-3], category, description)
      NO  ↓
    Is this a trading signal?
      YES → addSignal(assetId, direction[+1/-1/0], confidence[0-100], rationale)
      NO  ↓
    Is this a phase change?
      YES → setPhase(phase[0-3], reason) — owner only!
      NO  → Ask user to clarify intent

## Signal Strength Interpretation

    getSignalStrength() returns:
    
    > +100  ──▶ STRONG BULLISH (Markup phase aligned)
    +50~+100 ─▶ Moderate Bullish
    -50~+50 ──▶ Neutral / Conflicting signals
    -50~-100 ─▶ Moderate Bearish  
    < -100  ──▶ STRONG BEARISH (Markdown phase aligned)

## Multi-Asset Workflow

    1. User tracks: ETHUSDT, BTCUSDT, SOLUSDT
    2. Agent queries summary() → current phase
    3. Agent loops through each asset:
       - getLatestSignal(asset) → latest sentiment
       - getSignalStrength(asset) → cumulative bias
       - getLatestCatalyst(asset) → recent trigger
    4. Agent synthesizes cross-asset view:
       - Are signals aligned across assets? → Strong conviction
       - Conflicting signals? → Caution, await clarity
    5. Present dashboard-style summary to user
```
