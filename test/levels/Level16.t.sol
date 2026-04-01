//SPDX-License-Identifier:MIT
pragma solidity ^0.8.0;

import "forge-std/Test.sol";
import "../../src/levels/Level16_Preservation.sol";
import "../../src/levels/Level16_Attacker.sol";

contract Level16Test is Test {
    Preservation public proxy;
    LibraryContract public implementation1;
    LibraryContract public implementation2;
    Attacker public attacker;

    function setUp() public {
        implementation1 = new LibraryContract();
        implementation2 = new LibraryContract();

        proxy = new Preservation(address(implementation1), address(implementation2));
        attacker = new Attacker(address(proxy));
    }

    function test_Exploit() public {
        attacker.attack();
        attacker.attack();

        assertEq(proxy.owner(), address(attacker), "Test Failed");
    }
}
