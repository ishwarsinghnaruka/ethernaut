//SPDX-License-Identifier:MIT
pragma solidity ^0.8.0;

import "forge-std/Test.sol";
import "../../src/levels/Level03_CoinFlip.sol";
import "../../src/levels/Coinflipattacker.sol";

contract Level03Test is Test {
    CoinFlipAttacker public attacker;
    CoinFlip public victim;

    function setUp() public {
        victim = new CoinFlip();
        attacker = new CoinFlipAttacker(address(victim));
    }

    function test_Exploit() public {
        uint8 cnt = 0;

        while (cnt < 10) {
            vm.roll(block.number + 1);
            attacker.attack();
            cnt++;
        }
        assertEq(victim.consecutiveWins(), 10, "Not able to guess correctly");
    }
}
