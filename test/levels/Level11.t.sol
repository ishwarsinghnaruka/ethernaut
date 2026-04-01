//SPDX-License-Identifier:MIT
pragma solidity ^0.8.0;

import "forge-std/Test.sol";
import "../../src/levels/Level11_Elevator.sol";

contract Level11Test is Test {
    Elevator public elevator;
    MyBuilding public myBuilding;

    function setUp() public {
        elevator = new Elevator();
        myBuilding = new MyBuilding();
    }

    function test_Exploit() public {
        myBuilding.callEleveator(address(elevator));
        assertEq(elevator.top(), true, "test failed");
    }
}
