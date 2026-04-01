//SPDX-License-Identifier:MIT
pragma solidity ^0.8.0;

import "forge-std/Test.sol";
import "../../src/levels/Level14_GateKeeperTwo.sol";
import "../../src/levels/Level14_Attacker.sol";

contract Level14Test is Test {
    GatekeeperTwo public victim;
    Attacker public attacker;

    function setUp() public {
        victim = new GatekeeperTwo();
    }

    function test_Exploit() public {
        attacker = new Attacker(address(victim));
        assertEq(victim.entrant(), tx.origin, "Test Failed");
    }
}
