// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "./Level21_Shop.sol";

contract Buyer is IBuyer {
    Shop public shop;

    function setShop(address _address) public {
        shop = Shop(_address);
    }

    function price() external view returns (uint256) {
        if (!shop.isSold()) return 150;
        else return 50;
    }

    function buyprod() public {
        shop.buy();
    }
}
