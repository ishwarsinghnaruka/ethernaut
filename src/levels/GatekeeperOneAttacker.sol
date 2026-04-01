// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;
import "./Level13_GateKeeperOne.sol";

contract GatekeeperOneAttacker {
    GatekeeperOne public target;

    constructor(address _target) {
        target = GatekeeperOne(_target);
    }

    function attack(bytes8 _key) public {
        // gas forwarded exactly as specified by caller
        target.enter(_key);
    }
}
