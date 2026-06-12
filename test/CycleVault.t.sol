// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Test.sol";
import "../src/CycleVault.sol";

contract CycleVaultTest is Test {
    CycleVault vault;

    function setUp() public {
        vault = new CycleVault();
    }

    function test_InitialState() public view {
        assertEq(address(vault.owner()), address(this));
        assertEq(uint8(vault.currentPhase()), 0); // Accumulation
        assertEq(vault.catalystCount(), 0);
        assertEq(vault.signalCount(), 0);
    }

    function test_AddCatalyst() public {
        vault.addCatalyst("ETHUSDT", 3, "macro", "Fed rate cut");
        assertEq(vault.getCatalystCount("ETHUSDT"), 1);
        assertEq(vault.catalystCount(), 1);
    }

    function test_GetLatestCatalyst() public {
        vault.addCatalyst("ETHUSDT", 2, "earnings", "Q2 beat");
        (
            uint64 ts,
            uint8 impact,
            string memory cat,
            string memory desc
        ) = vault.getLatestCatalyst("ETHUSDT");
        assertEq(impact, 2);
        assertEq(cat, "earnings");
        assertEq(desc, "Q2 beat");
        assertGt(ts, 0);
    }

    function test_AddSignal() public {
        vault.addSignal("ETHUSDT", 1, 80, "Strong bullish divergence");
        assertEq(vault.signalCount(), 1);

        (uint64 ts, int8 dir, uint8 conf, string memory rat) = vault.getLatestSignal("ETHUSDT");
        assertEq(dir, 1);
        assertEq(conf, 80);
        assertEq(rat, "Strong bullish divergence");
    }

    function test_SignalStrength() public {
        vault.addSignal("ETHUSDT", 1, 80, "Bullish");
        vault.addSignal("ETHUSDT", -1, 30, "Mild bearish");
        int256 strength = vault.getSignalStrength("ETHUSDT");
        assertEq(strength, 50); // 80 - 30
    }

    function test_Summary() public view {
        (CycleVault.Phase phase, uint256 cats, uint256 sigs, int256 score) = vault.summary();
        assertEq(uint8(phase), 0);
        assertEq(cats, 0);
        assertEq(sigs, 0);
        assertEq(score, 0);
    }

    function test_SetPhase() public {
        vault.setPhase(CycleVault.Phase.Markup, "Breakout confirmed");
        assertEq(uint8(vault.currentPhase()), 1);
    }

    function test_Revert_NoCatalysts() public {
        vm.expectRevert("No catalysts");
        vault.getLatestCatalyst("NONEXIST");
    }

    function test_Revert_NoSignals() public {
        vm.expectRevert("No signals");
        vault.getLatestSignal("NONEXIST");
    }

    function test_Revert_Unauthorized() public {
        CycleVault attackerVault = new CycleVault();
        vm.prank(address(0x1234));
        vm.expectRevert("Not owner");
        attackerVault.setPhase(CycleVault.Phase.Distribution, "hack");
    }
}
