// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/// @title CycleVault
/// @notice On-chain capital cycle signal tracker for AI agents.
///         Agents record catalyst events, track cycle phases, and
///         query signal strength to support quantitative decisions.
/// @dev Designed for the Pharos Skill Engine. Claude reads SKILL.md
///      and references to call `cast send` / `cast call` commands.
contract CycleVault {
    // ─── Types ────────────────────────────────────────────────
    enum Phase { Accumulation, Markup, Distribution, Markdown }

    struct Catalyst {
        uint64   timestamp;
        uint8    impact;       // 1=Low, 2=Medium, 3=High
        string   category;     // e.g. "earnings", "regulation", "macro"
        string   description;
    }

    struct Signal {
        uint64   timestamp;
        int8     direction;    // +1 bullish, -1 bearish, 0 neutral
        uint8    confidence;   // 0-100
        string   rationale;
    }

    // ─── State ────────────────────────────────────────────────
    address public owner;
    Phase   public currentPhase;
    uint256 public catalystCount;
    uint256 public signalCount;
    int256  public signalScore; // running weighted sum

    // assetId => Catalyst[]
    mapping(string => Catalyst[])  public catalysts;
    // assetId => Signal[]
    mapping(string => Signal[])    public signals;

    // ─── Events ───────────────────────────────────────────────
    event PhaseChanged(Phase oldPhase, Phase newPhase, string reason);
    event CatalystAdded(string indexed assetId, uint8 impact, string category);
    event SignalAdded(string indexed assetId, int8 direction, uint8 confidence);

    // ─── Modifiers ────────────────────────────────────────────
    modifier onlyOwner() {
        require(msg.sender == owner, "Not owner");
        _;
    }

    // ─── Constructor ──────────────────────────────────────────
    constructor() {
        owner = msg.sender;
        currentPhase = Phase.Accumulation;
    }

    // ─── Phase Management ─────────────────────────────────────
    function setPhase(Phase _phase, string calldata _reason) external onlyOwner {
        Phase old = currentPhase;
        currentPhase = _phase;
        emit PhaseChanged(old, _phase, _reason);
    }

    // ─── Catalyst Tracking ─────────────────────────────────────
    /// @notice Record a catalyst event for a tracked asset
    function addCatalyst(
        string calldata _assetId,
        uint8  _impact,
        string calldata _category,
        string calldata _description
    ) external {
        require(_impact >= 1 && _impact <= 3, "Impact 1-3");
        catalysts[_assetId].push(Catalyst({
            timestamp:    uint64(block.timestamp),
            impact:       _impact,
            category:     _category,
            description:  _description
        }));
        catalystCount++;
        emit CatalystAdded(_assetId, _impact, _category);
    }

    /// @notice Get catalyst count for an asset
    function getCatalystCount(string calldata _assetId) external view returns (uint256) {
        return catalysts[_assetId].length;
    }

    /// @notice Get the latest catalyst for an asset
    function getLatestCatalyst(string calldata _assetId) external view returns (
        uint64 timestamp, uint8 impact, string memory category, string memory description
    ) {
        Catalyst[] storage c = catalysts[_assetId];
        require(c.length > 0, "No catalysts");
        Catalyst storage latest = c[c.length - 1];
        return (latest.timestamp, latest.impact, latest.category, latest.description);
    }

    // ─── Signal Management ────────────────────────────────────
    /// @notice Record a trading signal for an asset
    function addSignal(
        string calldata _assetId,
        int8   _direction,
        uint8  _confidence,
        string calldata _rationale
    ) external {
        require(_confidence <= 100, "Confidence max 100");
        signals[_assetId].push(Signal({
            timestamp:  uint64(block.timestamp),
            direction:  _direction,
            confidence: _confidence,
            rationale:  _rationale
        }));
        signalCount++;
        signalScore += int256(int8(_direction)) * int256(int8(_confidence));
        emit SignalAdded(_assetId, _direction, _confidence);
    }

    /// @notice Get the latest signal for an asset
    function getLatestSignal(string calldata _assetId) external view returns (
        uint64 timestamp, int8 direction, uint8 confidence, string memory rationale
    ) {
        Signal[] storage s = signals[_assetId];
        require(s.length > 0, "No signals");
        Signal storage latest = s[s.length - 1];
        return (latest.timestamp, latest.direction, latest.confidence, latest.rationale);
    }

    /// @notice Compute weighted signal strength for an asset
    /// @return score weighted sum: direction * confidence for all signals
    function getSignalStrength(string calldata _assetId) external view returns (int256 score) {
        Signal[] storage s = signals[_assetId];
        for (uint i = 0; i < s.length; i++) {
            score += int256(int8(s[i].direction)) * int256(int8(s[i].confidence));
        }
    }

    // ─── Dashboard ────────────────────────────────────────────
    /// @notice Return vault summary for an agent dashboard query
    function summary() external view returns (
        Phase   phase,
        uint256 totalCatalysts,
        uint256 totalSignals,
        int256  globalSignalScore
    ) {
        return (
            currentPhase,
            catalystCount,
            signalCount,
            signalScore
        );
    }
}
