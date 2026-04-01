// SPDX-License-Identifier: MIT
pragma solidity ^0.8;

import "forge-std/Test.sol";
import "../../src/levels/Level04_Telephone.sol";
import "../../src/levels/TelephoneAttacker.sol";

contract Level04Test is Test {
    Telephone public victim;
    TelephoneAttacker public attacker;
    address hi = makeAddr("attacker");

    function setUp() public {
        victim = new Telephone();
        attacker = new TelephoneAttacker(address(victim));
    }

    function test_Exploit() public {
        vm.startPrank(hi);
        attacker.attack();
        vm.stopPrank();
        console.log(hi, victim.owner());
        assertEq(victim.owner(), hi, "Test Failed");
    }
}
