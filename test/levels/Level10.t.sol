//SPDX-License-Identifier:MIT
pragma solidity ^0.8.0;

import "forge-std/Test.sol";
import "../../src/levels/Level10_Reentrance.sol";
import "../../src/levels/ReentranceAttacker.sol";

contract Level10Test is Test {
    Reentrance public target;
    ReentranceAttacker public attacker;

    function setUp() public {
        target = new Reentrance();
        vm.deal(address(target), 10 ether);
        attacker = new ReentranceAttacker(payable(address(target)));
        vm.deal(address(attacker), 3 ether);
    }

    function test_Exploit() public {
        attacker.attack{value: 2 ether}();
        assertEq(address(target).balance, 0, "Not drained!");
    }
}
