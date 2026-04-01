//SPDX-License-Identifier:MIT
pragma solidity ^0.8.0;

import "forge-std/Test.sol";
import "../../src/levels/Level07_Force.sol";
import "../../src/levels/ForceAttacker.sol";

contract Level07Test is Test {
    Force public target;
    ForceAttacker public attacker;

    function setUp() public {
        target = new Force();
    }

    function test_Exploit() public {
        console.log(address(target).balance);

        attacker = new ForceAttacker{value: 10 ether}(address(target));

        console.log(address(target).balance);

        assertEq(address(target).balance, 10 ether, "test not passed");
    }
}

