// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "forge-std/Test.sol";
import "../../src/levels/Level20_Denial.sol";
import "../../src/levels/DenialAttacker.sol";

contract Level20Test is Test {
    Partner public partner;
    Denial public denial;

    function setUp() public {
        partner = new Partner();
        denial = new Denial();
        denial.setWithdrawPartner(address(partner));
        vm.deal(address(denial), 10 ether);
    }

    function test_Exploit() public {
        address own = denial.owner();
        uint256 bal = own.balance;
        (bool success,) = address(denial).call{gas: 1000000}(abi.encodeWithSignature("withdraw()"));
        assertEq(own.balance, bal, "test failed");
    }
}
